Add-Type -AssemblyName System.Drawing
$imgPath = ".\assets\images\logo.png"
$img = [System.Drawing.Image]::FromFile($imgPath)

$size = [int]$img.Height
$width = [int]$img.Height
$rectDest = New-Object System.Drawing.Rectangle(0, 0, $width, $size)
$rectSrc = New-Object System.Drawing.Rectangle(0, 0, $width, $size)

$bmp = New-Object System.Drawing.Bitmap($width, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.Clear([System.Drawing.Color]::Transparent)
$g.DrawImage($img, $rectDest, $rectSrc, [System.Drawing.GraphicsUnit]::Pixel)

$bmp.Save(".\assets\images\k-icon.png", [System.Drawing.Imaging.ImageFormat]::Png)

$g.Dispose()
$bmp.Dispose()
$img.Dispose()
Write-Host "Done"
