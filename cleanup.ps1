# Remove scheduled task
  schtasks /delete /tn "MicrosoftEdgeUpdateTask" /f 2>$null

  # Remove desktop file
    $desktop = [Environment]::GetFolderPath('Desktop')
  Remove-Item "$desktop\YOU_HAVE_BEEN_PWNED.txt" -Force -ErrorAction SilentlyContinue
  # Remove wallpaper image and restore default
  Remove-Item "$env:TEMP\compromised.bmp" -Force -ErrorAction SilentlyContinue

  Add-Type @"
  using System.Runtime.InteropServices;
  public class WP {
      [DllImport("user32.dll",CharSet=CharSet.Auto)]
      public static extern bool SystemParametersInfo(int a,int b,string c,int d);
  }
"@
  [WP]::SystemParametersInfo(20, 0, "", 3)

  Write-Host "Cleanup complete." -ForegroundColor Green