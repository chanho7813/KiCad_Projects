@echo off
setlocal
cd /d "%~dp0"
set "BOARD=%~dp0Wireless_Transceiver.kicad_pcb"
set "SCH=%~dp0Wireless_Transceiver.kicad_sch"
set "CLI=%ProgramFiles%\KiCad\10.0\bin\kicad-cli.exe"
if exist "%CLI%" goto found
set "CLI=kicad-cli.exe"
where "%CLI%" >nul 2>nul
if errorlevel 1 (
  echo KiCad 10 CLI not found. Check installation or add kicad-cli.exe to PATH.
  pause
  exit /b 1
)
:found
set "OUT=%~dp0manufacturing-preview"
if not exist "%OUT%" mkdir "%OUT%"
if not exist "%OUT%\gerber" mkdir "%OUT%\gerber"
echo Educational export only. Not approved for fabrication.
"%CLI%" sch erc --exit-code-violations --output "%OUT%\ERC.rpt" "%SCH%"
if errorlevel 1 goto failed
"%CLI%" pcb drc --refill-zones --schematic-parity --exit-code-violations --output "%OUT%\DRC.rpt" "%BOARD%"
if errorlevel 1 goto failed
"%CLI%" pcb export gerbers --check-zones --layers F.Cu,B.Cu,F.Mask,B.Mask,F.Silkscreen,B.Silkscreen,Edge.Cuts --output "%OUT%\gerber" "%BOARD%"
if errorlevel 1 goto failed
"%CLI%" pcb export drill --format excellon --drill-origin absolute --output "%OUT%\gerber" "%BOARD%"
if errorlevel 1 goto failed
echo Export finished. Open files in KiCad GerbView.
echo Output: "%OUT%"
echo Do not order this educational design.
pause
exit /b 0
:failed
echo Export stopped. Review ERC.rpt, DRC.rpt or CLI error above.
echo Previously exported files may still exist; do not treat them as current.
pause
exit /b 1
