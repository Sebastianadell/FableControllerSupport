# Fable Controller Support

Modern controller support for *Fable: The Lost Chapters*: XInput (Xbox) controllers, plus DirectInput pads, with optional vibration.

## Build

You need **Visual Studio 2022** (Community is free) with the **Desktop development with C++** workload.

**Easy way:** double-click `build.bat`. When it finishes, it opens the folder that holds `FableControllerSupport.dll`.

**In Visual Studio:** open `FableControllerSupport.sln`, set the toolbar to **Release** and **x86**, then click **Build → Build Solution**.
Fable is a 32-bit game, so the build stops with an error if x64 is selected.

## Install

1. Set up your game with [EgoCore](https://discord.gg/Rw4as5ar3S) first, and let it install the Fable Script Extender and mod loader.
2. Copy `FableControllerSupport.dll` to `<Fable folder>\Mods\FableControllerSupport\`.
   The folder name and the DLL name must match.
3. Enable **FableControllerSupport** in EgoCore's mod manager, then launch the game.

## Settings

On first launch the mod creates `FableControllerSupport.ini` next to the DLL. Set the vibration option there to turn rumble on or off.
