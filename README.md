# FGN and ValheimCommunityPatch Compatibility

Experimental BepInEx 5 preloader for Valheim. It checks for installed FiresGhettoNetworking and ValheimCommunityPatch plugins. It adapts the FGN startup rule in memory when the required interfaces are available. TooManyLags is optional.

## Manual installation

1. Shut down the game or dedicated server.
2. Put [BotanicFgnVcpPatcher.dll](https://github.com/Botaniclas/FGN-VCP-Compatibility/releases/download/v1.0.0/BotanicFgnVcpPatcher.dll) in `BepInEx/patchers/` on each installation that uses FGN and VCP together.
3. Keep the official FGN and VCP plugins installed and restart. Remove any older copy of the patcher before installing this one.

The preloader leaves installed FGN files intact. If either plugin is absent, its normal startup path applies. Unsupported FGN startup interfaces keep the original compatibility rule.

On a dedicated server, the patcher uses the VCP fix-control API to give scene scheduling to FGN for the session. Four VCP optimizations are switched off when present and supported. VCP's unload crash guard retains its own setting. Set FGN's Server-Side Simulation option as appropriate for your setup. Removing the preloader and restarting restores the ordinary startup behavior.

Dedicated-server startup was checked with FGN 1.6.131 and VCP 0.52.2, both with TooManyLags 2.0.4 and on its own. Multiplayer gameplay is untested.

## Build

Run `build.ps1` with `-ValheimDirectory` pointing to the Valheim installation and `-BepInExDirectory` pointing to its BepInEx directory. The script writes `bin/BotanicFgnVcpPatcher.dll`.
