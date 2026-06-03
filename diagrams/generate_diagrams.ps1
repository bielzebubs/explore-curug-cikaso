Add-Type -AssemblyName System.Drawing

function DrawTextCentered {
    param(
        [System.Drawing.Graphics]$g,
        [System.Drawing.Font]$font,
        $brush,
        [System.Drawing.Rectangle]$rect,
        [string]$text
    )
    $size = $g.MeasureString($text, $font)
    $x = $rect.X + (($rect.Width - $size.Width) / 2)
    $y = $rect.Y + (($rect.Height - $size.Height) / 2)
    $g.DrawString($text, $font, $brush, $x, $y)
}

function DrawArrow {
    param(
        [System.Drawing.Graphics]$g,
        [System.Drawing.Pen]$pen,
        [int]$x1,
        [int]$y1,
        [int]$x2,
        [int]$y2
    )
    $g.DrawLine($pen, $x1, $y1, $x2, $y2)
    $dx = $x2 - $x1
    $dy = $y2 - $y1
    $len = [math]::Sqrt($dx * $dx + $dy * $dy)
    if ($len -le 0) { return }
    $ux = $dx / $len
    $uy = $dy / $len
    $size = 12
    $px = $x2 - $ux * $size
    $py = $y2 - $uy * $size
    $mx = -$uy
    $my = $ux
    $p1x = $px + $mx * 6
    $p1y = $py + $my * 6
    $p2x = $px - $mx * 6
    $p2y = $py - $my * 6
    $points = @(
        [System.Drawing.PointF]::new($x2, $y2),
        [System.Drawing.PointF]::new($p1x, $p1y),
        [System.Drawing.PointF]::new($p2x, $p2y)
    )
    $g.FillPolygon([System.Drawing.Brushes]::Black, $points)
}

function DrawBox {
    param(
        [System.Drawing.Graphics]$g,
        [System.Drawing.Pen]$pen,
        [System.Drawing.Brush]$brush,
        [System.Drawing.Rectangle]$rect,
        [string]$text,
        [System.Drawing.Font]$font
    )
    $g.FillRectangle($brush, $rect)
    $g.DrawRectangle($pen, $rect)
    DrawTextCentered $g $font [System.Drawing.Brushes]::Black $rect $text
}

function DrawOval {
    param(
        [System.Drawing.Graphics]$g,
        [System.Drawing.Pen]$pen,
        [System.Drawing.Brush]$brush,
        [System.Drawing.Rectangle]$rect,
        [string]$text,
        [System.Drawing.Font]$font
    )
    $g.FillEllipse($brush, $rect)
    $g.DrawEllipse($pen, $rect)
    DrawTextCentered $g $font [System.Drawing.Brushes]::Black $rect $text
}

$fontTitle = New-Object System.Drawing.Font('Segoe UI', 18, [System.Drawing.FontStyle]::Bold)
$font = New-Object System.Drawing.Font('Segoe UI', 11)
$pen = New-Object System.Drawing.Pen([System.Drawing.Color]::Black, 2)
$brushBox = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 240, 248, 255))
$bkgBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 245, 250, 255))

# Flowchart image
$flowFile = Join-Path (Get-Location) 'flowchart.png'
$bmp = New-Object System.Drawing.Bitmap 1200, 900
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::FromArgb(255, 245, 250, 255))
$g.FillRectangle($bkgBrush, 0, 0, 1200, 900)
$g.DrawString('Flowchart Aplikasi Curug Cikaso', $fontTitle, [System.Drawing.Brushes]::Black, 20, 15)

$start = New-Object System.Drawing.Rectangle 490, 90, 220, 60
DrawBox $g $pen $brushBox $start 'Start' $font
$screen1 = New-Object System.Drawing.Rectangle 460, 180, 280, 70
DrawBox $g $pen $brushBox $screen1 'SplashScreen`nPengujian Login' $font
DrawArrow $g $pen 600 150 600 180
$decision = New-Object System.Drawing.Rectangle 360, 280, 500, 70
DrawBox $g $pen $brushBox $decision 'Sudah Login?`nYa => MainNavigation`nTidak => AuthScreen' $font
DrawArrow $g $pen 600 250 600 280
$nav = New-Object System.Drawing.Rectangle 320, 380, 560, 70
DrawBox $g $pen $brushBox $nav 'MainNavigation`nTab: Home, Info, Galeri, Kuis, Profil' $font
DrawArrow $g $pen 600 350 600 380
$homeBox = New-Object System.Drawing.Rectangle 120, 480, 220, 70
$infoBox = New-Object System.Drawing.Rectangle 340, 480, 220, 70
$galleryBox = New-Object System.Drawing.Rectangle 560, 480, 220, 70
$quizBox = New-Object System.Drawing.Rectangle 780, 480, 220, 70
$profileBox = New-Object System.Drawing.Rectangle 450, 580, 220, 70
DrawBox $g $pen $brushBox $homeBox 'HomeScreen`nCuaca + Peta' $font
DrawBox $g $pen $brushBox $infoBox 'InfoScreen`nSejarah/Lokasi/Keunikan' $font
DrawBox $g $pen $brushBox $galleryBox 'GalleryScreen`nFilter + Detail' $font
DrawBox $g $pen $brushBox $quizBox 'QuizScreen`nPertanyaan Interaktif' $font
DrawBox $g $pen $brushBox $profileBox 'ProfileScreen`nProfil + Logout' $font
DrawArrow $g $pen 360 410 230 480
DrawArrow $g $pen 470 410 450 480
DrawArrow $g $pen 590 410 650 480
DrawArrow $g $pen 710 410 820 480
DrawArrow $g $pen 600 450 560 580

$bmp.Save($flowFile)
$g.Dispose()
$bmp.Dispose()

# Use case image
$useFile = Join-Path (Get-Location) 'use_case.png'
$bmp2 = New-Object System.Drawing.Bitmap 1100, 720
$g2 = [System.Drawing.Graphics]::FromImage($bmp2)
$g2.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g2.Clear([System.Drawing.Color]::FromArgb(255, 245, 250, 255))
$g2.FillRectangle($bkgBrush, 0, 0, 1100, 720)
$g2.DrawString('Use Case Aplikasi Curug Cikaso', $fontTitle, [System.Drawing.Brushes]::Black, 20, 15)

$actor = New-Object System.Drawing.Rectangle 40, 190, 180, 160
$g2.DrawRectangle($pen, $actor)
DrawTextCentered $g2 $font [System.Drawing.Brushes]::Black $actor 'Pengguna'
$system = New-Object System.Drawing.Rectangle 260, 70, 820, 620
$g2.DrawRectangle($pen, $system)
$systemTitleRect = New-Object System.Drawing.Rectangle 260, 70, 820, 50
DrawTextCentered $g2 $font [System.Drawing.Brushes]::Black $systemTitleRect 'Sistem Aplikasi'

$useCases = @(
    @{Text='Daftar / Akun'; Y=170},
    @{Text='Login'; Y=250},
    @{Text='Lihat Beranda'; Y=330},
    @{Text='Lihat Informasi'; Y=410},
    @{Text='Lihat Galeri'; Y=490},
    @{Text='Main Kuis'; Y=570},
    @{Text='Kelola Profil'; Y=650}
)
foreach ($uc in $useCases) {
    $rect = New-Object System.Drawing.Rectangle 360, ($uc.Y - 30), 560, 60
    DrawOval $g2 $pen $brushBox $rect $uc.Text $font
    DrawArrow $g2 $pen 220 $uc.Y 360 $uc.Y
}

$bmp2.Save($useFile)
$g2.Dispose()
$bmp2.Dispose()

Write-Host "Saved $flowFile and $useFile"
