@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ============================================================
REM DEV TOOLS SUITE :: DEV WINDOWS CLEANER
REM Automated Windows C: Drive Cleanup & RAM Cache Purge Utility
REM Provider: AnoS
REM Version: 1.0.0
REM ============================================================

title DEV - DEV WINDOWS CLEANER
mode con cols=100 lines=42 >nul 2>&1

REM --- ANSI Terminal Colors
for /F "delims=" %%E in ('echo prompt $E^| cmd') do set "ESC=%%E"
set "C_RESET=!ESC![0m"
set "C_CYAN=!ESC![96m"
set "C_BLUE=!ESC![94m"
set "C_GREEN=!ESC![92m"
set "C_YELLOW=!ESC![93m"
set "C_RED=!ESC![91m"
set "C_MAGENTA=!ESC![95m"
set "C_WHITE=!ESC![97m"
set "C_GRAY=!ESC![90m"
set "C_BOLD=!ESC![1m"

set "APP_NAME=DEV Windows Cleaner"
set "APP_VERSION=1.0.0"
set "APP_PROVIDER=AnoS"

set "EMPTY_COUNT=0"

REM --- Detect Administrator Privileges
net session >nul 2>&1
if %errorlevel% equ 0 (
    set "IS_ADMIN=1"
    set "PRIV_LABEL=Administrator [Full System & Kernel RAM Purge Unlocked]"
    set "PRIV_COLOR=!C_GREEN!"
) else (
    set "IS_ADMIN=0"
    set "PRIV_LABEL=Standard User [User Temp & Working Set Trim Active]"
    set "PRIV_COLOR=!C_YELLOW!"
)

REM --- Direct CLI Argument Routing
if not "%~1"=="" (
    set "CHOICE=%~1"
    if "%~1"=="1" goto :FULL_CLEANUP
    if /I "%~1"=="full" goto :FULL_CLEANUP
    if /I "%~1"=="all" goto :FULL_CLEANUP
    if "%~1"=="2" goto :CLEAN_TEMP
    if /I "%~1"=="temp" goto :CLEAN_TEMP
    if "%~1"=="3" goto :CLEAN_WUAUSERV
    if /I "%~1"=="update" goto :CLEAN_WUAUSERV
    if /I "%~1"=="wu" goto :CLEAN_WUAUSERV
    if "%~1"=="4" goto :RUN_DISM
    if /I "%~1"=="dism" goto :RUN_DISM
    if "%~1"=="5" goto :RESET_STORE
    if /I "%~1"=="store" goto :RESET_STORE
    if /I "%~1"=="wsreset" goto :RESET_STORE
    if "%~1"=="6" goto :CLEAR_RAM_CACHE
    if /I "%~1"=="ram" goto :CLEAR_RAM_CACHE
    if /I "%~1"=="cache" goto :CLEAR_RAM_CACHE
    if /I "%~1"=="memory" goto :CLEAR_RAM_CACHE
    if "%~1"=="7" goto :ELEVATE_ADMIN
    if /I "%~1"=="elevate" goto :ELEVATE_ADMIN
    if "%~1"=="0" goto :EXIT
    if /I "%~1"=="exit" goto :EXIT
)

goto :MAIN_MENU

REM ------------------------------------------------------------
REM HEADER
REM ------------------------------------------------------------
:HEADER
cls
echo.
echo !C_CYAN!  +==============================================================================+!C_RESET!
echo !C_CYAN!  ^|    ____  _______     __   ______            __        _____       _ __       ^|!C_RESET!
echo !C_CYAN!  ^|   / __ \/ ____/ ^|   / /  /_  __/___  ____  / /____   / ___/__  __(_) /____   ^|!C_RESET!
echo !C_CYAN!  ^|  / / / / __/  ^| ^|  / /    / / / __ \/ __ \/ / ___/   \__ \/ / / / / __/ _ \  ^|!C_RESET!
echo !C_CYAN!  ^| / /_/ / /___  ^| ^| / /    / / / /_/ / /_/ / (__  )   ___/ / /_/ / / /_/  __/  ^|!C_RESET!
echo !C_CYAN!  ^|/_____/_____/  ^|___/     /_/  \____/\____/_/____/   /____/\__,_/_/\__/\___/   ^|!C_RESET!
echo !C_CYAN!  +==============================================================================+!C_RESET!
echo   !C_CYAN!::!C_RESET! !C_WHITE!!C_BOLD!%APP_NAME%!C_RESET!        !C_GRAY![ Provider: !C_WHITE!AnoS!C_GRAY! :: Version: !C_GREEN!v%APP_VERSION%!C_GRAY! :: Platform: !C_CYAN!Windows!C_GRAY! ]!C_RESET!
echo !C_CYAN!  --------------------------------------------------------------------------------!C_RESET!
echo.
exit /b

REM ------------------------------------------------------------
REM MAIN MENU
REM ------------------------------------------------------------
:MAIN_MENU
cls
call :HEADER

echo  !C_WHITE!AUTOMATED WINDOWS C: DRIVE CLEANUP ^& RAM CACHE PURGE!C_RESET!
echo  Clear temporary files, Windows Update cache, WinSxS components, Store cache, and RAM cache.
echo.
echo  !C_GRAY!Security Level: !PRIV_COLOR![!PRIV_LABEL!]!C_RESET!
echo.
echo  !C_WHITE!MAIN MENU!C_RESET!
echo    !C_CYAN![1]!C_RESET!  Full Automated Windows Cleanup + RAM Cache Purge !C_GREEN!(All-in-One)!C_RESET!
echo    !C_CYAN![2]!C_RESET!  Clear User ^& System Temporary Files (!C_GRAY!%%TEMP%% ^& C:\Windows\Temp!C_RESET!)
echo    !C_CYAN![3]!C_RESET!  Clear Windows Update Download Cache (!C_GRAY!SoftwareDistribution!C_RESET!)
echo    !C_CYAN![4]!C_RESET!  Run DISM Component Cleanup (!C_GRAY!WinSxS StartComponentCleanup!C_RESET!)
echo    !C_CYAN![5]!C_RESET!  Reset Microsoft Store Cache (!C_GRAY!wsreset.exe!C_RESET!)
echo    !C_CYAN![6]!C_RESET!  Clear RAM Cache (!C_GREEN!Standby List ^& Process Working Sets!C_RESET!)
if "%IS_ADMIN%"=="0" (
    echo    !C_YELLOW![7]!C_RESET!  Relaunch as Administrator (!C_GRAY!Required for System Temp, WU, DISM ^& Kernel RAM!C_RESET!)
) else (
    echo    !C_GREEN![7]!C_RESET!  Administrator Mode Active (!C_GRAY!Full System ^& Kernel Access!C_RESET!)
)
echo    !C_RED![0]!C_RESET!  Exit
echo.

set "CHOICE="
set /p "CHOICE=Select an option [0-7]: "
if not defined CHOICE (
    set /a EMPTY_COUNT+=1
    if !EMPTY_COUNT! geq 3 goto :EXIT
    goto :MAIN_MENU
)
set "EMPTY_COUNT=0"

if "!CHOICE!"=="1" goto :FULL_CLEANUP
if "!CHOICE!"=="2" goto :CLEAN_TEMP
if "!CHOICE!"=="3" goto :CLEAN_WUAUSERV
if "!CHOICE!"=="4" goto :RUN_DISM
if "!CHOICE!"=="5" goto :RESET_STORE
if "!CHOICE!"=="6" goto :CLEAR_RAM_CACHE
if "!CHOICE!"=="7" goto :ELEVATE_ADMIN
if "!CHOICE!"=="0" goto :EXIT

echo !C_RED!Invalid option. Please choose 0 through 7.!C_RESET!
timeout /t 1 /nobreak >nul 2>&1
goto :MAIN_MENU

REM ------------------------------------------------------------
REM [1] FULL AUTOMATED WINDOWS CLEANUP + RAM CACHE PURGE
REM ------------------------------------------------------------
:FULL_CLEANUP
cls
call :HEADER
echo  !C_WHITE!!C_BOLD!FULL AUTOMATED WINDOWS CLEANUP ^& RAM CACHE PURGE!C_RESET!
echo  ----------------------------------------------------------------------
if "%IS_ADMIN%"=="0" (
    echo  !C_YELLOW![WARN] Running without Administrator privileges.!C_RESET!
    echo  !C_GRAY!System Temp, Windows Update, DISM, and Kernel Standby Purge may be skipped or limited.!C_RESET!
    echo.
)

echo  !C_CYAN![1/6]!C_RESET! Clearing User Temporary Files...
del /q /f /s "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do @rd /s /q "%%x" >nul 2>&1
echo        !C_GREEN![OK] User temporary files cleared.!C_RESET!

echo  !C_CYAN![2/6]!C_RESET! Clearing System Temporary Files...
if "%IS_ADMIN%"=="1" (
    del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
    for /d %%x in ("C:\Windows\Temp\*") do @rd /s /q "%%x" >nul 2>&1
    echo        !C_GREEN![OK] System temporary files cleared.!C_RESET!
) else (
    echo        !C_YELLOW![SKIP] Requires Administrator privileges.!C_RESET!
)

echo  !C_CYAN![3/6]!C_RESET! Clearing Windows Update Download Cache...
if "%IS_ADMIN%"=="1" (
    net stop wuauserv >nul 2>&1
    del /q /f /s "%windir%\SoftwareDistribution\Download\*" >nul 2>&1
    for /d %%x in ("%windir%\SoftwareDistribution\Download\*") do @rd /s /q "%%x" >nul 2>&1
    net start wuauserv >nul 2>&1
    echo        !C_GREEN![OK] Windows Update download cache cleared.!C_RESET!
) else (
    echo        !C_YELLOW![SKIP] Requires Administrator privileges.!C_RESET!
)

echo  !C_CYAN![4/6]!C_RESET! Running DISM Component Cleanup (This may take a few minutes)...
if "%IS_ADMIN%"=="1" (
    DISM /Online /Cleanup-Image /StartComponentCleanup
    echo        !C_GREEN![OK] DISM component cleanup finished.!C_RESET!
) else (
    echo        !C_YELLOW![SKIP] Requires Administrator privileges.!C_RESET!
)

echo  !C_CYAN![5/6]!C_RESET! Resetting Microsoft Store Cache...
start "" /wait wsreset.exe >nul 2>&1
echo        !C_GREEN![OK] Microsoft Store cache reset.!C_RESET!

echo  !C_CYAN![6/6]!C_RESET! Clearing RAM Cache (Working Sets ^& Standby List)...
call :DO_RAM_CACHE_PURGE

echo.
echo  !C_GREEN!======================================================================!C_RESET!
echo  !C_GREEN!  Cleanup ^& RAM Cache Purge Complete!!C_RESET!
echo  !C_GREEN!======================================================================!C_RESET!
echo.
if not "%~1"=="" goto :EXIT
pause
goto :MAIN_MENU

REM ------------------------------------------------------------
REM [2] CLEAR USER & SYSTEM TEMPORARY FILES
REM ------------------------------------------------------------
:CLEAN_TEMP
cls
call :HEADER
echo  !C_WHITE!!C_BOLD!CLEAR USER ^& SYSTEM TEMPORARY FILES!C_RESET!
echo  ----------------------------------------------------------------------
echo.
echo  [1/2] Clearing User Temporary Files (%TEMP%)...
del /q /f /s "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do @rd /s /q "%%x" >nul 2>&1
echo        !C_GREEN![OK] User temporary files cleared.!C_RESET!

echo  [2/2] Clearing System Temporary Files (C:\Windows\Temp)...
if "%IS_ADMIN%"=="1" (
    del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
    for /d %%x in ("C:\Windows\Temp\*") do @rd /s /q "%%x" >nul 2>&1
    echo        !C_GREEN![OK] System temporary files cleared.!C_RESET!
) else (
    echo        !C_YELLOW![WARN] Elevate to Administrator to clean C:\Windows\Temp.!C_RESET!
)

echo.
if not "%~1"=="" goto :EXIT
pause
goto :MAIN_MENU

REM ------------------------------------------------------------
REM [3] CLEAR WINDOWS UPDATE DOWNLOAD CACHE
REM ------------------------------------------------------------
:CLEAN_WUAUSERV
cls
call :HEADER
echo  !C_WHITE!!C_BOLD!CLEAR WINDOWS UPDATE DOWNLOAD CACHE!C_RESET!
echo  ----------------------------------------------------------------------
echo.
if "%IS_ADMIN%"=="0" (
    echo  !C_RED![ERROR] Stopping wuauserv and clearing SoftwareDistribution requires Administrator.!C_RESET!
    echo  !C_GRAY!Use option [7] from the Main Menu to relaunch as Administrator.!C_RESET!
    echo.
    if not "%~1"=="" goto :EXIT
    pause
    goto :MAIN_MENU
)

echo  Stopping Windows Update service (wuauserv)...
net stop wuauserv >nul 2>&1
echo  Clearing %windir%\SoftwareDistribution\Download...
del /q /f /s "%windir%\SoftwareDistribution\Download\*" >nul 2>&1
for /d %%x in ("%windir%\SoftwareDistribution\Download\*") do @rd /s /q "%%x" >nul 2>&1
echo  Restarting Windows Update service (wuauserv)...
net start wuauserv >nul 2>&1
echo.
echo  !C_GREEN![OK] Windows Update download cache cleared.!C_RESET!
echo.
if not "%~1"=="" goto :EXIT
pause
goto :MAIN_MENU

REM ------------------------------------------------------------
REM [4] RUN DISM COMPONENT CLEANUP
REM ------------------------------------------------------------
:RUN_DISM
cls
call :HEADER
echo  !C_WHITE!!C_BOLD!DISM COMPONENT STORE CLEANUP!C_RESET!
echo  ----------------------------------------------------------------------
echo.
if "%IS_ADMIN%"=="0" (
    echo  !C_RED![ERROR] DISM /StartComponentCleanup requires Administrator privileges.!C_RESET!
    echo  !C_GRAY!Use option [7] from the Main Menu to relaunch as Administrator.!C_RESET!
    echo.
    if not "%~1"=="" goto :EXIT
    pause
    goto :MAIN_MENU
)

echo  Running DISM /Online /Cleanup-Image /StartComponentCleanup...
echo  (This may take a few minutes)
echo.
DISM /Online /Cleanup-Image /StartComponentCleanup
echo.
echo  !C_GREEN![OK] DISM component cleanup complete.!C_RESET!
echo.
if not "%~1"=="" goto :EXIT
pause
goto :MAIN_MENU

REM ------------------------------------------------------------
REM [5] RESET MICROSOFT STORE CACHE
REM ------------------------------------------------------------
:RESET_STORE
cls
call :HEADER
echo  !C_WHITE!!C_BOLD!RESET MICROSOFT STORE CACHE!C_RESET!
echo  ----------------------------------------------------------------------
echo.
echo  Executing wsreset.exe...
start "" /wait wsreset.exe >nul 2>&1
echo  !C_GREEN![OK] Microsoft Store cache reset complete.!C_RESET!
echo.
if not "%~1"=="" goto :EXIT
pause
goto :MAIN_MENU

REM ------------------------------------------------------------
REM [6] CLEAR RAM CACHE (STANDBY LIST & WORKING SETS)
REM ------------------------------------------------------------
:CLEAR_RAM_CACHE
cls
call :HEADER
echo  !C_WHITE!!C_BOLD!CLEAR RAM CACHE (STANDBY LIST ^& WORKING SETS)!C_RESET!
echo  ----------------------------------------------------------------------
echo  Reclaims unused RAM by trimming process working sets, flushing DNS cache,
echo  and purging the Windows Kernel Standby List (when elevated).
echo.

call :DO_RAM_CACHE_PURGE

echo.
if not "%~1"=="" goto :EXIT
pause
goto :MAIN_MENU

:DO_RAM_CACHE_PURGE
powershell -NoProfile -ExecutionPolicy Bypass -Command "$os1 = Get-CimInstance Win32_OperatingSystem; $totalGB = [math]::Round($os1.TotalVisibleMemorySize / 1MB, 2); $free1MB = [math]::Round($os1.FreePhysicalMemory / 1KB, 1); $used1GB = [math]::Round(($os1.TotalVisibleMemorySize - $os1.FreePhysicalMemory) / 1MB, 2); Write-Host '        Trimming process working sets...' -ForegroundColor Cyan; $sig = '[DllImport(\"psapi.dll\")] public static extern bool EmptyWorkingSet(IntPtr hProcess);'; Add-Type -MemberDefinition $sig -Name 'WSClean' -Namespace 'Win32' -ErrorAction SilentlyContinue; $trimmed = 0; Get-Process | ForEach-Object { try { if ($_.Handle -ne [IntPtr]::Zero) { if ([Win32.WSClean]::EmptyWorkingSet($_.Handle)) { $trimmed++ } } } catch {} }; Write-Host ('        [OK] Trimmed working sets on ' + $trimmed + ' processes.') -ForegroundColor Green; [System.GC]::Collect(); [System.GC]::WaitForPendingFinalizers(); if (%IS_ADMIN% -eq 1) { try { $sDef = 'using System; using System.Runtime.InteropServices; public class RamStby { [DllImport(\"ntdll.dll\")] public static extern uint NtSetSystemInformation(int c, IntPtr p, int l); [DllImport(\"advapi32.dll\")] public static extern bool OpenProcessToken(IntPtr p, uint a, out IntPtr t); [DllImport(\"advapi32.dll\", CharSet=CharSet.Auto)] public static extern bool LookupPrivilegeValue(string s, string n, out long l); [StructLayout(LayoutKind.Sequential, Pack=1)] public struct TP { public int c; public long l; public int a; } [DllImport(\"advapi32.dll\")] public static extern bool AdjustTokenPrivileges(IntPtr t, bool d, [In] ref TP s, int b, IntPtr p, IntPtr r); public static void Purge() { IntPtr t; if (OpenProcessToken(System.Diagnostics.Process.GetCurrentProcess().Handle, 0x0028, out t)) { TP tp = new TP(); tp.c = 1; tp.a = 2; if (LookupPrivilegeValue(null, \"SeProfileSingleProcessPrivilege\", out tp.l)) { AdjustTokenPrivileges(t, false, ref tp, 0, IntPtr.Zero, IntPtr.Zero); GCHandle h4 = GCHandle.Alloc(4, GCHandleType.Pinned); NtSetSystemInformation(80, h4.AddrOfPinnedObject(), 4); h4.Free(); GCHandle h5 = GCHandle.Alloc(5, GCHandleType.Pinned); NtSetSystemInformation(80, h5.AddrOfPinnedObject(), 4); h5.Free(); GCHandle h3 = GCHandle.Alloc(3, GCHandleType.Pinned); NtSetSystemInformation(80, h3.AddrOfPinnedObject(), 4); h3.Free(); } } } }'; Add-Type -TypeDefinition $sDef -ErrorAction SilentlyContinue; [RamStby]::Purge(); Write-Host '        [OK] Kernel Standby List & Modified Page List purged.' -ForegroundColor Green } catch {} } else { Write-Host '        [INFO] Run as Administrator to also purge Kernel Standby List.' -ForegroundColor Yellow }; try { ipconfig.exe /flushdns >$null 2>&1 } catch {}; Start-Sleep -Milliseconds 500; $os2 = Get-CimInstance Win32_OperatingSystem; $free2MB = [math]::Round($os2.FreePhysicalMemory / 1KB, 1); $used2GB = [math]::Round(($os2.TotalVisibleMemorySize - $os2.FreePhysicalMemory) / 1MB, 2); $freedMB = [math]::Round($free2MB - $free1MB, 1); Write-Host ''; Write-Host ('        Total RAM      : ' + $totalGB + ' GB') -ForegroundColor White; Write-Host ('        Used Before    : ' + $used1GB + ' GB   |   Used After : ' + $used2GB + ' GB') -ForegroundColor White; Write-Host ('        Free RAM Now   : ' + $free2MB + ' MB (' + [math]::Round($free2MB/1024, 2) + ' GB)') -ForegroundColor Green; if ($freedMB -gt 0) { Write-Host ('        RAM Reclaimed  : +' + $freedMB + ' MB') -ForegroundColor Cyan }"
exit /b

REM ------------------------------------------------------------
REM [7] RELAUNCH AS ADMINISTRATOR
REM ------------------------------------------------------------
:ELEVATE_ADMIN
if "%IS_ADMIN%"=="1" (
    echo.
    echo  !C_GREEN!Already running with full Administrator privileges.!C_RESET!
    timeout /t 2 >nul
    goto :MAIN_MENU
)
echo.
echo  Requesting UAC Administrator elevation...
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
if %errorlevel% equ 0 exit /b 0
echo  !C_RED![ERROR] Elevation cancelled or failed.!C_RESET!
timeout /t 2 >nul
goto :MAIN_MENU

REM ------------------------------------------------------------
REM EXIT
REM ------------------------------------------------------------
:EXIT
cls
call :HEADER
echo  !C_GREEN!Thank you for using DEV Windows Cleaner.!C_RESET!
echo  !C_GRAY!Provider: AnoS ^| Developer Tools Suite!C_RESET!
echo.
endlocal
exit /b 0
