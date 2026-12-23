$ErrorActionPreference = 'Continue'
$dir = 'C:\TIToolkit\Reports'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$out = Join-Path $dir "Hardware-$env:COMPUTERNAME-$stamp.json"
$data = [ordered]@{
    Computador = Get-CimInstance Win32_ComputerSystem | Select-Object Manufacturer,Model,TotalPhysicalMemory,Domain
    SistemaOperacional = Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,BuildNumber,LastBootUpTime
    BIOS = Get-CimInstance Win32_BIOS | Select-Object Manufacturer,SMBIOSBIOSVersion,ReleaseDate
    Processador = Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores,NumberOfLogicalProcessors
    Memoria = Get-CimInstance Win32_PhysicalMemory | Select-Object Manufacturer,PartNumber,Capacity,Speed
    Discos = Get-CimInstance Win32_DiskDrive | Select-Object Model,Size,InterfaceType,Status
    Volumes = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | Select-Object DeviceID,Size,FreeSpace,FileSystem
    Rede = Get-NetIPConfiguration | Select-Object InterfaceAlias,IPv4Address,IPv4DefaultGateway,DNSServer
}
$data | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 $out
Write-Host "Relatorio salvo em $out"
