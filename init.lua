-- Scrivener Pilot
-- A Hammerspoon cheat sheet overlay for learning Scrivener keyboard shortcuts.
-- Press Ctrl+/ to toggle the cheat sheet when Scrivener is in focus.

-- Load shortcut data
local scriptPath = hs.configdir
package.path = package.path .. ";" .. scriptPath .. "/?.lua"
local shortcuts = require("shortcuts")

-----------------------------------------------------------------------
-- Configuration
-----------------------------------------------------------------------

local TRIGGER_KEY = { "ctrl" }
local TRIGGER_CHAR = "/"

local FONT_NAME = "SF Mono"
local FONT_SIZE = 12
local HEADING_SIZE = 14
local PADDING = 20
local COL_GAP = 30
local LINE_HEIGHT = 18
local HEADING_LINE_HEIGHT = 26

local BG_COLOR = { red = 0.12, green = 0.12, blue = 0.14, alpha = 0.95 }
local HEADING_COLOR = { red = 0.55, green = 0.75, blue = 1.0, alpha = 1.0 }
local KEY_COLOR = { red = 0.95, green = 0.8, blue = 0.4, alpha = 1.0 }
local DESC_COLOR = { red = 0.85, green = 0.85, blue = 0.85, alpha = 1.0 }
local HINT_COLOR = { red = 0.5, green = 0.5, blue = 0.5, alpha = 1.0 }
local BORDER_COLOR = { red = 0.3, green = 0.3, blue = 0.35, alpha = 1.0 }

-----------------------------------------------------------------------
-- State
-----------------------------------------------------------------------

local overlay = nil
local isVisible = false

-----------------------------------------------------------------------
-- Build the overlay
-----------------------------------------------------------------------

local function buildOverlay()
  local screen = hs.screen.mainScreen()
  local screenFrame = screen:frame()

  -- Calculate layout: split categories across columns
  -- We'll use 3 columns
  local NUM_COLS = 3
  local colWidth = math.floor((screenFrame.w - PADDING * 2 - COL_GAP * (NUM_COLS - 1)) / NUM_COLS)

  -- Pre-calculate total height needed per category
  local categoryHeights = {}
  for i, cat in ipairs(shortcuts.categories) do
    -- heading + items + spacing after
    categoryHeights[i] = HEADING_LINE_HEIGHT + (#cat.items * LINE_HEIGHT) + LINE_HEIGHT
  end

  -- Distribute categories across columns greedily
  local columns = {}
  local colHeights = {}
  for c = 1, NUM_COLS do
    columns[c] = {}
    colHeights[c] = 0
  end

  for i, cat in ipairs(shortcuts.categories) do
    -- find the shortest column
    local minCol = 1
    for c = 2, NUM_COLS do
      if colHeights[c] < colHeights[minCol] then
        minCol = c
      end
    end
    table.insert(columns[minCol], i)
    colHeights[minCol] = colHeights[minCol] + categoryHeights[i]
  end

  local maxHeight = 0
  for c = 1, NUM_COLS do
    if colHeights[c] > maxHeight then maxHeight = colHeights[c] end
  end

  -- Title bar height
  local TITLE_HEIGHT = 40

  local totalHeight = maxHeight + PADDING * 2 + TITLE_HEIGHT
  local totalWidth = screenFrame.w - 80 -- some margin on sides

  local overlayFrame = {
    x = screenFrame.x + (screenFrame.w - totalWidth) / 2,
    y = screenFrame.y + (screenFrame.h - totalHeight) / 2,
    w = totalWidth,
    h = totalHeight,
  }

  local canvas = hs.canvas.new(overlayFrame)

  -- Background
  canvas:appendElements({
    type = "rectangle",
    action = "fill",
    fillColor = BG_COLOR,
    roundedRectRadii = { xRadius = 12, yRadius = 12 },
  })

  -- Border
  canvas:appendElements({
    type = "rectangle",
    action = "stroke",
    strokeColor = BORDER_COLOR,
    strokeWidth = 1,
    roundedRectRadii = { xRadius = 12, yRadius = 12 },
  })

  -- Title
  canvas:appendElements({
    type = "text",
    text = hs.styledtext.new("Scrivener Shortcuts", {
      font = { name = FONT_NAME, size = HEADING_SIZE + 2 },
      color = HEADING_COLOR,
      paragraphStyle = { alignment = "center" },
    }),
    frame = { x = 0, y = PADDING / 2, w = totalWidth, h = TITLE_HEIGHT },
  })

  -- Dismiss hint
  canvas:appendElements({
    type = "text",
    text = hs.styledtext.new("Press Ctrl+/ or Esc to close", {
      font = { name = FONT_NAME, size = FONT_SIZE - 1 },
      color = HINT_COLOR,
      paragraphStyle = { alignment = "center" },
    }),
    frame = { x = 0, y = PADDING / 2 + 20, w = totalWidth, h = 20 },
  })

  -- Render columns
  for c = 1, NUM_COLS do
    local x = PADDING + (c - 1) * (colWidth + COL_GAP)
    local y = PADDING + TITLE_HEIGHT

    for _, catIdx in ipairs(columns[c]) do
      local cat = shortcuts.categories[catIdx]

      -- Category heading
      canvas:appendElements({
        type = "text",
        text = hs.styledtext.new(cat.name, {
          font = { name = FONT_NAME, size = HEADING_SIZE },
          color = HEADING_COLOR,
        }),
        frame = { x = x, y = y, w = colWidth, h = HEADING_LINE_HEIGHT },
      })
      y = y + HEADING_LINE_HEIGHT

      -- Each shortcut
      for _, item in ipairs(cat.items) do
        -- Key combo (right-aligned in left portion)
        local keyWidth = 110
        canvas:appendElements({
          type = "text",
          text = hs.styledtext.new(item.keys, {
            font = { name = FONT_NAME, size = FONT_SIZE },
            color = KEY_COLOR,
            paragraphStyle = { alignment = "right" },
          }),
          frame = { x = x, y = y, w = keyWidth, h = LINE_HEIGHT },
        })

        -- Description
        canvas:appendElements({
          type = "text",
          text = hs.styledtext.new(item.desc, {
            font = { name = FONT_NAME, size = FONT_SIZE },
            color = DESC_COLOR,
          }),
          frame = { x = x + keyWidth + 10, y = y, w = colWidth - keyWidth - 10, h = LINE_HEIGHT },
        })

        y = y + LINE_HEIGHT
      end

      y = y + LINE_HEIGHT -- gap between categories
    end
  end

  canvas:level(hs.canvas.windowLevels.overlay)
  canvas:behavior(hs.canvas.windowBehaviors.canJoinAllSpaces)

  return canvas
end

-----------------------------------------------------------------------
-- Toggle logic
-----------------------------------------------------------------------

local function toggleOverlay()
  if isVisible and overlay then
    overlay:delete()
    overlay = nil
    isVisible = false
  else
    overlay = buildOverlay()
    overlay:show()
    isVisible = true
  end
end

local function hideOverlay()
  if isVisible and overlay then
    overlay:delete()
    overlay = nil
    isVisible = false
  end
end

-----------------------------------------------------------------------
-- Keybindings (only active when Scrivener is frontmost)
-----------------------------------------------------------------------

local appWatcher = nil
local triggerHotkey = nil
local escapeHotkey = nil

local function enableHotkeys()
  if not triggerHotkey then
    triggerHotkey = hs.hotkey.bind(TRIGGER_KEY, TRIGGER_CHAR, toggleOverlay)
  else
    triggerHotkey:enable()
  end
  if not escapeHotkey then
    escapeHotkey = hs.hotkey.bind({}, "escape", hideOverlay)
  else
    escapeHotkey:enable()
  end
end

local function disableHotkeys()
  hideOverlay()
  if triggerHotkey then triggerHotkey:disable() end
  if escapeHotkey then escapeHotkey:disable() end
end

appWatcher = hs.application.watcher.new(function(appName, eventType, app)
  if eventType == hs.application.watcher.activated then
    if appName == "Scrivener 3" or appName == "Scrivener" then
      enableHotkeys()
    else
      disableHotkeys()
    end
  end
end)
appWatcher:start()

-- Also check current app on load
local frontApp = hs.application.frontmostApplication()
if frontApp and (frontApp:name() == "Scrivener 3" or frontApp:name() == "Scrivener") then
  enableHotkeys()
end

-----------------------------------------------------------------------
-- Startup notification
-----------------------------------------------------------------------

hs.notify.new({ title = "Scrivener Pilot", informativeText = "Loaded! Press Ctrl+/ in Scrivener to see shortcuts." }):send()
