# This code was written by AI
# There's no way i'm learnin a scripting language this cursed to do 1 simple task
# Seems legit, works on my machine, feel free to edit the PATH var manually


# 1. Automatically get the folder where this script is located
$FolderToRemove = $PSScriptRoot
$Scope = "User" # Must match the scope you originally added it to ("User" or "Machine")

# Safety check in case the code is pasted directly into the console instead of run from a .ps1 file
if ([string]::IsNullOrWhiteSpace($FolderToRemove)) {
    Write-Error "Please save and run this code as a .ps1 script file so `$PSScriptRoot can detect its folder."
    exit 1
}

# 2. Normalize the path (remove trailing backslash for clean comparison)
$NormalizedFolder = $FolderToRemove.TrimEnd('\')

# 3. Get the current PATH entries for the chosen scope
$CurrentPath = [Environment]::GetEnvironmentVariable("Path", $Scope)
$PathArray = $CurrentPath -split ';' | Where-Object { $_ -ne '' }

# 4. Filter out the matching folder (ignoring trailing slashes and case)
$UpdatedArray = $PathArray | Where-Object { $_.TrimEnd('\') -ine $NormalizedFolder }

if ($UpdatedArray.Count -lt $PathArray.Count) {
    # Join the remaining paths cleanly and save permanently
    $NewPath = $UpdatedArray -join ';'
    [Environment]::SetEnvironmentVariable("Path", $NewPath, $Scope)
    
    # Also remove it from the current PowerShell session immediately
    $SessionArray = ($env:Path -split ';') | Where-Object { $_ -ne '' -and $_.TrimEnd('\') -ine $NormalizedFolder }
    $env:Path = $SessionArray -join ';'
    
    Write-Host "Successfully removed '$NormalizedFolder' from $Scope PATH." -ForegroundColor Green
} else {
    Write-Host "'$NormalizedFolder' was not found in the $Scope PATH." -ForegroundColor Yellow
}
