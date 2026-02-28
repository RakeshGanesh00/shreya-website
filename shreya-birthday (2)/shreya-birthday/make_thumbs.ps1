Add-Type -AssemblyName System.Drawing

function Make-Thumb([string]$path, [string]$label, [int]$w, [int]$h) {
    $bmp = New-Object System.Drawing.Bitmap($w, $h)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias

    $p1 = New-Object System.Drawing.PointF(0, 0)
    $p2 = New-Object System.Drawing.PointF($w, $h)
    $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush($p1, $p2,
        [System.Drawing.Color]::FromArgb(12, 3, 22),
        [System.Drawing.Color]::FromArgb(30, 8, 50))
    $g.FillRectangle($bg, 0, 0, $w, $h)

    $cx = [int]($w / 2); $cy = [int]($h / 2); $r = 40
    $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(200, 242, 107, 157), 3)
    $g.DrawEllipse($pen, ($cx - $r), ($cy - $r), ($r * 2), ($r * 2))

    $pts = New-Object 'System.Drawing.PointF[]' 3
    $pts[0] = New-Object System.Drawing.PointF(($cx - 14), ($cy - 20))
    $pts[1] = New-Object System.Drawing.PointF(($cx + 22), $cy)
    $pts[2] = New-Object System.Drawing.PointF(($cx - 14), ($cy + 20))
    $fill = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220, 242, 107, 157))
    $g.FillPolygon($fill, $pts)

    $font = New-Object System.Drawing.Font("Arial", 13, [System.Drawing.FontStyle]::Bold)
    $tb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(190, 255, 200, 220))
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = [System.Drawing.StringAlignment]::Center
    $sf.LineAlignment = [System.Drawing.StringAlignment]::Far
    $rect = New-Object System.Drawing.RectangleF(0, 0, $w, ($h - 14))
    $g.DrawString($label, $font, $tb, $rect, $sf)

    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $g.Dispose(); $bmp.Dispose()
    Write-Host "Created: $path"
}

$base = "c:\Users\rakesh ganesh\OneDrive\Desktop\shreya-birthday\love\unlimited-love"

Make-Thumb "$base\thumb-video-1.jpg" "Replace with your thumbnail" 640 360
Make-Thumb "$base\thumb-video-2.jpg" "Replace with your thumbnail" 640 360
Make-Thumb "$base\thumb-video-3.jpg" "Replace with your thumbnail" 360 640

Write-Host "Done."
