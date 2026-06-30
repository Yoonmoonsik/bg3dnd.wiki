@echo off
setlocal enabledelayedexpansion

rem 출력 폴더 생성
for %%d in (
    "0_Controller_80"
    "1_Normal_48"
    "2_Highlight_48"
    "3_Missing_48"
    "4_Used_48"
) do (
    if not exist %%~d mkdir %%~d
)

rem dds, png 모두 처리
for %%f in (*.dds *.png) do (
    if exist "%%f" (
        call :ProcessFile "%%f"
    )
)

echo Done.
goto :eof

:ProcessFile
set "input=%~1"
set "name=%~n1"

echo Processing %~1

magick "%~1" -resize 80x80 "0_Controller_80\!name!.png"
magick "%~1" -resize 48x48 "1_Normal_48\!name!.png"

magick ^
    ^( "%~1" -resize 48x48 -modulate 125,100,100 ^) ^
    ^( -clone 0 -blur 0x16 -evaluate multiply 0.5 ^) ^
    -compose screen -composite "2_Highlight_48\!name!.png"

magick "%~1" -resize 48x48 -colorspace Gray -fill red -colorize 50 "3_Missing_48\!name!.png"
magick "%~1" -resize 48x48 -colorspace Gray "4_Used_48\!name!.png"

goto :eof