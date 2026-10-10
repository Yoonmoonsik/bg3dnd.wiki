@echo off
setlocal EnableDelayedExpansion

rem ============================================================================
rem  build_class_icons.bat
rem
rem  Takes class / subclass icon PNGs dropped in this folder and runs the whole
rem  pipeline in one go:
rem     1) resize to 300x300 and 140x140
rem     2) convert both to DDS
rem     3) copy into the mod's GUI/Assets and GUI/AssetsLowRes
rem     4) register the atlas entries in GUI/metadata.lsf
rem     5) archive the resized PNGs into done/ and delete the source PNG
rem
rem  Usage: drop <IconName>.png in this folder and run this file.
rem         The file name becomes the icon name, e.g. TwilightDomain.png
rem
rem  NOTE: keep this file pure ASCII. The system code page is UTF-8, and cmd.exe
rem        tracks batch file positions by byte offset - any multi-byte character
rem        desynchronises goto/call parsing and corrupts the script.
rem ============================================================================

set "WIKI_CLASS=%~dp0"

rem The mod repo is checked out next to this wiki repo (...\bg3dnd and
rem ...\bg3dnd.wiki), so work it out from this script's own location rather
rem than hard-coding it - the project folders have been moved once already.
rem Set BG3DND_ROOT to point somewhere else.
set "MOD_ROOT="
if defined BG3DND_ROOT if exist "%BG3DND_ROOT%\" set "MOD_ROOT=%BG3DND_ROOT%"
if not defined MOD_ROOT for %%P in ("%~dp0..\..\..\bg3dnd") do set "MOD_ROOT=%%~fP"
set "MOD_GUI=%MOD_ROOT%\Mods\DnD2024_897914ef-5c96-053c-44af-0be823f895fe\GUI"

rem Full / low resolution sizes. LowRes = half, rounded up to a multiple of 4.
set "BIG=300"
set "SMALL=140"
set "BIG_LOW=152"
set "SMALL_LOW=72"

set "DDSOPT=-define dds:compression=BC7 -define dds:mipmaps=0"

set "ASSETS_BIG=%MOD_GUI%\Assets\ClassIcons"
set "ASSETS_SMALL=%MOD_GUI%\Assets\ClassIcons\hotbar"
set "LOWRES_BIG=%MOD_GUI%\AssetsLowRes\ClassIcons"
set "LOWRES_SMALL=%MOD_GUI%\AssetsLowRes\ClassIcons\hotbar"
set "METADATA=%MOD_GUI%\metadata.lsf"

set "WORK=%TEMP%\bci_%RANDOM%%RANDOM%"
set "RC=0"
set "NAMES="
set "OKCOUNT=0"
set "FAILCOUNT=0"

rem Only pause at the end when launched by double-click.
set "DOPAUSE="
echo %cmdcmdline% | find /i "%~nx0" >nul 2>&1
if not errorlevel 1 set "DOPAUSE=1"

echo.
echo ==== class icon build ====
echo.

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

for %%D in ("%ASSETS_BIG%" "%ASSETS_SMALL%" "%LOWRES_BIG%" "%LOWRES_SMALL%") do (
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

if not exist "%WIKI_CLASS%%BIG%\done\" md "%WIKI_CLASS%%BIG%\done" >nul 2>&1
if not exist "%WIKI_CLASS%%SMALL%\done\" md "%WIKI_CLASS%%SMALL%\done" >nul 2>&1

set "HAVEPNG="
for %%F in ("%WIKI_CLASS%*.png") do set "HAVEPNG=1"
if not defined HAVEPNG (
    echo No PNG to process. Drop the source icons here and run again:
    echo   %WIKI_CLASS%
    goto :finish
)

md "%WORK%" >nul 2>&1

rem ------------------------------------------------- 1-4. per icon processing
for %%F in ("%WIKI_CLASS%*.png") do call :process_icon "%%~fF" "%%~nF"

echo.
if %OKCOUNT% EQU 0 (
    echo [ERROR] no icon succeeded, skipping the metadata update.
    set "RC=1"
    goto :finish
)

rem ---------------------------------------------------- 5. metadata.lsf update
call :update_metadata
if errorlevel 1 (
    echo.
    echo [ERROR] metadata.lsf update failed. The original was restored from backup.
    echo         Resized PNGs and source PNGs were left in place - fix and rerun.
    set "RC=1"
    goto :finish
)

rem -------------------------------------------------------------- 6. clean up
echo.
echo [6/6] clean up
for %%N in (%NAMES%) do (
    move /y "%WIKI_CLASS%%BIG%\%%N.png"   "%WIKI_CLASS%%BIG%\done\%%N.png"   >nul
    move /y "%WIKI_CLASS%%SMALL%\%%N.png" "%WIKI_CLASS%%SMALL%\done\%%N.png" >nul
    del /f /q "%WIKI_CLASS%%%N.png" >nul 2>&1
    echo   - %%N : archived to done\, source deleted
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
    set /a FAILCOUNT+=1
    goto :eof
)

set "SRCW="
for /f "usebackq delims=" %%W in (`magick identify -format "%%w" "%SRC%" 2^>nul`) do set "SRCW=%%W"
if not defined SRCW (
    echo   [skip] cannot read the image.
    set /a FAILCOUNT+=1
    goto :eof
)
if %SRCW% LSS %BIG% echo   [warn] source is %SRCW%px wide and will be upscaled to %BIG%px.

echo   [1/4] resize
magick "%SRC%" -resize %BIG%x%BIG% -background none -gravity center -extent %BIG%x%BIG% "%WIKI_CLASS%%BIG%\%N%.png"
if errorlevel 1 goto :icon_failed
magick "%SRC%" -resize %SMALL%x%SMALL% -background none -gravity center -extent %SMALL%x%SMALL% "%WIKI_CLASS%%SMALL%\%N%.png"
if errorlevel 1 goto :icon_failed

echo   [2/4] dds
magick "%WIKI_CLASS%%BIG%\%N%.png"   %DDSOPT% "%WORK%\%N%_big.DDS"
if errorlevel 1 goto :icon_failed
magick "%WIKI_CLASS%%SMALL%\%N%.png" %DDSOPT% "%WORK%\%N%_small.DDS"
if errorlevel 1 goto :icon_failed

echo   [3/4] copy into the mod
copy /y "%WORK%\%N%_big.DDS"   "%ASSETS_BIG%\%N%.DDS"   >nul
if errorlevel 1 goto :icon_failed
copy /y "%WORK%\%N%_small.DDS" "%ASSETS_SMALL%\%N%.DDS" >nul
if errorlevel 1 goto :icon_failed

echo   [4/4] low resolution
magick "%WIKI_CLASS%%BIG%\%N%.png"   -resize %BIG_LOW%x%BIG_LOW%     %DDSOPT% "%LOWRES_BIG%\%N%.DDS"
if errorlevel 1 goto :icon_failed
magick "%WIKI_CLASS%%SMALL%\%N%.png" -resize %SMALL_LOW%x%SMALL_LOW% %DDSOPT% "%LOWRES_SMALL%\%N%.DDS"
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
echo [5/6] metadata.lsf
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

set "BCI_LSX=%LSX%"
set "BCI_NAMES=%NAMES%"
set "BCI_MODE=insert"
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
set "BCI_LSX=%VERIFY%"
set "BCI_MODE=verify"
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
echo   %OKCOUNT% ok / %FAILCOUNT% failed
if not "%NAMES%"=="" echo   icons: %NAMES%
echo.
echo   Review and commit both repositories yourself:
echo     mod  : metadata.lsf   [the DDS files are covered by .gitignore]
echo     wiki : %BIG%\done\*.png, %SMALL%\done\*.png
echo.
if defined DOPAUSE pause
endlocal & exit /b %RC%

::PSCODE
$ErrorActionPreference = 'Stop'
try {
    $lsx   = $env:BCI_LSX
    $mode  = $env:BCI_MODE
    $names = @($env:BCI_NAMES -split '[ ;]' | Where-Object { $_ -ne '' })

    $doc = New-Object System.Xml.XmlDocument
    $doc.Load($lsx)

    $container = $doc.SelectSingleNode("/save/region[@id='config']/node[@id='config']/children/node[@id='entries']/children")
    if ($null -eq $container) { throw "entries container not found in $lsx" }

    function Get-MapKey($node) { $node.SelectSingleNode("attribute[@id='MapKey']").GetAttribute('value') }
    function Get-Dir($key)     { $key.Substring(0, $key.LastIndexOf('/')) }
    function Get-File($key)    { $key.Substring($key.LastIndexOf('/') + 1) }

    $targets = @()
    foreach ($n in $names) {
        $targets += [pscustomobject]@{ Key = "Assets/ClassIcons/$n.png";        Size = 300 }
        $targets += [pscustomobject]@{ Key = "Assets/ClassIcons/hotbar/$n.png"; Size = 140 }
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
