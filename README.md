# ReloadConfigurationOrRelaunch Spoon

A [Hammerspoon](https://www.hammerspoon.org/) spoon to reload configuration on change, and additionally if a shared object (`.so`)
file changed, then relaunch Hammerspoon.

No support for the hotkey and custom paths stuff. Does debounce for a second or so though.

Based on [ReloadConfiguration](https://www.hammerspoon.org/Spoons/ReloadConfiguration.html).

## Installation

1.  Download the latest release from the [releases page](https://github.com/ddlsmurf/ReloadConfigurationOrRelaunch.spoon/releases/latest).
2.  Unzip the downloaded file.
3.  Double-click the `ReloadConfigurationOrRelaunch.spoon` file to install it.

## Usage

```lua
hs.loadSpoon("ReloadConfigurationOrRelaunch"):start()
```
