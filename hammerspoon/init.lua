-- The default location is hardcoded, so you need to set a macOS user default to override it.
-- defaults write org.hammerspoon.Hammerspoon MJConfigFile "~/.config/hammerspoon/init.lua"

local hyper_key = { "cmd" }
hs.hotkey.bind({ "alt" }, "h", function()
  local win = hs.window.focusedWindow()
  local f = win:frame()
  local screen = win:screen()
  local max = screen:frame()

  f.x = max.x
  f.y = max.y
  f.w = max.w / 2
  f.h = max.h
  win:setFrame(f)
end)

hs.hotkey.bind({ "alt" }, "l", function()
  local win = hs.window.focusedWindow()
  local f = win:frame()
  local screen = win:screen()
  local max = screen:frame()

  f.x = max.x + (max.w / 2)
  f.y = max.y
  f.w = max.w / 2
  f.h = max.h
  win:setFrame(f)
end)

local function focusDirection(direction)
  local win = hs.window.focusedWindow()
  if not win then return end

  local newWin = ni
  local windows = hs.window.filter.defaultCurrentSpace:getWindows()


  if direction == 'north' then
    newWin = win:focusWindowNorth(windows, true, false)
  elseif direction == 'south' then
    newWin = win:focusWindowSouth(windows, true, false)
  elseif direction == 'west' then
    newWin = win:focusWindowWest(windows, true, false)
  elseif direction == 'east' then
    newWin = win:focusWindowEast(windows, true, false)
  end

  if newWin then
    newWin:focus()
  end
end


function maximize_focused_window()
  local win = hs.window.focusedWindow()
  if win then
    win:maximize()
  end
end

-- Bind the focus switching to your desired key combination
hs.hotkey.bind(hyper_key, 'k', function() focusDirection('north') end)
hs.hotkey.bind(hyper_key, 'j', function() focusDirection('south') end)
hs.hotkey.bind(hyper_key, 'h', function() focusDirection('west') end)
hs.hotkey.bind(hyper_key, 'l', function() focusDirection('east') end)
hs.hotkey.bind({ 'alt' }, 'm', maximize_focused_window)
-- Remap Control-p to the Up arrow key
hs.hotkey.bind({ "ctrl" }, "p", function()
  hs.eventtap.keyStroke({}, "up")
end)

-- Remap Control-n to the Down arrow key
hs.hotkey.bind({ "ctrl" }, "n", function()
  hs.eventtap.keyStroke({}, "down")
end)



-- Remap Caps Lock to Backspace using Hammerspoon

-- Create an eventtap to listen for Caps Lock presses
local capslockRemap = hs.eventtap.new({ hs.eventtap.event.types.flagsChanged }, function(event)
  local flags = event:getFlags()

  -- Detect Caps Lock key press
  if event:getKeyCode() == hs.keycodes.map.capslock then
    if flags.capslock then
      -- Do nothing on key down
      return true
    else
      -- Send a Backspace key press on release
      hs.eventtap.keyStroke({}, "delete")
      return true
    end
  end

  return false
end)

capslockRemap:start()
