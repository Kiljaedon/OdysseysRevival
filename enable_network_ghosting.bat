@echo off
setlocal

echo ==========================================
echo ENABLE NETWORK GHOSTING ACCESS (Windows)
echo ==========================================
echo.
echo This opens this PC to another PC on your LAN so it can
echo be discovered and imaged (ghosted). Run as Administrator.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo ERROR: Please right-click this file and "Run as administrator".
    pause
    exit /b 1
)

echo [1/6] Set current network to Private (required for discovery)...
powershell -NoProfile -Command "Get-NetConnectionProfile | Set-NetConnectionProfile -NetworkCategory Private" 2>nul

echo [2/6] Enable Network Discovery firewall rules...
netsh advfirewall firewall set rule group="Network Discovery" new enable=Yes >nul

echo [3/6] Enable File and Printer Sharing (SMB 139/445)...
netsh advfirewall firewall set rule group="File and Printer Sharing" new enable=Yes >nul

echo [4/6] Allow inbound ICMP (ping) so other PC can find you...
netsh advfirewall firewall add rule name="ICMP Allow incoming V4 echo request" ^
    protocol=icmpv4:8,any dir=in action=allow >nul 2>&1

echo [5/6] Start and auto-start discovery services...
for %%S in (FDResPub SSDPSRV upnphost fdPHost Dnscache) do (
    sc config %%S start= auto >nul
    net start %%S >nul 2>&1
)

echo [6/6] Enable SMB server (LanmanServer)...
sc config LanmanServer start= auto >nul
net start LanmanServer >nul 2>&1

echo.
echo ==========================================
echo DONE. This PC should now be visible on the LAN.
echo ==========================================
echo.
echo This PC's IP addresses:
powershell -NoProfile -Command "Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike 'Loopback*' -and $_.IPAddress -notlike '169.*' } | Select-Object -ExpandProperty IPAddress"
echo.
echo Hostname:
hostname
echo.
echo On the OTHER computer, use one of:
echo   - \\%COMPUTERNAME%     (by name)
echo   - \\IP-ADDRESS         (by IP listed above)
echo   - ping %COMPUTERNAME%  (to verify reachability)
echo.
echo If the ghosting tool (Clonezilla, Macrium, Acronis, etc.)
echo needs a specific port, tell me which tool and I'll add
echo its firewall rule.
echo.
pause
