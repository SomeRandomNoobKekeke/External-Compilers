# This code was written by AI
# There's no way i'm learnin a scripting language this cursed to do 1 simple task
# Seems legit, works on my machine, feel free to edit the PATH var manually


# 1. Automatically get the folder where this script is located
$FolderToAdd = $PSScriptRoot
$Scope = "User" # Change to "Machine" for system-wide (requires Administrator)

# Safety check in case the code is pasted directly into the console instead of run from a .ps1 file
if ([string]::IsNullOrWhiteSpace($FolderToAdd)) {
    Write-Error "Please save and run this code as a .ps1 script file so `$PSScriptRoot can detect its folder."
    exit 1
}

# 2. Normalize the path (remove trailing backslash for clean comparison)
$NormalizedFolder = $FolderToAdd.TrimEnd('\')

# 3. Get the current PATH entries for the chosen scope
$CurrentPath = [Environment]::GetEnvironmentVariable("Path", $Scope)
$PathArray = $CurrentPath -split ';' | Where-Object { $_ -ne '' }

# 4. Check if the folder already exists (ignoring trailing slashes and case)
$AlreadyExists = $PathArray | Where-Object { $_.TrimEnd('\') -ieq $NormalizedFolder }

if (-not $AlreadyExists) {
    # Append the new folder and save it permanently
    $NewPath = ($PathArray + $NormalizedFolder) -join ';'
    [Environment]::SetEnvironmentVariable("Path", $NewPath, $Scope)
    
    # Also update the current PowerShell session immediately
    $env:Path += ";$NormalizedFolder"
    
    Write-Host "Successfully added '$NormalizedFolder' to $Scope PATH." -ForegroundColor Green
} else {
    Write-Host "'$NormalizedFolder' is already in the $Scope PATH." -ForegroundColor Yellow
}
