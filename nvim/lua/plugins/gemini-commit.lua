return {
  -- Ensure plenary is loaded, though it usually is.
  {
    "nvim-lua/plenary.nvim",
    keys = {
      {
        "<leader>gc",
        function()
          local diff = vim.fn.system("git diff --cached")
          if diff == "" then
            vim.notify("No staged changes found. Please stage your changes first.", vim.log.levels.WARN)
            return
          end

          local api_key = os.getenv("GEMINI_API_KEY")
          if not api_key or api_key == "" then
            vim.notify("GEMINI_API_KEY environment variable is not set.", vim.log.levels.ERROR)
            return
          end

          vim.notify("Generating commit message with Gemini...", vim.log.levels.INFO)

          -- Use plenary.curl for async request
          local curl = require("plenary.curl")
          local url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-pro:generateContent?key=" .. api_key
          
          local prompt_file = vim.fn.stdpath("config") .. "/commit_message.promt"
          local prompt_text = "Write a concise and conventional commit message for the following git diff. Only output the commit message itself, no markdown formatting or explanation. The message should start with a type (feat, fix, chore, etc.)."
          if vim.fn.filereadable(prompt_file) == 1 then
            prompt_text = table.concat(vim.fn.readfile(prompt_file), "\n")
          end

          local prompt = prompt_text .. "\n\n" .. diff

          curl.post(url, {
            body = vim.fn.json_encode({
              contents = {
                {
                  parts = {
                    { text = prompt }
                  }
                }
              }
            }),
            headers = {
              ["Content-Type"] = "application/json",
            },
            callback = function(response)
              vim.schedule(function()
                if response.status ~= 200 then
                  vim.notify("Gemini API Error: " .. (response.body or "Unknown error"), vim.log.levels.ERROR)
                  return
                end

                local ok, json = pcall(vim.fn.json_decode, response.body)
                if not ok then
                  vim.notify("Failed to decode JSON response.", vim.log.levels.ERROR)
                  return
                end

                local candidates = json.candidates
                if not candidates or #candidates == 0 then
                   vim.notify("No content generated.", vim.log.levels.WARN)
                   return
                end

                local message = candidates[1].content.parts[1].text
                
                -- Clean up message: remove markdown code blocks if present
                message = message:gsub("^```%w*\n", ""):gsub("\n```$", "")
                -- Trim whitespace
                message = message:gsub("^%s*(.-)%s*$", "%1")

                -- Copy to clipboard
                vim.fn.setreg("+", message)
                vim.notify("Commit message copied to clipboard:\n" .. message, vim.log.levels.INFO)
              end)
            end,
          })
        end,
        desc = "Generate Commit Message (Gemini)",
      },
    },
  },
}
