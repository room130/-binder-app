# 画面全体をスクショして保存 + クリップボードにコピーするスクリプト
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$bounds = [System.Windows.Forms.SystemInformation]::VirtualScreen
$bmp = New-Object System.Drawing.Bitmap $bounds.Width, $bounds.Height
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.CopyFromScreen($bounds.Location, [System.Drawing.Point]::Empty, $bounds.Size)

# 保存先フォルダ(デスクトップ\Screenshots)
$folder = Join-Path $env:USERPROFILE "Desktop\Screenshots"
New-Item -ItemType Directory -Force -Path $folder | Out-Null

$fileName = "screenshot_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".png"
$path = Join-Path $folder $fileName

$bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
[System.Windows.Forms.Clipboard]::SetImage($bmp)

$graphics.Dispose()
$bmp.Dispose()
