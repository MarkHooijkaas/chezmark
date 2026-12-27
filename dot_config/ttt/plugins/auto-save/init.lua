local ttt = require("ttt")

-- Save interval in milliseconds (e.g., 5000 = 5 seconds)
local INTERVAL_MS = 5000

local function has_dirty_saved_buffers()
  if not (ttt.editor and ttt.editor.buffers) then
    return false
  end

  local buffers = ttt.editor.buffers()
  for _, buf in ipairs(buffers or {}) do
    -- Only trigger for buffers that already have a file path on disk and unsaved edits
    if buf.path and buf.path ~= "" and buf.dirty then
      return true
    end
  end

  return false
end

ttt.set_interval(INTERVAL_MS, function()
  if has_dirty_saved_buffers() then
    if ttt.commands and ttt.commands.execute then
      ttt.commands.execute("File: Save All")
    elseif ttt.editor and ttt.editor.save_all then
      ttt.editor.save_all()
    end
  end
end)

ttt.log("info", "Auto-save (all open tabs) loaded — interval: " .. INTERVAL_MS .. "ms")
