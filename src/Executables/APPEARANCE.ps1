# Applies appearance settings for the signed-in user and refreshes them live.
# Registry values for all user profiles are written by the playbook itself;
# this script only does what needs the user's own session.
# Plain ASCII on purpose: Windows PowerShell 5.1 misreads BOM-less UTF-8.

param(
    [switch]$Wallpaper,
    [switch]$Accent,
    [switch]$Cursor,
    [switch]$StartTranslucentTB
)

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class NativeUi {
    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    public static extern bool SystemParametersInfo(uint action, uint param, string value, uint flags);
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint action, uint param, IntPtr value, uint flags);
}
'@

$SPIF_UPDATE_AND_SEND = 3

if ($Wallpaper) {
    $path = Join-Path $env:SystemRoot 'Web\Wallpaper\RezeksTuner\wallpaper.jpg'
    if (Test-Path $path) {
        $desk = 'HKCU:\Control Panel\Desktop'
        Set-ItemProperty -Path $desk -Name 'WallpaperStyle' -Value '6'
        Set-ItemProperty -Path $desk -Name 'TileWallpaper' -Value '0'
        Set-ItemProperty -Path 'HKCU:\Control Panel\Colors' -Name 'Background' -Value '0 0 0'
        # SPI_SETDESKWALLPAPER
        [void][NativeUi]::SystemParametersInfo(0x14, 0, $path, $SPIF_UPDATE_AND_SEND)
        Write-Output "Wallpaper set: $path"
    } else {
        Write-Output "Wallpaper file not found: $path"
    }
}

if ($Accent) {
    # Purple #A032F0, palette from light to dark (R, G, B, 0 per entry)
    [byte[]]$palette = 0xE0,0xBC,0xFA,0x00, 0xCA,0x8D,0xF7,0x00, 0xB4,0x5D,0xF3,0x00, 0xA0,0x32,0xF0,0x00,
                       0x68,0x0D,0xAB,0x00, 0x4B,0x09,0x7C,0x00, 0x2E,0x06,0x4C,0x00, 0x88,0x17,0x98,0x00
    $abgr = [int]0xFFF032A0   # accent as 0xAABBGGRR
    $argb = [int]0xC4A032F0   # DWM colorization as 0xAARRGGBB

    $accentKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent'
    New-Item -Path $accentKey -Force | Out-Null
    New-ItemProperty -Path $accentKey -Name 'AccentPalette' -Value $palette -PropertyType Binary -Force | Out-Null
    New-ItemProperty -Path $accentKey -Name 'AccentColorMenu' -Value $abgr -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $accentKey -Name 'StartColorMenu' -Value ([int]0xFFAB0D68) -PropertyType DWord -Force | Out-Null

    $dwm = 'HKCU:\Software\Microsoft\Windows\DWM'
    New-ItemProperty -Path $dwm -Name 'AccentColor' -Value $abgr -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $dwm -Name 'ColorizationColor' -Value $argb -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $dwm -Name 'ColorizationAfterglow' -Value $argb -PropertyType DWord -Force | Out-Null
    # Purple window title bars
    New-ItemProperty -Path $dwm -Name 'ColorPrevalence' -Value 1 -PropertyType DWord -Force | Out-Null

    # Do not pick the accent from the wallpaper automatically
    New-ItemProperty -Path 'HKCU:\Control Panel\Desktop' -Name 'AutoColorization' -Value 0 -PropertyType DWord -Force | Out-Null
    Write-Output 'Accent color set to #A032F0'
}

if ($Cursor) {
    # SPI_SETCURSORS: reload cursors from the registry
    [void][NativeUi]::SystemParametersInfo(0x57, 0, [IntPtr]::Zero, $SPIF_UPDATE_AND_SEND)
    Write-Output 'Cursors reloaded'
}

if ($StartTranslucentTB) {
    $pkg = Get-AppxPackage -Name '*TranslucentTB*' | Select-Object -First 1
    if ($pkg) {
        $appId = (Get-AppxPackageManifest -Package $pkg.PackageFullName).Package.Applications.Application.Id | Select-Object -First 1
        Start-Process -FilePath ('shell:AppsFolder\' + $pkg.PackageFamilyName + '!' + $appId)
        Write-Output 'TranslucentTB started'
    } else {
        Write-Output 'TranslucentTB is not installed'
    }
}
exit 0
