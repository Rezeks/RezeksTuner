# Install programs with winget (official Microsoft package manager).
# Packages come from the official winget repository; installers are downloaded
# from each vendor's own servers and checked against the manifest SHA256.
# Plain ASCII on purpose: Windows PowerShell 5.1 misreads BOM-less UTF-8.

param([string[]]$Ids)

function Find-Winget {
    $cmd = Get-Command 'winget.exe' -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $alias = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
    if (Test-Path $alias) { return $alias }
    return $null
}

$winget = Find-Winget
if (-not $winget) {
    # On a fresh Windows 10 App Installer is present but not yet registered for the user
    Add-AppxPackage -RegisterByFamilyName -MainPackage 'Microsoft.DesktopAppInstaller_8wekyb3d8bbwe' -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 5
    $winget = Find-Winget
}
if (-not $winget) {
    Write-Output 'winget not found. Update "App Installer" from Microsoft Store and install the programs manually.'
    exit 0
}

& $winget source update --disable-interactivity | Out-Null

foreach ($id in $Ids) {
    Write-Output "Installing $id"
    & $winget install --id $id --exact --silent --source winget `
        --accept-package-agreements --accept-source-agreements --disable-interactivity
    Write-Output "$id exit code: $LASTEXITCODE"
}
exit 0
