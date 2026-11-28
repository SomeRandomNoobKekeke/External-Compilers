Based on https://github.com/FakeFishGames/BaseBaroPlugin  

But it also compiles files from 
- $(SourceModDir)/CSharp/[X]/**
- $(SourceModDir)/[X]Project/[X]Source/**
- $(SourceModDir)/Source Code/[X]/**
- $(SourceModDir)/BuildSpecific/Vanilla/**

where [X] - Client, Server, Shared

into `$(TargetModDir)/bin`

`SourceModDir` and `TargetModDir` should be passed as parameters to `dotnet build`

You can use scripts in `./Scripts`, they need to be called from the folder that's supposed to be compiled

- `Compile This Mod Here.cmd` compiles to `bin` in same folder  
- `Compile This Mod.cmd` compiles to a separate folder with [compiled] suffix

if it says `can't get Barotrauma.dll` try calling `Mod Compiler Restore *` scripts

if you are on windows you can add Scripts folder to `PATH` to call it from anywhere, idk if it's cursed or ok  
You can do this with `Add this folder to PATH.ps1`, `Remove this folder from PATH.ps1` scripts  
Note that to remove it you need to call remove script from the same folder

It creates `PluginInfo.xml`, `filelist.xml` in `TargetModDir` but only if they don't exist  
If you need to move other files create `CopyFiles.props` in source mod folder, check `CopyFiles.props` in compiler folder for example

Some mods that were compiled with this:
- [Screen Clock](https://steamcommunity.com/sharedfiles/filedetails/?id=3085372481)
- [Remove All](https://steamcommunity.com/sharedfiles/filedetails/?id=3043340865)
- [Memory Usage](https://steamcommunity.com/sharedfiles/filedetails/?id=3797895351)
