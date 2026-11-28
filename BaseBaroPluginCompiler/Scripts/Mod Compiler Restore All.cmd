cd %~dp0\..

dotnet restore .\LinuxSolution.sln
dotnet restore .\MacSolution.sln
dotnet restore .\WindowsSolution.sln
@REM  pause