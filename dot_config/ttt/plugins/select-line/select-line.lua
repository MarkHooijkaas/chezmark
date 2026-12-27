local ttt = require("ttt")

local function select_or_extend_line()
  local ed = ttt.editor
  local lines = ed.lines()
  local total_lines = #lines
  if total_lines == 0 then return end

  local sel = ed.selection()
  local cursor = ed.cursor()

  -- Determine current selection range (normalize anchor vs active cursor)
  local start_line, start_col, end_line, end_col
  if sel and sel.active then
    if sel.anchor.line < sel.active.line or (sel.anchor.line == sel.active.line and sel.anchor.col <= sel.active.col) then
      start_line, start_col = sel.anchor.line, sel.anchor.col
      end_line, end_col = sel.active.line, sel.active.col
    else
      start_line, start_col = sel.active.line, sel.active.col
      end_line, end_col = sel.anchor.line, sel.anchor.col
    end
  else
    start_line, start_col = cursor.line, cursor.col
    end_line, end_col = cursor.line, cursor.col
  end

  local current_line_len = #lines[end_line] + 1

  -- Case 1: Nothing selected yet, or current line is not fully selected from col 1
  if start_col > 1 or (end_line == start_line and end_col < current_line_len) then
    if start_line < total_lines then
      ed.set_selection({ line = start_line, col = 1 }, { line = start_line + 1, col = 1 })
    else
      ed.set_selection({ line = start_line, col = 1 }, { line = start_line, col = current_line_len })
    end
    return
  end

  -- Case 2: One or more full lines are already selected -> extend down by one line
  if end_col == 1 and end_line > start_line then
    -- Selection already ends at col 1 of the next line; push to the line below that
    if end_line < total_lines then
      ed.set_selection({ line = start_line, col = 1 }, { line = end_line + 1, col = 1 })
    else
      local last_len = #lines[total_lines] + 1
      ed.set_selection({ line = start_line, col = 1 }, { line = total_lines, col = last_len })
    end
  elseif end_line < total_lines then
    ed.set_selection({ line = start_line, col = 1 }, { line = end_line + 1, col = 1 })
  else
    ed.set_selection({ line = start_line, col = 1 }, { line = total_lines, col = current_line_len })
  end
end

ttt.register({
  commands={
    { id="select_line.extend", title="Select Line (Extend Down)", handler=select_or_extend_line},
  },
  keybindings = {
    { key = "ctrl+l", command = "select_line.extend" },
  },
})
