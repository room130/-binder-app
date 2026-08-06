# クリップボードにある画像(範囲選択スクショの結果)をファイルとして保存するスクリプト
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# クリップボードに画像が入るまで少し待つ(範囲選択が終わるのを待つため)
$maxWait = 30  # 最大30秒待つ
$waited = 0
while (-not [System.Windows.Forms.Clipboard]::ContainsImage() -and $waited -lt $maxWait) {
    Start-Sleep -Milliseconds 500
    $waited += 0.5
}

if ([System.Windows.Forms.Clipboard]::ContainsImage()) {
    $img = [System.Windows.Forms.Clipboard]::GetImage()

    $folder = Join-Path $env:USERPROFILE "Desktop\Screenshots"
    New-Item -ItemType Directory -Force -Path $folder | Out-Null

    $fileName = "screenshot_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".png"
    $path = Join-Path $folder $fileName

    $img.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
}
