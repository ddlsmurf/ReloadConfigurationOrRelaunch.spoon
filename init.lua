--- === ReloadConfigurationOrRelaunch ===
---
--- Like ReloadConfiguration but if `.so` files change, cause a relauch of hammerspoon (without the hotkeys and extra paths stuff).
--- Also does a bit of debouncing.

local obj = {}
obj.__index = obj

-- Metadata
obj.name = "ReloadConfigurationOrRelaunch"
obj.version = "0.1"
obj.author = "eric"
obj.license = "MIT - https://opensource.org/licenses/MIT"

function reloadConfigOrRelaunchIfShareObject()
  local config_pending_timer = nil
  local needs_relaunch = false
  return hs.pathwatcher.new(hs.configdir, function (paths)
    for _, path in ipairs(paths) do
      if path:sub(-3) == ".so" then needs_relaunch = true end
    end
    if config_pending_timer then config_pending_timer:stop() end
    config_pending_timer = hs.timer.doAfter(1, function()
      config_pending_timer = nil
      if needs_relaunch then
        hs.relaunch()
      else
        hs.reload()
      end
    end)
  end):start()
end
local reloadWatcher = reloadConfigOrRelaunchIfShareObject()

--- ReloadConfigurationOrRelaunch:start()
--- Method
--- Start ReloadConfigurationOrRelaunch
---
--- Parameters:
---  * None
function obj:start()
    self.watcher = reloadConfigOrRelaunchIfShareObject()
    return self
end

return obj
