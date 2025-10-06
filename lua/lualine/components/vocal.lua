local M = require("lualine.component"):extend()

function M:init(options)
  M.super.init(self, options)
end

function M:update_status()
  local ok, vocal = pcall(require, "vocal")
  if not ok then
    return ""
  end

  local status = vocal.get_status()
  if not status or not status.recording then
    return ""
  end

  local icon = "󰑊"
  local duration = status.duration or 0
  local minutes = math.floor(duration / 60)
  local seconds = duration % 60
  local time_str = string.format("%02d:%02d", minutes, seconds)

  return string.format("%s %s", icon, time_str)
end

return M
