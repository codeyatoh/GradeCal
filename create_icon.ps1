Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap 512, 512
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.Clear([System.Drawing.Color]::Black)
$bmp.Save("d:\3rd Year Project\Clients (Projects)\GradeCal - Kurt\gradecal\assets\icon\app_icon.png", [System.Drawing.Imaging.ImageFormat]::Png)
