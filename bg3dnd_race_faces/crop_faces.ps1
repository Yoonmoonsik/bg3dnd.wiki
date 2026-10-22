# Crops every Race_*.png in this folder to the same 1:1 face region and saves it to .\cropped.
# Screenshots are 5120x2160 toolkit captures of the character creation viewport.
# Viewport top is y=157; the Edit Character/Proceed frame starts at y=1142 (x>=2320),
# so the square must stay inside y 158..1141.
# 스크린샷 은 5120x2160 툴킷 캡처로 캐릭터 생성 뷰포트에서 찍은 것입니다. 툴킷 레이아웃을 리셋한 상태에서 찍으세요.
param(
    [int]$X = 1710,
    [int]$Y = 230,
    [int]$Size = 900
)

Add-Type -AssemblyName System.Drawing

$srcDir = $PSScriptRoot
$outDir = Join-Path $srcDir 'cropped'
New-Item -ItemType Directory -Force $outDir | Out-Null

$rect = New-Object System.Drawing.Rectangle $X, $Y, $Size, $Size

foreach ($file in Get-ChildItem (Join-Path $srcDir 'Race_*.png')) {
    $img = [System.Drawing.Bitmap]::FromFile($file.FullName)
    try {
        $crop = $img.Clone($rect, $img.PixelFormat)
        $crop.Save((Join-Path $outDir $file.Name), [System.Drawing.Imaging.ImageFormat]::Png)
        $crop.Dispose()
        Write-Output "$($file.Name) -> cropped\$($file.Name)"
    } finally {
        $img.Dispose()
    }
}
