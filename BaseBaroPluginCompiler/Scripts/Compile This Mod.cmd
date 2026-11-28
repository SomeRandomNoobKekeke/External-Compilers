echo off 

SET SourceModDir=%cd%
SET TargetModDir=%cd% [compiled]

@REM %~dp0 is the folder of scipt file
cd %~dp0\..

echo Compiling to %TargetModDir%

dotnet build PluginToolbox\PluginToolbox.csproj -c Release /clp:ErrorsOnly /p:Platform="x64" -p WarningLevel=0 -maxcpucount:1 -p:TargetModDir="%TargetModDir%" -p:SourceModDir="%SourceModDir%"

pause
