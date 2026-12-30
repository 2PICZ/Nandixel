# Installs Nandixel on Windows for the current user. No administrator needed.
#
#   irm https://raw.githubusercontent.com/2PICZ/Nandixel/main/install.ps1 | iex

& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # the download is much faster without it
    $repository = '2PICZ/Nandixel'
    $file = 'nandixel-windows-x64.zip'
    $url = "https://github.com/$repository/releases/latest/download/$file"
    $folder = Join-Path ([IO.Path]::GetTempPath()) "nandixel-$([guid]::NewGuid())"

    try {
        [Net.ServicePointManager]::SecurityProtocol =
            [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        New-Item -ItemType Directory -Path $folder | Out-Null
        $zip = Join-Path $folder $file

        Write-Host 'Downloading Nandixel...'
        Invoke-WebRequest $url -OutFile $zip -UseBasicParsing
        Invoke-WebRequest "$url.sha256" -OutFile "$zip.sha256" -UseBasicParsing
        $expected = ((Get-Content "$zip.sha256" -Raw).Trim() -split '\s+')[0]
        $actual = (Get-FileHash $zip -Algorithm SHA256).Hash
        if ($actual -ne $expected) {
            throw 'The download is damaged. Please try again.'
        }

        $programs = Join-Path $folder 'nandixel'
        Expand-Archive $zip -DestinationPath $programs
        & (Join-Path $programs 'nandixel.exe') install
        if ($LASTEXITCODE -ne 0) {
            throw 'Nandixel was not installed.'
        }
        # New terminals find the command by themselves, this one needs help.
        $installed = Join-Path $env:LOCALAPPDATA 'Programs\Nandixel'
        if (($env:Path -split ';') -notcontains $installed) {
            $env:Path = "$env:Path;$installed"
        }
    }
    catch {
        Write-Host "Nandixel could not be installed: $($_.Exception.Message)" -ForegroundColor Red
    }
    finally {
        Remove-Item $folder -Recurse -Force -ErrorAction SilentlyContinue
    }
}
