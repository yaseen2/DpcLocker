$esc = [char]27
$C_HDR  = "$esc[1;38;5;39m"
$C_SEC  = "$esc[1;38;5;75m"
$C_OK   = "$esc[1;38;5;82m"
$C_WARN = "$esc[1;38;5;214m"
$C_ERR  = "$esc[1;38;5;203m"
$R      = "$esc[0m"

Write-Host "$C_HDR===============================================================================$R"
Write-Host " $C_HDR[#] DPCLOCKER :: WINDOWS BROWSER, IFEO, DNS & ENFORCER AUDIT v3$R"
Write-Host "$C_HDR===============================================================================$R`n"

Write-Host " $C_SEC[1. MANAGED BROWSER POLICIES (CHROME & EDGE)]$R"
foreach ($item in @(
    @{ Name="Google Chrome"; Path="HKLM:\SOFTWARE\Policies\Google\Chrome"; Inc="IncognitoModeAvailability"; IsEdge=$false; IsBrave=$false },
    @{ Name="Microsoft Edge"; Path="HKLM:\SOFTWARE\Policies\Microsoft\Edge"; Inc="InPrivateModeAvailability"; IsEdge=$true; IsBrave=$false },
    @{ Name="Brave (Backup)"; Path="HKLM:\SOFTWARE\Policies\BraveSoftware\Brave"; Inc="IncognitoModeAvailability"; IsEdge=$false; IsBrave=$true }
)) {
    $p = Get-ItemProperty -Path $item.Path -ErrorAction SilentlyContinue
    $bl = Get-ItemProperty -Path "$($item.Path)\URLBlocklist" -ErrorAction SilentlyContinue
    $vals = if ($bl) { @($bl.PSObject.Properties | Where-Object { $_.Name -match '^\d+$' } | ForEach-Object { $_.Value.ToString() }) } else { @() }
    $invalidCount = @($vals | Where-Object { $_ -match '\*' }).Count
    $al = Get-ItemProperty -Path "$($item.Path)\URLAllowlist" -ErrorAction SilentlyContinue
    $alCount = if ($al) { @($al.PSObject.Properties | Where-Object { $_.Name -match '^\d+$' }).Count } else { 0 }
    $incOk = ($p.($item.Inc) -eq 1)
    $dohOk = ($p.DnsOverHttpsMode -eq "automatic" -and $p.DnsOverHttpsTemplates -eq "https://doh.familyshield.opendns.com/dns-query")
    $extOk = ($p.ExtensionSettings -like "*vpnProvider*")
    $extra = ""
    if ($item.IsEdge) { $extra = " | SidebarOff=$($p.HubsSidebarEnabled -eq 0) | SearchbarOff=$($p.SearchbarAllowed -eq 0)" }
    if ($item.IsBrave) { $extra = " | TorOff=$($p.TorDisabled -eq 1) | VPNOff=$($p.BraveVPNDisabled -eq 1)" }
    Write-Host "   $($item.Name.PadRight(16)) : IncognitoOff=$incOk | DoHClean=$dohOk | BlockVPNExt=$extOk | GuestOff=$($p.BrowserGuestModeEnabled -eq 0) | URLBlocklist=$($vals.Count) (Invalid=$invalidCount) | URLAllowlist=$alCount$extra"
}

Write-Host "`n $C_SEC[2. KERNEL IFEO UNAUTHORIZED BROWSER BLOCKS]$R"
foreach ($exe in @("brave.exe","BraveUpdate.exe","opera.exe","firefox.exe","vivaldi.exe","comet.exe","tor.exe","duckduckgo.exe")) {
    $dbg = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$exe" -Name "Debugger" -ErrorAction SilentlyContinue).Debugger
    $badge = if ($dbg) { "$C_OK[BLOCKED -> $dbg]$R" } else { "$C_ERR[NOT BLOCKED]$R" }
    Write-Host "   $($exe.PadRight(18)) : $badge"
}

Write-Host "`n $C_SEC[3. NETWORK DNS, SEARCH/DOWNLOADER BLOCKS & GOOD-SITE RESOLUTION]$R"
foreach ($a in (Get-NetAdapter | Where-Object { $_.Status -eq "Up" })) {
    $dns4 = (Get-DnsClientServerAddress -InterfaceAlias $a.Name -AddressFamily IPv4 -ErrorAction SilentlyContinue).ServerAddresses -join ", "
    $dns6 = (Get-DnsClientServerAddress -InterfaceAlias $a.Name -AddressFamily IPv6 -ErrorAction SilentlyContinue).ServerAddresses -join ", "
    $has6 = [bool](Get-NetRoute -InterfaceAlias $a.Name -AddressFamily IPv6 -DestinationPrefix "::/0" -ErrorAction SilentlyContinue)
    Write-Host "   $($a.Name) IPv4: $dns4 | IPv6: $(if ($dns6) { $dns6 } else { '(none - IPv4-only, zero stall)' }) | HasIPv6Route=$has6"
}
foreach ($hostTest in @("notebooklm.google.com","notebook.google.com","cssprep.com.pk","cssprepforum.com","developer.mozilla.org","en.wikipedia.org","www.google.com","yahoo.com","search.yahoo.com","bing.com","savefrom.net","9xbuddy.org","cobalt.tools","brave.com","onlyfans.com","pornhub.com")) {
    $res = (Resolve-DnsName $hostTest -Type A -ErrorAction SilentlyContinue | Where-Object { $_.Type -eq 'A' } | Select-Object -ExpandProperty IPAddress) -join ", "
    if (-not $res) { $res = "NXDOMAIN (Blocked)" }
    Write-Host "   Resolve $($hostTest.PadRight(22)) -> $res"
}

Write-Host "`n $C_SEC[4. SYSTEM ENFORCER & INTERACTIVE SENTINEL STATUS]$R"
$repoRoot = Split-Path -Parent $PSScriptRoot
$task = Get-ScheduledTask -TaskName "DpcLockerSystemEnforcer" -ErrorAction SilentlyContinue
if ($task) {
    Write-Host "   Scheduled Task DpcLockerSystemEnforcer : State=$($task.State) | User=$($task.Principal.UserId)"
} else {
    Write-Host "   Scheduled Task DpcLockerSystemEnforcer : $C_WARN[Hidden from non-elevated query - checking Session 0 PID]$R"
}
$pidChecks = @(
    @{ Label="Session-0 SYSTEM Enforcer"; Pattern=".system_enforcer.pid" },
    @{ Label="Session-1 Sentinel";        Pattern=".sentinel_*.pid" },
    @{ Label="Session-1 Watchdog Alpha";  Pattern=".watchdog_*.pid" },
    @{ Label="Session-1 Guard Beta";      Pattern=".guard_*.pid" }
)
foreach ($pc in $pidChecks) {
    $files = Get-ChildItem -Path $repoRoot -Filter $pc.Pattern -Force -ErrorAction SilentlyContinue
    if (-not $files) {
        Write-Host "   $($pc.Label.PadRight(26)) : $C_ERR[NOT RUNNING - no PID file]$R"
        continue
    }
    foreach ($f in $files) {
        $pidVal = (Get-Content $f.FullName -Raw -ErrorAction SilentlyContinue).Trim()
        $pr = if ($pidVal -match '^\d+$') { Get-Process -Id ([int]$pidVal) -ErrorAction SilentlyContinue } else { $null }
        if ($pr) {
            Write-Host "   $($pc.Label.PadRight(26)) : $C_OK[ALIVE]$R PID=$pidVal Session=$($pr.SessionId) ($($pr.ProcessName))"
        } else {
            Write-Host "   $($pc.Label.PadRight(26)) : $C_ERR[STALE PID $pidVal]$R"
        }
    }
}
Write-Host "`n$C_HDR===============================================================================$R"
