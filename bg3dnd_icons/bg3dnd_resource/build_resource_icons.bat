@echo off
setlocal EnableDelayedExpansion

rem ============================================================================
rem  build_resource_icons.bat
rem
rem  Takes action resource icons dropped in this folder and runs the whole
rem  pipeline in one go:
rem     1) render the five wiki PNG variants
rem          0_Controller_80  80x80  plain resize
rem          1_Normal_48      48x48  plain resize
rem          2_Highlight_48   48x48  brightened + screened blur
rem          3_Missing_48     48x48  greyscale + red tint
rem          4_Used_48        48x48  greyscale
rem     2) convert to DDS and copy into the mod, ten targets in total
rem          Assets/ActionResources_c/Icons          80    LowRes 40
rem          Assets/Shared/Resources                 48    LowRes 24
rem          Assets/Shared/Resources/Highlight       48    LowRes 24
rem          Assets/Shared/Resources/Missing         48    LowRes 24
rem          Assets/Shared/Resources/Used            48    LowRes 24
rem     3) register the five entries per icon in GUI/metadata.lsf
rem     4) archive the source into done/
rem
rem  Usage: drop <IconName>.png (or .dds) in this folder and run this file.
rem         The file name becomes the icon name and must match the
rem         ActionResourceDefinition "Name" value, e.g. StepsOfNight.png
rem         Only this folder is scanned - the output subfolders are not.
rem
rem         build_resource_icons.bat /audit
rem         reports consistency between the wiki folders, the mod and the
rem         resource definitions without touching anything.
rem
rem  NOTE: resource icons are referenced by path, not through the icon atlas,
rem        so there is no newAtlas step here.
rem
rem  NOTE: the mod path below is also reachable through the game install at
rem        ...\Baldurs Gate 3\Data\Mods\DnD2024_...  - that is a symbolic link
rem        to the same folder, so writing here updates both.
rem
rem  NOTE: keep this file pure ASCII. The system code page is UTF-8, and cmd.exe
rem        tracks batch file positions by byte offset - any multi-byte character
rem        desynchronises goto/call parsing and corrupts the script.
rem ============================================================================

set "WIKI_RES=%~dp0"

rem The mod repo is checked out next to this wiki repo (...\bg3dnd and
rem ...\bg3dnd.wiki), so work it out from this script's own location rather
rem than hard-coding it - the project folders have been moved once already.
rem Set BG3DND_ROOT to point somewhere else.
set "MOD_ROOT="
if defined BG3DND_ROOT if exist "%BG3DND_ROOT%\" set "MOD_ROOT=%BG3DND_ROOT%"
if not defined MOD_ROOT for %%P in ("%~dp0..\..\..\bg3dnd") do set "MOD_ROOT=%%~fP"
set "MOD_GUI=%MOD_ROOT%\Mods\DnD2024_897914ef-5c96-053c-44af-0be823f895fe\GUI"
set "RESDEF=%MOD_ROOT%\Public\DnD2024_897914ef-5c96-053c-44af-0be823f895fe\ActionResourceDefinitions\ActionResourceDefinitions.lsx"

rem Full / low resolution sizes. LowRes = half.
set "CTRL=80"
set "CTRL_LOW=40"
set "RES=48"
set "RES_LOW=24"

rem ImageMagick ignores dds:compression=BC7 and silently writes DXT5, so ask for
rem what it actually produces. The existing resource icons made by the toolkit
rem are BC7; DXT5 loads fine alongside them, the same way every ClassIcons entry
rem does.
set "DDSOPT=-define dds:compression=dxt5 -define dds:mipmaps=0"

set "DIR_CTRL=%WIKI_RES%0_Controller_%CTRL%"
set "DIR_NRM=%WIKI_RES%1_Normal_%RES%"
set "DIR_HI=%WIKI_RES%2_Highlight_%RES%"
set "DIR_MIS=%WIKI_RES%3_Missing_%RES%"
set "DIR_USE=%WIKI_RES%4_Used_%RES%"
set "DIR_DONE=%WIKI_RES%done"

set "ASSETS_CTRL=%MOD_GUI%\Assets\ActionResources_c\Icons"
set "ASSETS_NRM=%MOD_GUI%\Assets\Shared\Resources"
set "ASSETS_HI=%MOD_GUI%\Assets\Shared\Resources\Highlight"
set "ASSETS_MIS=%MOD_GUI%\Assets\Shared\Resources\Missing"
set "ASSETS_USE=%MOD_GUI%\Assets\Shared\Resources\Used"
set "LOWRES_CTRL=%MOD_GUI%\AssetsLowRes\ActionResources_c\Icons"
set "LOWRES_NRM=%MOD_GUI%\AssetsLowRes\Shared\Resources"
set "LOWRES_HI=%MOD_GUI%\AssetsLowRes\Shared\Resources\Highlight"
set "LOWRES_MIS=%MOD_GUI%\AssetsLowRes\Shared\Resources\Missing"
set "LOWRES_USE=%MOD_GUI%\AssetsLowRes\Shared\Resources\Used"
set "METADATA=%MOD_GUI%\metadata.lsf"

set "WORK=%TEMP%\bri_%RANDOM%%RANDOM%"
set "RC=0"
set "NAMES="
set "OKCOUNT=0"
set "FAILCOUNT=0"

rem Only pause at the end when launched by double-click.
set "DOPAUSE="
echo %cmdcmdline% | find /i "%~nx0" >nul 2>&1
if not errorlevel 1 set "DOPAUSE=1"

echo.
echo ==== resource icon build ====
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

for %%D in (
    "%ASSETS_CTRL%" "%ASSETS_NRM%" "%ASSETS_HI%" "%ASSETS_MIS%" "%ASSETS_USE%"
    "%LOWRES_CTRL%" "%LOWRES_NRM%" "%LOWRES_HI%" "%LOWRES_MIS%" "%LOWRES_USE%"
) do (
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

for %%D in ("%DIR_CTRL%" "%DIR_NRM%" "%DIR_HI%" "%DIR_MIS%" "%DIR_USE%" "%DIR_DONE%") do (
    if not exist "%%~D\" md "%%~D" >nul 2>&1
)

set "HAVESRC="
for %%F in ("%WIKI_RES%*.png" "%WIKI_RES%*.dds") do set "HAVESRC=1"
if not defined HAVESRC (
    echo No source image to process. Drop the icons here and run again:
    echo   %WIKI_RES%
    echo.
    echo   Run with /audit to check the existing set instead.
    goto :finish
)

rem ------------------------------------------------- 1-2. per icon processing
rem A plain wildcard does not recurse, so the output subfolders are skipped.
for %%F in ("%WIKI_RES%*.png" "%WIKI_RES%*.dds") do call :process_icon "%%~fF" "%%~nF"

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
    echo         Rendered PNGs and source files were left in place - fix and rerun.
    set "RC=1"
    goto :finish
)

rem -------------------------------------------------------------- 4. clean up
echo.
echo [4/4] archive the sources
for %%N in (%NAMES%) do (
    if exist "%WIKI_RES%%%N.png" move /y "%WIKI_RES%%%N.png" "%DIR_DONE%\%%N.png" >nul
    if exist "%WIKI_RES%%%N.dds" move /y "%WIKI_RES%%%N.dds" "%DIR_DONE%\%%N.dds" >nul
    echo   - %%N : source moved to done\
)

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
    echo          rename the file first, e.g. "Steps Of Night.png" -^> StepsOfNight.png
    set /a FAILCOUNT+=1
    goto :eof
)

if exist "%ASSETS_NRM%\%N%.DDS" echo   [warn] %N% already exists in the mod - it will be overwritten.

set "SRCW="
for /f "usebackq delims=" %%W in (`magick identify -format "%%w" "%SRC%" 2^>nul`) do set "SRCW=%%W"
if not defined SRCW (
    echo   [skip] cannot read the image.
    set /a FAILCOUNT+=1
    goto :eof
)
if %SRCW% LSS %CTRL% echo   [warn] source is %SRCW%px wide and will be upscaled to %CTRL%px.

echo   [1/3] wiki PNGs
magick "%SRC%" -resize %CTRL%x%CTRL% -background none -gravity center -extent %CTRL%x%CTRL% "%DIR_CTRL%\%N%.png"
if errorlevel 1 goto :icon_failed
magick "%SRC%" -resize %RES%x%RES% -background none -gravity center -extent %RES%x%RES% "%DIR_NRM%\%N%.png"
if errorlevel 1 goto :icon_failed

rem The three state variants are derived from the normal 48px render so they
rem always share its framing. Recipes carried over from Convert_Resource_Icons.bat.
magick "(" "%DIR_NRM%\%N%.png" -modulate 125,100,100 ")" "(" -clone 0 -blur 0x16 -evaluate multiply 0.5 ")" -compose screen -composite "%DIR_HI%\%N%.png"
if errorlevel 1 goto :icon_failed
magick "%DIR_NRM%\%N%.png" -colorspace Gray -fill red -colorize 50 "%DIR_MIS%\%N%.png"
if errorlevel 1 goto :icon_failed
magick "%DIR_NRM%\%N%.png" -colorspace Gray "%DIR_USE%\%N%.png"
if errorlevel 1 goto :icon_failed

echo   [2/3] controller DDS
call :deploy "%DIR_CTRL%\%N%.png" "%ASSETS_CTRL%" "%LOWRES_CTRL%" %CTRL_LOW%
if errorlevel 1 goto :icon_failed

echo   [3/3] resource panel DDS
call :deploy "%DIR_NRM%\%N%.png" "%ASSETS_NRM%" "%LOWRES_NRM%" %RES_LOW%
if errorlevel 1 goto :icon_failed
call :deploy "%DIR_HI%\%N%.png" "%ASSETS_HI%" "%LOWRES_HI%" %RES_LOW%
if errorlevel 1 goto :icon_failed
call :deploy "%DIR_MIS%\%N%.png" "%ASSETS_MIS%" "%LOWRES_MIS%" %RES_LOW%
if errorlevel 1 goto :icon_failed
call :deploy "%DIR_USE%\%N%.png" "%ASSETS_USE%" "%LOWRES_USE%" %RES_LOW%
if errorlevel 1 goto :icon_failed

set "NAMES=!NAMES!%N% "
set /a OKCOUNT+=1
goto :eof

:icon_failed
echo   [fail] image processing error, this icon is skipped.
set /a FAILCOUNT+=1
goto :eof


rem ============================================================================
rem  one wiki PNG -> full res DDS in the mod + half size DDS in AssetsLowRes
rem  %1 = source png, %2 = Assets dir, %3 = AssetsLowRes dir, %4 = low res size
rem  %N% is the current icon name, set by :process_icon
rem ============================================================================
:deploy
magick "%~1" %DDSOPT% "%WORK%\deploy.DDS"
if errorlevel 1 exit /b 1
copy /y "%WORK%\deploy.DDS" "%~2\%N%.DDS" >nul
if errorlevel 1 exit /b 1
magick "%~1" -resize %~4x%~4 %DDSOPT% "%~3\%N%.DDS"
if errorlevel 1 exit /b 1
exit /b 0


rem ============================================================================
rem  metadata.lsf: backup -> to lsx -> insert -> back to lsf -> verify
rem ============================================================================
:update_metadata
echo [3/4] metadata.lsf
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

set "BRI_LSX=%LSX%"
set "BRI_NAMES=%NAMES%"
set "BRI_MODE=insert"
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
set "BRI_LSX=%VERIFY%"
set "BRI_MODE=verify"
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
set "BRI_MODE=audit"
set "BRI_WIKI=%WIKI_RES%"
set "BRI_MOD_GUI=%MOD_GUI%"
set "BRI_RESDEF=%RESDEF%"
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
    echo     wiki : 0_Controller_%CTRL%\, 1_Normal_%RES%\, 2_Highlight_%RES%\, 3_Missing_%RES%\, 4_Used_%RES%\, done\
)
echo.
if defined DOPAUSE pause
endlocal & exit /b %RC%

::PSCODE
$ErrorActionPreference = 'Stop'
try {
    $mode  = $env:BRI_MODE
    $names = @($env:BRI_NAMES -split '[ ;]' | Where-Object { $_ -ne '' })

    # One icon fans out to five metadata entries. AssetsLowRes has none of its
    # own - the engine picks the folder, the key stays the same.
    function Get-Targets($n) {
        @(
            [pscustomobject]@{ Key = "Assets/ActionResources_c/Icons/$n.png";    Size = 80 }
            [pscustomobject]@{ Key = "Assets/Shared/Resources/$n.png";           Size = 48 }
            [pscustomobject]@{ Key = "Assets/Shared/Resources/Highlight/$n.png"; Size = 48 }
            [pscustomobject]@{ Key = "Assets/Shared/Resources/Missing/$n.png";   Size = 48 }
            [pscustomobject]@{ Key = "Assets/Shared/Resources/Used/$n.png";      Size = 48 }
        )
    }

    # ---------------------------------------------------------------- audit
    if ($mode -eq 'audit') {
        $wiki = $env:BRI_WIKI
        $gui  = $env:BRI_MOD_GUI
        function Names($dir) {
            if (-not (Test-Path $dir)) { return @() }
            @(Get-ChildItem -LiteralPath $dir -File | Where-Object { $_.Extension -match '^\.(png|dds)$' } |
              ForEach-Object { $_.BaseName })
        }
        function Report($label, $set) {
            $set = @($set | Sort-Object)
            if ($set.Count -eq 0) { Write-Output "  ok   $label" }
            else { Write-Output ("  WARN $label ({0}): {1}" -f $set.Count, ($set -join ', ')) }
        }

        $wCtrl = Names (Join-Path $wiki '0_Controller_80')
        $wNrm  = Names (Join-Path $wiki '1_Normal_48')
        $wHi   = Names (Join-Path $wiki '2_Highlight_48')
        $wMis  = Names (Join-Path $wiki '3_Missing_48')
        $wUse  = Names (Join-Path $wiki '4_Used_48')
        $done  = Names (Join-Path $wiki 'done')

        $pairs = [ordered]@{
            'ActionResources_c/Icons'          = 'ActionResources_c\Icons'
            'Shared/Resources'                 = 'Shared\Resources'
            'Shared/Resources/Highlight'       = 'Shared\Resources\Highlight'
            'Shared/Resources/Missing'         = 'Shared\Resources\Missing'
            'Shared/Resources/Used'            = 'Shared\Resources\Used'
        }
        $full = [ordered]@{}
        $low  = [ordered]@{}
        foreach ($k in $pairs.Keys) {
            $full[$k] = Names (Join-Path $gui (Join-Path 'Assets'       $pairs[$k]))
            $low[$k]  = Names (Join-Path $gui (Join-Path 'AssetsLowRes' $pairs[$k]))
        }

        Write-Output "  counts: wiki 80=$($wCtrl.Count) 48=$($wNrm.Count) hi=$($wHi.Count) mis=$($wMis.Count) used=$($wUse.Count) done=$($done.Count)"
        foreach ($k in $pairs.Keys) {
            Write-Output ("          mod  {0,-28} full={1} low={2}" -f $k, $full[$k].Count, $low[$k].Count)
        }
        Write-Output ""

        Report "in 1_Normal_48 but missing from 0_Controller_80" ($wNrm | Where-Object { $wCtrl -notcontains $_ })
        Report "in 1_Normal_48 but missing from 2_Highlight_48"  ($wNrm | Where-Object { $wHi   -notcontains $_ })
        Report "in 1_Normal_48 but missing from 3_Missing_48"    ($wNrm | Where-Object { $wMis  -notcontains $_ })
        Report "in 1_Normal_48 but missing from 4_Used_48"       ($wNrm | Where-Object { $wUse  -notcontains $_ })
        Report "in 1_Normal_48 but missing from done"            ($wNrm | Where-Object { $done  -notcontains $_ })
        Report "in the wiki but not deployed to the mod"         ($wNrm | Where-Object { $full['Shared/Resources'] -notcontains $_ })
        Report "in the mod but missing the wiki source"          ($full['Shared/Resources'] | Where-Object { $wNrm -notcontains $_ })

        foreach ($k in $pairs.Keys) {
            Report "full res but no low res ($k)" ($full[$k] | Where-Object { $low[$k] -notcontains $_ })
        }
        foreach ($k in @('Shared/Resources/Highlight', 'Shared/Resources/Missing', 'Shared/Resources/Used')) {
            Report "in Shared/Resources but no $($k.Split('/')[-1]) variant" ($full['Shared/Resources'] | Where-Object { $full[$k] -notcontains $_ })
        }
        Report "controller icon but no resource panel icon" ($full['ActionResources_c/Icons'] | Where-Object { $full['Shared/Resources'] -notcontains $_ })
        Report "resource panel icon but no controller icon" ($full['Shared/Resources'] | Where-Object { $full['ActionResources_c/Icons'] -notcontains $_ })

        # The icon name is the ActionResourceDefinition "Name" - there is no
        # separate Icon field to follow.
        $resdef = $env:BRI_RESDEF
        if (Test-Path $resdef) {
            $doc = New-Object System.Xml.XmlDocument
            $doc.Load($resdef)
            $defs = @($doc.SelectNodes("/save/region/node[@id='root']/children/node[@id='ActionResourceDefinition']"))
            $all  = @($defs | ForEach-Object { $_.SelectSingleNode("attribute[@id='Name']").GetAttribute('value') })
            $panel = @($defs | Where-Object {
                $a = $_.SelectSingleNode("attribute[@id='ShowOnActionResourcePanel']")
                $null -ne $a -and $a.GetAttribute('value') -eq 'true'
            } | ForEach-Object { $_.SelectSingleNode("attribute[@id='Name']").GetAttribute('value') })

            Write-Output ""
            Write-Output "  ActionResourceDefinitions: $($all.Count) total, $($panel.Count) shown on the resource panel"
            Report "deployed but no ActionResourceDefinition" ($full['Shared/Resources'] | Where-Object { $all -notcontains $_ })
            # Resources that also exist in the base game keep using the vanilla
            # icon, so entries here are worth a look but not always a defect.
            Report "on the panel but no icon in this mod (vanilla icon is fine)" ($panel | Where-Object { $full['Shared/Resources'] -notcontains $_ })
        }
        exit 0
    }

    # ------------------------------------------------------ metadata.lsf work
    $lsx = $env:BRI_LSX
    $doc = New-Object System.Xml.XmlDocument
    $doc.Load($lsx)

    $container = $doc.SelectSingleNode("/save/region[@id='config']/node[@id='config']/children/node[@id='entries']/children")
    if ($null -eq $container) { throw "entries container not found in $lsx" }

    function Get-MapKey($node) { $node.SelectSingleNode("attribute[@id='MapKey']").GetAttribute('value') }
    function Get-Dir($key)     { $key.Substring(0, $key.LastIndexOf('/')) }
    function Get-File($key)    { $key.Substring($key.LastIndexOf('/') + 1) }

    $targets = @()
    foreach ($n in $names) { $targets += Get-Targets $n }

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

        # A few icons imported from other mods sit in the same folder at other
        # sizes, so the sibling we cloned is not always the right shape.
        $sibW = $entries.SelectSingleNode("attribute[@id='w']").GetAttribute('value')
        if ($sibW -ne [string]$t.Size) {
            Write-Output "  [warn] $dir sibling is ${sibW}px, writing $($t.Size)px as usual"
        }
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
