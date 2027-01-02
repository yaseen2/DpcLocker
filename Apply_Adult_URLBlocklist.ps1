# ==============================================================================
# DPCLOCKER :: ENFORCE VALID CHROMIUM URLBLOCKLIST IN EDGE, CHROME & BRAVE v3
# ==============================================================================
# Injects 100% valid Chromium Enterprise URLBlocklist host & path rules
# (NO invalid *domain* or *.tld wildcards that Chromium silently ignores!).
# Covers:
#   - Adult Tube, Cam, Studio, Creator, Hentai & JAV Domains (+ common mirrors)
#   - Unfiltered Alternative Search Engines (Yahoo, Bing, AOL, Ask, Ecosia, etc.)
#   - Online / All-in-One Video Downloader Websites (Server-Side Video Proxies)
#   - Unauthorized Browsers, Music Streaming & Torrent Indexers
# Also synchronizes CleanBrowsing Adult DoH, SafeSearch, Proxy/VPN Extension
# blocking, and Edge Sidebar / Searchbar lockdown.
# ==============================================================================

$AdultPatterns = @(
    # Major Tube & Video Hubs (+ common mirror domains; bare host covers *.domain automatically)
    "xhamster.com", "xhamster.desi", "xhamster.one", "xhamster2.com", "xhamster19.com", "xhamster42.com", "xhamsterlive.com",
    "xhopen.com", "xhlink.com",
    "pornhub.com", "pornhub.org", "pornhubpremium.com", "pornhubselect.com",
    "xvideos.com", "xvideos2.com", "xvideos3.com", "xvideos.es", "xvideos-cdn.com",
    "xnxx.com", "xnxx2.com", "xnxx3.com", "xnxx.tv", "xnxx.health",
    "redtube.com", "youporn.com", "spankbang.com", "spankbang.party", "tube8.com",
    "beeg.com", "tnaflix.com", "drtuber.com", "eporner.com", "hqporner.com",
    "thumbzilla.com", "porn555.com", "porn300.com", "pornbox.com", "porntube.com",
    "porndoe.com", "pornmd.com", "fuq.com", "nudevista.com", "tubegalore.com",
    "sublimeporno.com", "xcafe.com", "ixxx.com", "txxx.com", "pornhat.com",
    "vxxx.com", "xbabe.com", "freeomovie.to", "freeomovie.info", "faphouse.com",
    "daftsex.com", "daftsex.hd", "heavy-r.com", "motherless.com", "erome.com",
    "pornpics.com", "imagefap.com", "sxyprn.com", "sxyprn.net", "redgifs.com",
    "porntrex.com", "yespornplease.sexy", "vporn.com", "sunporno.com", "nuvid.com",
    "gotporn.com", "4tube.com", "pornerbros.com", "hclips.com", "upornia.com",

    # Premium Studios & Paysites
    "brazzers.com", "naughtyamerica.com", "realitykings.com", "bangbros.com",
    "evilangel.com", "digitalplayground.com", "mofos.com", "twistys.com",
    "kink.com", "adulttime.com", "sweetheartvideo.com", "babes.com", "puremature.com",

    # Live Cam & Adult Chat Networks
    "chaturbate.com", "stripchat.com", "camsoda.com", "bongacams.com",
    "livejasmin.com", "cam4.com", "myfreecams.com", "flirt4free.com",
    "camwhores.tv", "camwhores.video", "imlive.com", "streamate.com",
    "adultfriendfinder.com", "cams.com",

    # Creator & Paywall Adult Platforms
    "onlyfans.com", "fansly.com", "loyalfans.com", "manyvids.com",
    "clips4sale.com", "modelhub.com",

    # Hentai & Anime Adult Platforms
    "nhentai.net", "nhentai.to", "hentaihaven.xxx", "hanime.tv", "e-hentai.org",
    "hitomi.la", "tsumino.com", "fakku.net", "luscious.net", "hentai2read.com",
    "rule34.xxx", "rule34.paheal.net", "gelbooru.com", "tbib.org",

    # Asian / JAV Networks
    "javlibrary.com", "javbus.com", "jable.tv", "missav.com", "missav.ws",
    "missav.ai", "7mmtv.sx", "7mmtv.tv", "avgle.com", "javhd.com",
    "supjav.com", "netflav.com", "onejav.com"
)

$MusicAndVpnPatterns = @(
    # Online VPN App
    "onlinevpn.app",

    # Music Streaming & Audio Platforms (Preserving standard YouTube)
    "music.youtube.com", "spotify.com", "open.spotify.com", "play.spotify.com",
    "soundcloud.com", "music.apple.com", "music.amazon.com", "music.amazon.co.uk",
    "music.amazon.in", "deezer.com", "tidal.com", "listen.tidal.com", "pandora.com",
    "gaana.com", "jiosaavn.com", "saavn.com", "wynk.in", "hungama.com",
    "bandcamp.com", "audiomack.com", "qobuz.com", "napster.com", "tunein.com",
    "iheart.com", "last.fm", "mixcloud.com"
)

$TorrentAndPiracyPatterns = @(
    "thepiratebay.org", "thepiratesproxy.org", "tpb.party", "pirateproxy.live",
    "1337x.to", "1337x.st", "yts.mx", "yts.lt", "yts.am",
    "torrentgalaxy.to", "torrentgalaxy.mx", "limetorrents.lol", "limetorrents.cc",
    "nyaa.si", "eztv.re", "magnetdl.com"
)

$UnauthorizedBrowserPatterns = @(
    # Keep developer.mozilla.org accessible by blocking only specific mozilla download/main subdomains
    "brave.com", "bravesoftware.com", "search.brave.com",
    "opera.com", "www.mozilla.org", "download.mozilla.org", "ftp.mozilla.org", "releases.mozilla.org",
    "firefox.com", "vivaldi.com", "torproject.org",
    "waterfox.net", "librewolf.net", "arc.net", "thorium.rocks",
    "zen-browser.app", "floorp.app", "mullvad.net"
)

$UnfilteredSearchPatterns = @(
    # Google SafeSearch is the single allowed search engine
    "yahoo.com", "bing.com", "aol.com", "ask.com", "ecosia.org", "dogpile.com",
    "gibiru.com", "metager.org", "lycos.com", "excite.com", "webcrawler.com",
    "baidu.com", "sogou.com", "search.naver.com", "kagi.com",
    "searx.be", "searx.space", "searxng.site",
    "duckduckgo.com", "startpage.com", "qwant.com", "yandex.com", "yandex.ru",
    "presearch.com", "mojeek.com", "swisscows.com"
)

$OnlineVideoDownloaderPatterns = @(
    # Server-Side Online / All-in-One Video Downloaders (Bypass DNS/Hosts by fetching remotely!)
    "cobalt.tools", "savefrom.net", "sfrom.net", "ssyoutube.com", "ssyoutube.online",
    "9xbuddy.org", "9xbuddy.com", "9xbuddy.in", "9xbuddy.xyz",
    "tubeoffline.com", "pastedownload.com", "savethevideo.com", "savethevideo.net",
    "keepvid.pro", "keepvid.ch", "keepvid.works", "keepvid.to", "keepvid.site",
    "clipconverter.cc", "fetchfile.net", "distillvideo.com",
    "allinonedownloader.com", "allinonedownloader.in", "oneforalldownloader.com",
    "download4.cc", "onlinevideoconverter.pro", "onlinevideoconverter.com",
    "loader.to", "ddownr.com", "tubeninja.net", "offliberty.com", "catchvideo.net",
    "qdownloader.cc", "qdownloader.io", "givefastlink.com", "videofk.com",
    "downvideo.net", "viddownloader.com", "videodownloaderpro.net",
    "allvideodownloader.cc", "freevideodownloader.net", "vidsave.net",
    "savetube.me", "savetube.io", "getvideo.org", "deturl.com", "clipzag.com",
    "dirpy.com", "dreambuster.com",
    "y2mate.com", "y2mate.is", "y2mate.nu", "y2mate.lol", "y2meta.com", "y2meta.app",
    "yt1s.com", "yt1s.ltd", "yt1s.de", "10downloader.com", "fdownloader.net",
    "x2download.app", "x2download.com", "snapsave.app", "snapsave.io", "snapinsta.app",
    "ssstik.io", "vidinsta.app", "rapidsave.com", "redv.co", "getfvid.com",
    "bitdownloader.io", "converto.io", "flvto.biz", "2conv.com", "ytmp3.cc",
    "ytmp3.nu", "tomp3.cc", "notube.lol", "notube.net", "genyoutube.net",
    "genyoutube.online", "pwnyoutube.com", "addyoutube.com", "mp3juices.cc",
    "locoloader.com", "steptodown.com", "fastfrom.com", "videograbber.net",
    "tubegrabber.com", "saveporn.net", "pornhubdownloader.io", "xvideosdownloader.net",
    "fdown.net", "snaptik.app", "tikmate.online", "twittervideodownloader.com",
    "ssstwitter.com", "redditsave.com", "twitsave.com", "keepdownloading.com",
    "video-saver.net", "downloadvideo.io", "instavideosave.net", "savenow.to",
    "cnvmp3.com", "ezmp3.cc", "youdownload.net", "savevid.net", "getloady.com",
    "saveas.co", "vdownloader.com", "video-downloader-online.com",
    "online-video-downloader.com", "free-video-downloader.com", "downloader.tube",
    "videodownloader.tube", "hdvideodownloader.com", "anyvideodownloader.com",
    "smallseotools.com/video-downloader", "smallseotools.com/online-video-downloader",
    "publer.io/tools/media-downloader"
)

$AllPatternsToBlock = $AdultPatterns + $MusicAndVpnPatterns + $TorrentAndPiracyPatterns + $UnauthorizedBrowserPatterns + $UnfilteredSearchPatterns + $OnlineVideoDownloaderPatterns

$Targets = @(
    "HKLM:\SOFTWARE\Policies\Microsoft\Edge",
    "HKLM:\SOFTWARE\Policies\Google\Chrome",
    "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave"
)

foreach ($target in $Targets) {
    $browserName = Split-Path $target -Leaf
    Write-Host "[*] Processing $browserName URLBlocklist..." -ForegroundColor Cyan

    $blockListPath = Join-Path $target "URLBlocklist"
    if (-not (Test-Path $blockListPath)) {
        New-Item -Path $blockListPath -Force | Out-Null
    }

    # Collect existing VALID patterns (purge any legacy invalid *domain* or *.tld patterns!)
    $existingProps = Get-ItemProperty -Path $blockListPath -ErrorAction SilentlyContinue
    $mergedList = New-Object System.Collections.Generic.List[string]
    $seen = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)

    if ($existingProps) {
        foreach ($prop in $existingProps.PSObject.Properties) {
            if ($prop.Name -match '^\d+$' -and $prop.Value) {
                $val = $prop.Value.ToString().Trim()
                # Skip legacy invalid Chromium wildcards (*foo*, *.xxx) and bare mozilla.org
                if ($val -match '\*' -or $val -eq 'mozilla.org') { continue }
                if ($seen.Add($val)) { [void]$mergedList.Add($val) }
            }
        }
    }

    $addedCount = 0
    foreach ($pattern in $AllPatternsToBlock) {
        $p = $pattern.Trim()
        if ($seen.Add($p)) {
            [void]$mergedList.Add($p)
            $addedCount++
        }
    }

    # Rewrite clean, contiguous 1..N registry entries with 100% valid Chromium syntax
    Remove-Item -Path $blockListPath -Recurse -Force -ErrorAction SilentlyContinue
    New-Item -Path $blockListPath -Force | Out-Null
    for ($i = 0; $i -lt $mergedList.Count; $i++) {
        $num = $i + 1
        New-ItemProperty -Path $blockListPath -Name "$num" -Value $mergedList[$i] -PropertyType String -Force | Out-Null
    }

    Write-Host " [+] $browserName`: Wrote $($mergedList.Count) valid URLBlocklist rules (+$addedCount new, 0 invalid wildcards)" -ForegroundColor Green
}

# Apply Chrome, Edge & Brave Core Security Policies (OpenDNS FamilyShield DoH Auto-Failover, SafeSearch, No VPN Extensions, Edge Sidebar Off)
Write-Host "[*] Hardening Chrome, Edge & Brave Enterprise Policies..." -ForegroundColor Cyan
$extSettingsJson = '{"*":{"blocked_permissions":["proxy","vpnProvider"]}}'
$dohTemplate = "https://doh.familyshield.opendns.com/dns-query"
$googleSafeSearchUrl = "https://www.google.com/search?q={searchTerms}&safe=active&ssui=on"
$trustedAllowlistDomains = @(
    "gopayfast.com", "premierpayfast.com", "payfast.io", "payfast.co.za", "apps.net.pk",
    "getsafepay.com", "getsafepay.pk", "safepay.pk", "safepay-docs.netlify.app", "safepay.helpscoutdocs.com",
    "cssprep.com.pk", "cssprepforum.com", "notebooklm.google.com", "notebook.google.com",
    "developer.mozilla.org", "jawabcheck.com"
)

foreach ($policyPath in $Targets) {
    if (-not (Test-Path $policyPath)) { New-Item -Path $policyPath -Force | Out-Null }
    New-ItemProperty -Path $policyPath -Name "ForceGoogleSafeSearch" -Value 1 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "SafeSitesFilterBehavior" -Value 1 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "ForceYouTubeRestrict" -Value 0 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "BrowserGuestModeEnabled" -Value 0 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "BrowserAddPersonEnabled" -Value 0 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "DnsOverHttpsMode" -Value "automatic" -PropertyType String -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "DnsOverHttpsTemplates" -Value $dohTemplate -PropertyType String -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "ProxyMode" -Value "direct" -PropertyType String -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "DefaultSearchProviderEnabled" -Value 1 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "DefaultSearchProviderName" -Value "Google" -PropertyType String -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "DefaultSearchProviderSearchURL" -Value $googleSafeSearchUrl -PropertyType String -Force | Out-Null
    New-ItemProperty -Path $policyPath -Name "ExtensionSettings" -Value $extSettingsJson -PropertyType String -Force | Out-Null

    $allowListPath = Join-Path $policyPath "URLAllowlist"
    if (Test-Path $allowListPath) { Remove-Item -Path $allowListPath -Recurse -Force -ErrorAction SilentlyContinue }
    New-Item -Path $allowListPath -Force | Out-Null
    for ($i = 0; $i -lt $trustedAllowlistDomains.Count; $i++) {
        $num = $i + 1
        New-ItemProperty -Path $allowListPath -Name "$num" -Value $trustedAllowlistDomains[$i] -PropertyType String -Force | Out-Null
    }

    if ($policyPath -like "*Microsoft\Edge") {
        New-ItemProperty -Path $policyPath -Name "InPrivateModeAvailability" -Value 1 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "ForceBingSafeSearch" -Value 2 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "SmartScreenEnabled" -Value 1 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "HubsSidebarEnabled" -Value 0 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "SearchbarAllowed" -Value 0 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "EdgeShoppingAssistantEnabled" -Value 0 -PropertyType DWord -Force | Out-Null
    } else {
        New-ItemProperty -Path $policyPath -Name "IncognitoModeAvailability" -Value 1 -PropertyType DWord -Force | Out-Null
    }

    if ($policyPath -like "*BraveSoftware\Brave") {
        New-ItemProperty -Path $policyPath -Name "TorDisabled" -Value 1 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "BraveVPNDisabled" -Value 1 -PropertyType DWord -Force | Out-Null
        New-ItemProperty -Path $policyPath -Name "BraveAIChatEnabled" -Value 0 -PropertyType DWord -Force | Out-Null
    }
}

Write-Host "[+] Chrome, Edge & Brave Hardening v3 Complete: Valid URLBlocklist + Yahoo/Bing/Downloader Blocks + Edge Sidebar Off." -ForegroundColor Green
