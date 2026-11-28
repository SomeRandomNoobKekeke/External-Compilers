Based on https://github.com/FakeFishGames/BaseBaroPlugin  

But it also compiles files from `$(SourceModDir)/CSharp/**`, `$(SourceModDir)/ClientProject/ClientSource/**`, `$(SourceModDir)/BuildSpecific/Vanilla/**` into `$(TargetModDir)/bin`  
`SourceModDir` and `TargetModDir` should be passed as parameters to `dotnet build`

You can use scripts in `./Scripts`, they need to be called from the folder that's supposed to be compiled

- `Compile This Mod Here.cmd` compiles to `bin` in same folder  
- `Compile This Mod.cmd` compiles to a separate folder with [compiled] suffix

if it says `can't get Barotrauma.dll` try calling `Mod Compiler Restore *` scripts

if you are on windows you can add Scripts folder to `PATH` to call it from anywhere, idk if it's cursed or ok  
You can also add it with scripts, note that to remove it you need to call remove scripts from the same folder

It automatically creates `PluginInfo.xml`, but doesn't touch the `filelist.xml`  
If you need to move some files create `CopyFiles.props` in source mod folder, check `CopyFiles.props` here for example


For example [this mod](https://steamcommunity.com/sharedfiles/filedetails/?id=3085372481) was compiled using this 