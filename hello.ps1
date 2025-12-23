# =========================
# Hello App v1
# =========================

$CurrentVersion = 2
$VersionUrl = 'https://raw.githubusercontent.com/KTheLearner/ps-autoupdate-test/main/version.txt'

function Invoke-AutoUpdate {
    try {
        $data = Invoke-WebRequest $VersionUrl -UseBasicParsing
    } catch {
        Write-Host "Update check failed"
        return
    }

    $lines = $data.Content -split "`n"
    $remoteVersion = ($lines | Where-Object { $_ -like 'version=*' }) -replace 'version='
    $scriptUrl = ($lines | Where-Object { $_ -like 'scriptUrl=*' }) -replace 'scriptUrl='

    if ([int]$remoteVersion -gt $CurrentVersion) {
        Write-Host "Updating to version $remoteVersion..."

        $temp = "$PSCommandPath.new"
        Invoke-WebRequest $scriptUrl -OutFile $temp -UseBasicParsing

        Move-Item $temp $PSCommandPath -Force
        Write-Host "Update complete. Restarting..."
        powershell -ExecutionPolicy Bypass -File $PSCommandPath
        exit
    }
}

Invoke-AutoUpdate

Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.MessageBox]::Show("Hello World", "Test App v2")
