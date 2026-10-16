@echo off
setlocal EnableDelayedExpansion

rem ============================================================================
rem  build_bonusAction_bg_icons.bat
rem
rem  Takes bonus action icon PNGs dropped in this folder and runs the whole
rem  pipeline in one go:
rem     1) resize into the four wiki folders
rem          1_Tooltip_380    380x380  plain resize
rem          2_Controller_144 144x144  plain resize
rem          3_Atlas_64        64x64   composited over bonusAction_bg.DDS
rem          4_Readme_48       48x48   plain resize  (used by Spells.md)
rem     2) convert to DDS and copy into the mod
rem          Assets/Tooltips/Icons                 380x380
rem          Assets/ControllerUIIcons/skills_png   144x144
rem          AssetsLowRes/Tooltips/Icons           192x192
rem          AssetsLowRes/ControllerUIIcons/skills_png  72x72
rem     3) register the atlas entries in GUI/metadata.lsf
rem     4) archive the source PNG into done/
rem     5) print the bg3dnd_hotbarIcons.lsx snippet for the manual atlas step
rem
rem  Usage: drop <IconName>.png in this folder and run this file.
rem         The file name becomes the icon name and must match the
rem         data "Icon" value in the stats, e.g. Spell_Frostbite.png
rem
rem         build_bonusAction_bg_icons.bat /audit
rem         reports consistency between the wiki folders, the mod and the
rem         stats without touching anything.
rem
rem  NOTE: this file is a copy of build_spell_bg_icons.bat and differs in one
rem        place only - the 64x64 atlas tile is composited over
rem        bonusAction_bg.DDS instead of spell_bg.DDS. Everything else, the
rem        wiki folders and the mod targets included, is shared, so fix both
rem        scripts whenever the pipeline changes.
rem
rem  NOTE: like the action script this one picks up every *.png in this folder,
rem        so process the two backgrounds in separate runs.
rem
rem  NOTE: the mod path below is also reachable through the game install at
rem        ...\Baldurs Gate 3\Data\Mods\DnD2024_...  - that is a symbolic link
rem        to the same folder, so writing here updates both.
rem
rem  NOTE: keep this file pure ASCII. The system code page is UTF-8, and cmd.exe
rem        tracks batch file positions by byte offset - any multi-byte character
rem        desynchronises goto/call parsing and corrupts the script.
rem ============================================================================

set "WIKI_ACTION=%~dp0"

rem The mod repo is checked out next to this wiki repo (...\bg3dnd and
rem ...\bg3dnd.wiki), so work it out from this script's own location rather
rem than hard-coding it - the project folders have been moved once already.
rem Set BG3DND_ROOT to point somewhere else.
set "MOD_ROOT="
if defined BG3DND_ROOT if exist "%BG3DND_ROOT%\" set "MOD_ROOT=%BG3DND_ROOT%"
if not defined MOD_ROOT for %%P in ("%~dp0..\..\..\bg3dnd") do set "MOD_ROOT=%%~fP"
set "MOD_GUI=%MOD_ROOT%\Mods\DnD2024_897914ef-5c96-053c-44af-0be823f895fe\GUI"
set "ATLAS_LSX=%MOD_ROOT%\Public\DnD2024_897914ef-5c96-053c-44af-0be823f895fe\GUI\bg3dnd_hotbarIcons.lsx"
set "STATS_DIR=%MOD_ROOT%\Public\DnD2024_897914ef-5c96-053c-44af-0be823f895fe\Stats\Generated\Data"

rem Full / low resolution sizes. LowRes = half, rounded up to a multiple of 4.
set "BIG=380"
set "MID=144"
set "BIG_LOW=192"
set "MID_LOW=72"
set "ATLASPX=64"
set "README=48"

rem ImageMagick ignores dds:compression=BC7 and silently writes DXT5, so ask for
rem what it actually produces. The existing icons made by the toolkit are BC7;
rem DXT5 loads fine alongside them, the same way every ClassIcons entry does.
set "DDSOPT=-define dds:compression=dxt5 -define dds:mipmaps=0"

set "DIR_BIG=%WIKI_ACTION%1_Tooltip_%BIG%"
set "DIR_MID=%WIKI_ACTION%2_Controller_%MID%"
set "DIR_ATL=%WIKI_ACTION%3_Atlas_%ATLASPX%"
set "DIR_RDM=%WIKI_ACTION%4_Readme_%README%"
set "DIR_DONE=%WIKI_ACTION%done"
set "ICONBG=%WIKI_ACTION%bonusAction_bg.DDS"

set "ASSETS_BIG=%MOD_GUI%\Assets\Tooltips\Icons"
set "ASSETS_MID=%MOD_GUI%\Assets\ControllerUIIcons\skills_png"
set "LOWRES_BIG=%MOD_GUI%\AssetsLowRes\Tooltips\Icons"
set "LOWRES_MID=%MOD_GUI%\AssetsLowRes\ControllerUIIcons\skills_png"
set "METADATA=%MOD_GUI%\metadata.lsf"

set "WORK=%TEMP%\bai_%RANDOM%%RANDOM%"
set "RC=0"
set "NAMES="
set "OKCOUNT=0"
set "FAILCOUNT=0"

rem Only pause at the end when launched by double-click.
set "DOPAUSE="
echo %cmdcmdline% | find /i "%~nx0" >nul 2>&1
if not errorlevel 1 set "DOPAUSE=1"

echo.
echo ==== bonus action icon build ====
echo.

md "%WORK%" >nul 2>&1

rem ------------------------------------------------------------ audit only
if /i "%~1"=="/audit" (
    call :run_audit
    set "RC=!errorlevel!"
    goto :finish
)

rem ------------------------------------------------------------ 0. preflight
rem Divine.exe lives under a folder with a non-ASCII name, so locate it by
rem scanning one level below D:\BG3 instead of hard-coding the path.
set "DIVINE="
if defined DIVINE_EXE if exist "%DIVINE_EXE%" set "DIVINE=%DIVINE_EXE%"
if not defined DIVINE (
    for /d %%D in ("D:\BG3\*") do (
        if not defined DIVINE if exist "%%~fD\Packed\Tools\Divine.exe" set "DIVINE=%%~fD\Packed\Tools\Divine.exe"
    )
)
if not defined DIVINE (
    echo [ERROR] Divine.exe not found under D:\BG3\*\Packed\Tools\
    echo         Set DIVINE_EXE to its full path and retry.
    set "RC=1"
    goto :finish
)

where magick >nul 2>&1
if errorlevel 1 (
    echo [ERROR] ImageMagick 'magick' is not on PATH.
    set "RC=1"
    goto :finish
)

if not exist "%MOD_ROOT%\" (
    echo [ERROR] mod project folder not found: %MOD_ROOT%
    echo         Set BG3DND_ROOT to the bg3dnd checkout and retry.
    set "RC=1"
    goto :finish
)

for %%D in ("%ASSETS_BIG%" "%ASSETS_MID%" "%LOWRES_BIG%" "%LOWRES_MID%") do (
    if not exist "%%~D\" (
        echo [ERROR] missing target folder: %%~D
        set "RC=1"
    )
)
if "%RC%"=="1" goto :finish

if not exist "%METADATA%" (
    echo [ERROR] metadata.lsf not found: %METADATA%
    set "RC=1"
    goto :finish
)
if not exist "%ICONBG%" (
    echo [ERROR] bonusAction_bg.DDS not found: %ICONBG%
    set "RC=1"
    goto :finish
)

for %%D in ("%DIR_BIG%" "%DIR_MID%" "%DIR_ATL%" "%DIR_RDM%" "%DIR_DONE%") do (
    if not exist "%%~D\" md "%%~D" >nul 2>&1
)

set "HAVEPNG="
for %%F in ("%WIKI_ACTION%*.png") do set "HAVEPNG=1"
if not defined HAVEPNG (
    echo No PNG to process. Drop the source icons here and run again:
    echo   %WIKI_ACTION%
    echo.
    echo   Run with /audit to check the existing set instead.
    goto :finish
)

rem ------------------------------------------------- 1-2. per icon processing
for %%F in ("%WIKI_ACTION%*.png") do call :process_icon "%%~fF" "%%~nF"

echo.
if %OKCOUNT% EQU 0 (
    echo [ERROR] no icon succeeded, skipping the metadata update.
    set "RC=1"
    goto :finish
)

rem ---------------------------------------------------- 3. metadata.lsf update
call :update_metadata
if errorlevel 1 (
    echo.
    echo [ERROR] metadata.lsf update failed. The original was restored from backup.
    echo         Resized PNGs and source PNGs were left in place - fix and rerun.
    set "RC=1"
    goto :finish
)

rem -------------------------------------------------------------- 4. clean up
echo.
echo [4/5] archive the sources
for %%N in (%NAMES%) do (
    move /y "%WIKI_ACTION%%%N.png" "%DIR_DONE%\%%N.png" >nul
    echo   - %%N : source moved to done\
)

rem ---------------------------------------------------------- 5. atlas notice
echo.
echo [5/5] atlas
set "BAI_NAMES=%NAMES%"
set "BAI_MODE=atlas"
set "BAI_ATLAS_LSX=%ATLAS_LSX%"
set "BAI_ATLAS_DIR=%DIR_ATL%"
call :run_ps "%WORK%\atlas.log"
type "%WORK%\atlas.log"

goto :finish


rem ============================================================================
rem  process one icon.  %1 = full source path, %2 = base name
rem ============================================================================
:process_icon
set "SRC=%~1"
set "N=%~2"
echo [icon] %N%

echo %N%| findstr /r /c:"^[A-Za-z0-9_-][A-Za-z0-9_-]*$" >nul
if errorlevel 1 (
    echo   [skip] name must be ASCII letters, digits, underscore or hyphen - it becomes a MapKey.
    echo          rename the file first, e.g. "Psychic Lance.png" -^> Spell_Enchantment_PsychicLance.png
    set /a FAILCOUNT+=1
    goto :eof
)

if exist "%ASSETS_BIG%\%N%.DDS" echo   [warn] %N% already exists in the mod - it will be overwritten.

set "SRCW="
for /f "usebackq delims=" %%W in (`magick identify -format "%%w" "%SRC%" 2^>nul`) do set "SRCW=%%W"
if not defined SRCW (
    echo   [skip] cannot read the image.
    set /a FAILCOUNT+=1
    goto :eof
)
if %SRCW% LSS %BIG% echo   [warn] source is %SRCW%px wide and will be upscaled to %BIG%px.

echo   [1/4] wiki PNGs
magick "%SRC%" -resize %BIG%x%BIG% -background none -gravity center -extent %BIG%x%BIG% "%DIR_BIG%\%N%.png"
if errorlevel 1 goto :icon_failed
magick "%SRC%" -resize %MID%x%MID% -background none -gravity center -extent %MID%x%MID% "%DIR_MID%\%N%.png"
if errorlevel 1 goto :icon_failed
magick "%SRC%" -resize %README%x%README% -background none -gravity center -extent %README%x%README% "%DIR_RDM%\%N%.png"
if errorlevel 1 goto :icon_failed

echo   [2/4] atlas tile over bonusAction_bg
magick "%ICONBG%" -resize %ATLASPX%x%ATLASPX% "(" "%SRC%" -resize %ATLASPX%x%ATLASPX% ")" -gravity center -composite "%DIR_ATL%\%N%.png"
if errorlevel 1 goto :icon_failed

echo   [3/4] full resolution DDS
magick "%DIR_BIG%\%N%.png" %DDSOPT% "%WORK%\%N%_big.DDS"
if errorlevel 1 goto :icon_failed
magick "%DIR_MID%\%N%.png" %DDSOPT% "%WORK%\%N%_mid.DDS"
if errorlevel 1 goto :icon_failed
copy /y "%WORK%\%N%_big.DDS" "%ASSETS_BIG%\%N%.DDS" >nul
if errorlevel 1 goto :icon_failed
copy /y "%WORK%\%N%_mid.DDS" "%ASSETS_MID%\%N%.DDS" >nul
if errorlevel 1 goto :icon_failed

echo   [4/4] low resolution DDS
magick "%DIR_BIG%\%N%.png" -resize %BIG_LOW%x%BIG_LOW% %DDSOPT% "%LOWRES_BIG%\%N%.DDS"
if errorlevel 1 goto :icon_failed
magick "%DIR_MID%\%N%.png" -resize %MID_LOW%x%MID_LOW% %DDSOPT% "%LOWRES_MID%\%N%.DDS"
if errorlevel 1 goto :icon_failed

set "NAMES=!NAMES!%N% "
set /a OKCOUNT+=1
goto :eof

:icon_failed
echo   [fail] image processing error, this icon is skipped.
set /a FAILCOUNT+=1
goto :eof


rem ============================================================================
rem  metadata.lsf: backup -> to lsx -> insert -> back to lsf -> verify
rem ============================================================================
:update_metadata
echo [3/5] metadata.lsf
set "LSX=%WORK%\metadata.lsx"
set "VERIFY=%WORK%\verify.lsx"
set "PSOUT=%WORK%\ps.log"
set "BAK=%METADATA%.bak"

copy /y "%METADATA%" "%BAK%" >nul
if errorlevel 1 (
    echo   [ERROR] could not create the backup.
    exit /b 1
)

"%DIVINE%" -g bg3 -a convert-resource -i lsf -o lsx -s "%METADATA%" -d "%LSX%" >nul 2>&1
if errorlevel 1 (
    echo   [ERROR] lsf to lsx conversion failed.
    goto :meta_rollback
)

set "BAI_LSX=%LSX%"
set "BAI_NAMES=%NAMES%"
set "BAI_MODE=insert"
call :run_ps "%PSOUT%"
if errorlevel 1 (
    type "%PSOUT%"
    echo   [ERROR] inserting the metadata entries failed.
    goto :meta_rollback
)
type "%PSOUT%"

set "INSERTED="
set "EXPECTED="
for /f "usebackq tokens=2 delims==" %%A in (`findstr /b "INSERTED=" "%PSOUT%"`) do set "INSERTED=%%A"
for /f "usebackq tokens=2 delims==" %%A in (`findstr /b "TOTAL=" "%PSOUT%"`) do set "EXPECTED=%%A"
if not defined EXPECTED (
    echo   [ERROR] could not read the insert result.
    goto :meta_rollback
)

rem Nothing new to write - leave the file alone so a rerun does not churn git.
if "%INSERTED%"=="0" (
    echo   every entry was already registered, metadata.lsf left untouched
    del /f /q "%BAK%" >nul 2>&1
    exit /b 0
)

"%DIVINE%" -g bg3 -a convert-resource -i lsx -o lsf -s "%LSX%" -d "%METADATA%" >nul 2>&1
if errorlevel 1 (
    echo   [ERROR] lsx to lsf conversion failed.
    goto :meta_rollback
)

rem --- guard 1: result must not be truncated (a past run produced an empty file)
for %%S in ("%BAK%")      do set "OLDSIZE=%%~zS"
for %%S in ("%METADATA%") do set "NEWSIZE=%%~zS"
set /a MINSIZE=OLDSIZE*9/10
if %NEWSIZE% LSS %MINSIZE% (
    echo   [ERROR] result is suspiciously small: %OLDSIZE% -^> %NEWSIZE% bytes
    goto :meta_rollback
)

rem --- guard 2: read it back and confirm the entry count and the new keys
"%DIVINE%" -g bg3 -a convert-resource -i lsf -o lsx -s "%METADATA%" -d "%VERIFY%" >nul 2>&1
if errorlevel 1 (
    echo   [ERROR] verification reconversion failed.
    goto :meta_rollback
)
set "BAI_LSX=%VERIFY%"
set "BAI_MODE=verify"
call :run_ps "%PSOUT%"
if errorlevel 1 (
    type "%PSOUT%"
    echo   [ERROR] verification failed, some entries are missing.
    goto :meta_rollback
)
set "ACTUAL="
for /f "usebackq tokens=2 delims==" %%A in (`findstr /b "TOTAL=" "%PSOUT%"`) do set "ACTUAL=%%A"
if not "%ACTUAL%"=="%EXPECTED%" (
    echo   [ERROR] entry count mismatch: expected %EXPECTED%, got %ACTUAL%
    goto :meta_rollback
)

echo   %INSERTED% new entries, %ACTUAL% total, verified
del /f /q "%BAK%" >nul 2>&1
exit /b 0

:meta_rollback
copy /y "%BAK%" "%METADATA%" >nul 2>&1
del /f /q "%BAK%" >nul 2>&1
exit /b 1


rem ============================================================================
rem  consistency report, changes nothing
rem ============================================================================
:run_audit
echo [audit] consistency report
set "BAI_MODE=audit"
set "BAI_WIKI=%WIKI_ACTION%"
set "BAI_MOD_GUI=%MOD_GUI%"
set "BAI_ATLAS_LSX=%ATLAS_LSX%"
set "BAI_STATS_DIR=%STATS_DIR%"
call :run_ps "%WORK%\audit.log"
set "AUDITRC=%errorlevel%"
type "%WORK%\audit.log"
exit /b %AUDITRC%


rem ============================================================================
rem  run the PowerShell block at the end of this file.  %1 = log path
rem ============================================================================
:run_ps
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText('%~f0');$i=$t.IndexOf(':'+':PSCODE');& ([scriptblock]::Create($t.Substring($i+8)))" > "%~1" 2>&1
exit /b %errorlevel%


rem ============================================================================
:finish
if exist "%WORK%" rd /s /q "%WORK%" >nul 2>&1
echo.
echo ==== done ====
if not "%OKCOUNT%%FAILCOUNT%"=="00" echo   %OKCOUNT% ok / %FAILCOUNT% failed
if not "%NAMES%"=="" (
    echo   icons: %NAMES%
    echo.
    echo   Review and commit both repositories yourself:
    echo     mod  : GUI\metadata.lsf   [the DDS files are covered by .gitignore]
    echo     wiki : 1_Tooltip_%BIG%\, 2_Controller_%MID%\, 3_Atlas_%ATLASPX%\, 4_Readme_%README%\, done\
)
echo.
if defined DOPAUSE pause
endlocal & exit /b %RC%

::PSCODE
$ErrorActionPreference = 'Stop'
try {
    $mode  = $env:BAI_MODE
    $names = @($env:BAI_NAMES -split '[ ;]' | Where-Object { $_ -ne '' })

    function Get-AtlasKeys($path) {
        $doc = New-Object System.Xml.XmlDocument
        $doc.Load($path)
        @($doc.SelectNodes("/save/region[@id='IconUVList']/node[@id='root']/children/node[@id='IconUV']"))
    }

    # ---------------------------------------------------------------- atlas
    # The atlas is a 4096x4096 sheet of 64x64 tiles, 64 per row, addressed by a
    # half-texel-inset UV rectangle. Slots are filled in order, so the next free
    # index is simply the current entry count. This only prints - the texture
    # and bg3dnd_hotbarIcons.lsx are still updated by hand.
    if ($mode -eq 'atlas') {
        $lsxPath = $env:BAI_ATLAS_LSX
        if (-not (Test-Path $lsxPath)) {
            Write-Output "  [warn] bg3dnd_hotbarIcons.lsx not found, skipping the atlas hint: $lsxPath"
            exit 0
        }
        $nodes = Get-AtlasKeys $lsxPath
        $used  = @{}
        foreach ($n in $nodes) {
            $u1 = [double]$n.SelectSingleNode("attribute[@id='U1']").GetAttribute('value')
            $v1 = [double]$n.SelectSingleNode("attribute[@id='V1']").GetAttribute('value')
            $col = [int][math]::Round(($u1 * 4096 - 0.5) / 64)
            $row = [int][math]::Round(($v1 * 4096 - 0.5) / 64)
            $used[$row * 64 + $col] = $true
        }

        $keys = @{}
        foreach ($n in $nodes) { $keys[$n.SelectSingleNode("attribute[@id='MapKey']").GetAttribute('value')] = $true }

        $todo = @($names | Where-Object { -not $keys.ContainsKey($_) })
        if ($todo.Count -eq 0) {
            Write-Output "  all icons are already in bg3dnd_hotbarIcons.lsx, nothing to do."
            exit 0
        }

        Write-Output "  bg3dnd_hotbarIcons.lsx has $($nodes.Count) entries. Add the tiles by hand:"
        Write-Output "    texture : Public/.../Assets/Textures/Icons/bg3dnd_hotbarIcons.dds  (4096x4096, 64x64 grid)"
        Write-Output "    tiles   : $env:BAI_ATLAS_DIR"
        Write-Output ""
        $slot = 0
        foreach ($n in $todo) {
            while ($used.ContainsKey($slot)) { $slot++ }
            $used[$slot] = $true
            $col = $slot % 64
            $row = [math]::Floor($slot / 64)
            $u1 = ($col * 64 + 0.5)  / 4096
            $u2 = ($col * 64 + 63.5) / 4096
            $v1 = ($row * 64 + 0.5)  / 4096
            $v2 = ($row * 64 + 63.5) / 4096
            $f = { param($x) ([string][float]$x) }
            Write-Output "  $n  -> slot $slot  (paste at x=$($col * 64), y=$($row * 64))"
            Write-Output '                <node id="IconUV">'
            Write-Output ('                    <attribute id="MapKey" type="FixedString" value="' + $n + '"/>')
            Write-Output ('                    <attribute id="U1" type="float" value="' + (& $f $u1) + '"/>')
            Write-Output ('                    <attribute id="U2" type="float" value="' + (& $f $u2) + '"/>')
            Write-Output ('                    <attribute id="V1" type="float" value="' + (& $f $v1) + '"/>')
            Write-Output ('                    <attribute id="V2" type="float" value="' + (& $f $v2) + '"/>')
            Write-Output '                </node>'
            Write-Output ""
        }
        exit 0
    }

    # ---------------------------------------------------------------- audit
    if ($mode -eq 'audit') {
        $wiki = $env:BAI_WIKI
        $gui  = $env:BAI_MOD_GUI
        function Names($dir) {
            if (-not (Test-Path $dir)) { return @() }
            @(Get-ChildItem -LiteralPath $dir -File | Where-Object { $_.Extension -match '^\.(png|dds)$' } |
              ForEach-Object { $_.BaseName })
        }
        $big  = Names (Join-Path $wiki '1_Tooltip_380')
        $mid  = Names (Join-Path $wiki '2_Controller_144')
        $atl  = Names (Join-Path $wiki '3_Atlas_64')
        $rdm  = Names (Join-Path $wiki '4_Readme_48')
        $done = Names (Join-Path $wiki 'done')
        $modBig = Names (Join-Path $gui 'Assets\Tooltips\Icons')
        $modMid = Names (Join-Path $gui 'Assets\ControllerUIIcons\skills_png')
        $lowBig = Names (Join-Path $gui 'AssetsLowRes\Tooltips\Icons')
        $lowMid = Names (Join-Path $gui 'AssetsLowRes\ControllerUIIcons\skills_png')

        function Report($label, $set) {
            $set = @($set | Sort-Object)
            if ($set.Count -eq 0) { Write-Output "  ok   $label" }
            else { Write-Output ("  WARN $label ({0}): {1}" -f $set.Count, ($set -join ', ')) }
        }

        Write-Output "  counts: wiki 380=$($big.Count) 144=$($mid.Count) 64=$($atl.Count) 48=$($rdm.Count) done=$($done.Count)"
        Write-Output "          mod  380=$($modBig.Count) 144=$($modMid.Count) 192=$($lowBig.Count) 72=$($lowMid.Count)"
        Write-Output ""
        Report "in 1_Tooltip_380 but missing from 2_Controller_144" ($big | Where-Object { $mid -notcontains $_ })
        Report "in 1_Tooltip_380 but missing from 3_Atlas_64"       ($big | Where-Object { $atl -notcontains $_ })
        Report "in 1_Tooltip_380 but missing from done"             ($big | Where-Object { $done -notcontains $_ })
        Report "in the wiki but not deployed to the mod"            ($big | Where-Object { $modBig -notcontains $_ })
        Report "in the mod but missing the wiki source"             ($modBig | Where-Object { $big -notcontains $_ })
        Report "full res but no low res (Tooltips)"                 ($modBig | Where-Object { $lowBig -notcontains $_ })
        Report "full res but no low res (Controller)"               ($modMid | Where-Object { $lowMid -notcontains $_ })
        Report "Tooltips but no ControllerUIIcons"                  ($modBig | Where-Object { $modMid -notcontains $_ })

        # metadata.lsf entries cannot be read without Divine, so compare the
        # atlas instead - it is plain XML.
        if (Test-Path $env:BAI_ATLAS_LSX) {
            $keys = @(Get-AtlasKeys $env:BAI_ATLAS_LSX |
                      ForEach-Object { $_.SelectSingleNode("attribute[@id='MapKey']").GetAttribute('value') })
            Report "deployed but not in bg3dnd_hotbarIcons.lsx" ($modBig | Where-Object { $keys -notcontains $_ })
        }

        # icon names should be referenced by a data "Icon" value somewhere
        $statsDir = $env:BAI_STATS_DIR
        if (Test-Path $statsDir) {
            $icons = @{}
            Get-ChildItem -LiteralPath $statsDir -Filter *.txt -File | ForEach-Object {
                foreach ($m in [regex]::Matches([IO.File]::ReadAllText($_.FullName), 'data\s+"Icon"\s+"([^"]+)"')) {
                    $icons[$m.Groups[1].Value] = $true
                }
            }
            Report "deployed but never used as data `"Icon`"" ($modBig | Where-Object { -not $icons.ContainsKey($_) })
        }
        exit 0
    }

    # ------------------------------------------------------ metadata.lsf work
    $lsx = $env:BAI_LSX
    $doc = New-Object System.Xml.XmlDocument
    $doc.Load($lsx)

    $container = $doc.SelectSingleNode("/save/region[@id='config']/node[@id='config']/children/node[@id='entries']/children")
    if ($null -eq $container) { throw "entries container not found in $lsx" }

    function Get-MapKey($node) { $node.SelectSingleNode("attribute[@id='MapKey']").GetAttribute('value') }
    function Get-Dir($key)     { $key.Substring(0, $key.LastIndexOf('/')) }
    function Get-File($key)    { $key.Substring($key.LastIndexOf('/') + 1) }

    $targets = @()
    foreach ($n in $names) {
        $targets += [pscustomobject]@{ Key = "Assets/Tooltips/Icons/$n.png";               Size = 380 }
        $targets += [pscustomobject]@{ Key = "Assets/ControllerUIIcons/skills_png/$n.png"; Size = 144 }
    }

    if ($mode -eq 'verify') {
        $all  = @($container.SelectNodes("node[@id='Object']"))
        $keys = @{}
        foreach ($node in $all) { $keys[(Get-MapKey $node)] = $true }
        $missing = @($targets | Where-Object { -not $keys.ContainsKey($_.Key) } | ForEach-Object { $_.Key })
        Write-Output "TOTAL=$($all.Count)"
        if ($missing.Count -gt 0) {
            Write-Output ("MISSING=" + ($missing -join ','))
            exit 1
        }
        exit 0
    }

    $inserted = 0
    foreach ($t in $targets) {
        $all = @($container.SelectNodes("node[@id='Object']"))
        if (@($all | Where-Object { (Get-MapKey $_) -eq $t.Key }).Count -gt 0) {
            Write-Output "  = already registered, skipped: $($t.Key)"
            continue
        }

        $dir     = Get-Dir $t.Key
        $file    = Get-File $t.Key
        $sameDir = @($all | Where-Object { (Get-Dir (Get-MapKey $_)) -eq $dir })
        if ($sameDir.Count -eq 0) { throw "metadata has no '$dir' block - check it by hand." }

        # Clone a sibling from the same folder so attribute types and order match exactly.
        $clone = $sameDir[0].CloneNode($true)
        $clone.SelectSingleNode("attribute[@id='MapKey']").SetAttribute('value', $t.Key)
        $entries = $clone.SelectSingleNode("children/node[@id='entries']")
        $entries.SelectSingleNode("attribute[@id='h']").SetAttribute('value', [string]$t.Size)
        $entries.SelectSingleNode("attribute[@id='w']").SetAttribute('value', [string]$t.Size)

        # Insert alphabetically inside that folder's block.
        $anchor = $sameDir | Where-Object {
            [string]::Compare((Get-File (Get-MapKey $_)), $file, $true) -gt 0
        } | Select-Object -First 1

        if ($null -ne $anchor) { [void]$container.InsertBefore($clone, $anchor) }
        else                   { [void]$container.InsertAfter($clone, $sameDir[-1]) }

        Write-Output "  + added: $($t.Key)  [$($t.Size)x$($t.Size)]"
        $inserted++
    }

    $doc.Save($lsx)
    Write-Output "INSERTED=$inserted"
    Write-Output "TOTAL=$(@($container.SelectNodes("node[@id='Object']")).Count)"
    exit 0
}
catch {
    Write-Output "PSERROR: $($_.Exception.Message)"
    exit 1
}
