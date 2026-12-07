@echo off
title cmd++
color 0A
cls

echo  cmd++ v2.0  -  type "help" for a list of commands
echo.

:prompt
set "input="
set /p input="C:\> "
if not defined input goto prompt

:: Parse command and first argument
for /f "tokens=1,* delims= " %%a in ("%input%") do (
    set "cmd=%%a"
    set "args=%%b"
)

:: Route commands
if /i "%cmd%"=="help"         goto help
if /i "%cmd%"=="sysinfo"      goto sysinfo
if /i "%cmd%"=="netinfo"      goto netinfo
if /i "%cmd%"=="ip"           goto ipcheck
if /i "%cmd%"=="wifi"         goto wifi
if /i "%cmd%"=="wifilist"     goto wifiprofiles
if /i "%cmd%"=="ports"        goto ports
if /i "%cmd%"=="listen"       goto openports
if /i "%cmd%"=="procs"        goto procs
if /i "%cmd%"=="kill"         goto killproc
if /i "%cmd%"=="disk"         goto diskinfo
if /i "%cmd%"=="clean"        goto tempfiles
if /i "%cmd%"=="startup"      goto startup
if /i "%cmd%"=="services"     goto services
if /i "%cmd%"=="drivers"      goto drivers
if /i "%cmd%"=="users"        goto users
if /i "%cmd%"=="env"          goto envvars
if /i "%cmd%"=="hosts"        goto hosts
if /i "%cmd%"=="ping"         goto pingplus
if /i "%cmd%"=="trace"        goto tracertplus
if /i "%cmd%"=="dnsflush"     goto dnsflush
if /i "%cmd%"=="firewall"     goto firewall
if /i "%cmd%"=="battery"      goto battery
if /i "%cmd%"=="uptime"       goto uptime
if /i "%cmd%"=="hash"         goto hashfile
if /i "%cmd%"=="find"         goto findtext
if /i "%cmd%"=="size"         goto foldersize
if /i "%cmd%"=="rdp"          goto rdp
if /i "%cmd%"=="shutdown"     goto shutdownplus
if /i "%cmd%"=="cancelshut"   goto wakeup
if /i "%cmd%"=="log"          goto eventlog
if /i "%cmd%"=="open"         goto openurl
if /i "%cmd%"=="search"       goto websearch
if /i "%cmd%"=="yt"           goto youtube
if /i "%cmd%"=="speedtest"    goto speedtest
if /i "%cmd%"=="weather"      goto weather
if /i "%cmd%"=="myip"         goto myip
if /i "%cmd%"=="calc"         goto opencalc
if /i "%cmd%"=="notepad"      goto opennotepad
if /i "%cmd%"=="explorer"     goto openexplorer
if /i "%cmd%"=="taskmgr"      goto opentaskmgr
if /i "%cmd%"=="regedit"      goto openregedit
if /i "%cmd%"=="msconfig"     goto openmsconfig
if /i "%cmd%"=="devmgr"       goto opendevmgr
if /i "%cmd%"=="color"        goto changecolor
if /i "%cmd%"=="cls"          cls & goto prompt
if /i "%cmd%"=="exit"         goto quit
if /i "%cmd%"=="quit"         goto quit

echo  Unknown command: %cmd%  -  type "help" to see all commands
goto prompt

:: =====================
::        HELP
:: =====================
:help
cls
echo.
echo  cmd++ Commands
echo  --------------
echo.
echo  SYSTEM
echo    sysinfo      System info (OS, RAM, CPU)
echo    uptime       How long the PC has been on
echo    procs        List running processes
echo    kill         Kill a process by name
echo    services     List Windows services
echo    drivers      List installed drivers
echo    users        Local user accounts
echo    env          Environment variables
echo    startup      Startup programs
echo    disk         Disk usage and health
echo    battery      Generate battery report
echo    clean        Clear temp files
echo.
echo  NETWORK
echo    netinfo      Full network config
echo    ip           Your public IP address
echo    myip         Detailed IP + location info
echo    wifi         Saved WiFi passwords
echo    wifilist     All saved WiFi profiles
echo    ports        Active connections
echo    listen       Listening ports only
echo    ping [host]  Ping a host
echo    trace [host] Traceroute to a host
echo    dnsflush     Flush DNS cache
echo    firewall     Firewall status
echo    rdp [host]   Connect via Remote Desktop
echo    speedtest    Open browser speedtest
echo.
echo  WEB
echo    open [url]   Open a website
echo    search [q]   Google search query
echo    yt [q]       YouTube search
echo    weather [city] Weather for a city
echo.
echo  FILES
echo    hash [file]  MD5 + SHA256 of a file
echo    find         Search text in files
echo    size [path]  Get folder size
echo    hosts        Edit the hosts file
echo.
echo  TOOLS
echo    log          Recent system event log
echo    calc         Open Calculator
echo    notepad      Open Notepad
echo    explorer     Open File Explorer
echo    taskmgr      Open Task Manager
echo    regedit      Open Registry Editor
echo    msconfig     Open System Config
echo    devmgr       Open Device Manager
echo    color [hex]  Change console color (e.g. color 0A)
echo    cls          Clear screen
echo    exit         Exit cmd++
echo.
goto prompt

:: =====================
::       SYSTEM
:: =====================
:sysinfo
cls
echo  ---- SYSTEM INFORMATION ----
systeminfo | findstr /C:"OS Name" /C:"OS Version" /C:"System Type" /C:"Total Physical Memory" /C:"Available Physical Memory" /C:"Processor" /C:"Domain" /C:"Computer Name"
echo.
goto prompt

:uptime
cls
echo  ---- SYSTEM UPTIME ----
net statistics workstation | findstr /C:"Statistics since"
echo.
wmic os get LastBootUpTime /value
echo.
goto prompt

:procs
cls
echo  ---- RUNNING PROCESSES ----
tasklist /FO TABLE
echo.
goto prompt

:killproc
cls
if "%args%"=="" (
    set /p args="  Process name to kill (e.g. notepad.exe): "
)
echo  Killing: %args%
taskkill /IM "%args%" /F
echo.
goto prompt

:services
cls
echo  ---- WINDOWS SERVICES ----
sc queryex type= all state= all | more
echo.
goto prompt

:drivers
cls
echo  ---- INSTALLED DRIVERS ----
driverquery /FO TABLE
echo.
goto prompt

:users
cls
echo  ---- LOCAL USER ACCOUNTS ----
net user
echo.
echo  ---- ADMIN GROUP ----
net localgroup Administrators
echo.
goto prompt

:envvars
cls
echo  ---- ENVIRONMENT VARIABLES ----
set
echo.
goto prompt

:startup
cls
echo  ---- STARTUP PROGRAMS ----
echo  [HKCU]:
reg query HKCU\Software\Microsoft\Windows\CurrentVersion\Run
echo.
echo  [HKLM]:
reg query HKLM\Software\Microsoft\Windows\CurrentVersion\Run
echo.
goto prompt

:diskinfo
cls
echo  ---- DISK USAGE ----
wmic logicaldisk get name,size,freespace,filesystem
echo.
echo  ---- DISK HEALTH ----
wmic diskdrive get status,model
echo.
goto prompt

:battery
cls
echo  ---- BATTERY REPORT ----
powercfg /batteryreport /output "%USERPROFILE%\Desktop\battery_report.html"
echo  Saved to Desktop as battery_report.html
start "" "%USERPROFILE%\Desktop\battery_report.html"
echo.
goto prompt

:tempfiles
cls
echo  ---- CLEARING TEMP FILES ----
del /q /f /s "%TEMP%\*" 2>nul
del /q /f /s "C:\Windows\Temp\*" 2>nul
echo  Done! (In-use files were skipped)
echo.
goto prompt

:: =====================
::       NETWORK
:: =====================
:netinfo
cls
echo  ---- NETWORK CONFIGURATION ----
ipconfig /all
echo.
goto prompt

:ipcheck
cls
echo  ---- PUBLIC IP ----
curl -s https://api.ipify.org
echo.
echo.
goto prompt

:myip
cls
echo  ---- IP + LOCATION INFO ----
curl -s https://ipinfo.io
echo.
echo.
goto prompt

:wifi
cls
echo  ---- SAVED WIFI PASSWORDS ----
for /f "skip=9 tokens=1,2 delims=:" %%a in ('netsh wlan show profiles') do (
    set ssid=%%b
    setlocal enabledelayedexpansion
    set ssid=!ssid:~1!
    for /f "skip=2 tokens=2 delims==" %%c in ('netsh wlan show profile name="!ssid!" key=clear 2^>nul ^| find "Key Content"') do (
        echo   SSID: !ssid!  |  Password:%%c
    )
    endlocal
)
echo.
goto prompt

:wifiprofiles
cls
echo  ---- SAVED WIFI PROFILES ----
netsh wlan show profiles
echo.
goto prompt

:ports
cls
echo  ---- ACTIVE CONNECTIONS ----
netstat -ano
echo.
goto prompt

:openports
cls
echo  ---- LISTENING PORTS ----
netstat -an | findstr LISTENING
echo.
goto prompt

:pingplus
cls
if "%args%"=="" (
    set /p args="  Host to ping: "
)
echo  ---- PING: %args% ----
ping -n 10 %args%
echo.
goto prompt

:tracertplus
cls
if "%args%"=="" (
    set /p args="  Host to trace: "
)
echo  ---- TRACEROUTE: %args% ----
tracert %args%
echo.
goto prompt

:dnsflush
cls
echo  ---- FLUSHING DNS ----
ipconfig /flushdns
ipconfig /registerdns
echo  Done!
echo.
goto prompt

:firewall
cls
echo  ---- FIREWALL STATUS ----
netsh advfirewall show allprofiles state
echo.
echo  ---- ACTIVE INBOUND RULES ----
netsh advfirewall firewall show rule name=all dir=in action=allow | findstr "Rule Name:"
echo.
goto prompt

:rdp
cls
if "%args%"=="" (
    set /p args="  Host to connect to: "
)
echo  Connecting to %args%...
mstsc /v:%args%
goto prompt

:speedtest
start "" "https://www.speedtest.net"
echo  Opened speedtest.net
echo.
goto prompt

:: =====================
::         WEB
:: =====================
:openurl
if "%args%"=="" (
    set /p args="  URL to open: "
)
:: Add https:// if no protocol given
echo %args% | findstr /i "://" >nul
if errorlevel 1 set "args=https://%args%"
start "" "%args%"
echo  Opened: %args%
echo.
goto prompt

:websearch
if "%args%"=="" (
    set /p args="  Search query: "
)
set "query=%args: =+%"
start "" "https://www.google.com/search?q=%query%"
echo  Searching Google for: %args%
echo.
goto prompt

:youtube
if "%args%"=="" (
    set /p args="  YouTube search: "
)
set "query=%args: =+%"
start "" "https://www.youtube.com/results?search_query=%query%"
echo  Searching YouTube for: %args%
echo.
goto prompt

:weather
if "%args%"=="" (
    set /p args="  City name: "
)
set "city=%args: =+%"
start "" "https://wttr.in/%city%"
echo  Opening weather for: %args%
echo.
goto prompt

:: =====================
::        FILES
:: =====================
:hashfile
cls
if "%args%"=="" (
    set /p args="  File path: "
)
echo  ---- MD5 ----
certutil -hashfile "%args%" MD5
echo.
echo  ---- SHA256 ----
certutil -hashfile "%args%" SHA256
echo.
goto prompt

:findtext
cls
set /p searchterm="  Text to search for: "
set /p searchpath="  Folder to search in: "
echo  ---- RESULTS ----
findstr /s /i /n "%searchterm%" "%searchpath%\*"
echo.
goto prompt

:foldersize
cls
if "%args%"=="" (
    set /p args="  Folder path: "
)
echo  ---- SIZE: %args% ----
for /f "tokens=3" %%a in ('dir /s /-c "%args%" ^| findstr "File(s)"') do echo  Total: %%a bytes
echo.
dir /s "%args%" | findstr "File(s)"
echo.
goto prompt

:hosts
echo  Opening hosts file in Notepad...
notepad C:\Windows\System32\drivers\etc\hosts
goto prompt

:: =====================
::        TOOLS
:: =====================
:eventlog
cls
echo  ---- RECENT SYSTEM EVENTS ----
wevtutil qe System /c:20 /rd:true /f:text | findstr /C:"Date" /C:"Source" /C:"Level" /C:"Description"
echo.
goto prompt

:opencalc
start calc
echo  Opened Calculator
echo.
goto prompt

:opennotepad
if "%args%"=="" (
    start notepad
) else (
    start notepad "%args%"
)
echo  Opened Notepad
echo.
goto prompt

:openexplorer
if "%args%"=="" (
    start explorer
) else (
    start explorer "%args%"
)
echo  Opened File Explorer
echo.
goto prompt

:opentaskmgr
start taskmgr
echo  Opened Task Manager
echo.
goto prompt

:openregedit
start regedit
echo  Opened Registry Editor
echo.
goto prompt

:openmsconfig
start msconfig
echo  Opened System Configuration
echo.
goto prompt

:opendevmgr
start devmgmt.msc
echo  Opened Device Manager
echo.
goto prompt

:changecolor
if "%args%"=="" (
    set /p args="  Color code (e.g. 0A = black+green, 1F = blue+white): "
)
color %args%
echo  Color changed.
echo.
goto prompt

:shutdownplus
cls
set /p secs="  Shutdown in how many seconds? (3600 = 1hr): "
set /p msg="  Message to show (Enter to skip): "
if "%msg%"=="" (
    shutdown /s /t %secs%
) else (
    shutdown /s /t %secs% /c "%msg%"
)
echo  Shutdown scheduled in %secs% seconds. Use "cancelshut" to cancel.
echo.
goto prompt

:wakeup
cls
shutdown /a
echo  Scheduled shutdown cancelled.
echo.
goto prompt

:quit
cls
echo  Goodbye!
timeout /t 1 >nul
exit
