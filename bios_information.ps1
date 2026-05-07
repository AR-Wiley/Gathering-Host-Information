$arr = @("8.8.8.8", "8.8.4.4", "192.168.1.1")


function bios_information {
    param (
        [array]$device
    )

    $onlineDevices = @()

    $device | ForEach-Object {
        $check = Test-NetConnection -ComputerName $_ -Port 5985 -WarningAction SilentlyContinue

        if ($check.TcpTestSucceeded) {
            $onlineDevices += $_     
        }
    }

    if ($onlineDevices) {
        Invoke-Command -ComputerName $onlineDevices -ScriptBlock {
            Get-CimInstance Win32_Bios | Select-Object Version,Manufacturer,Name
        }
    } else {
        Write-Host "No devices were reachable." -ForegroundColor Red
    }
}
