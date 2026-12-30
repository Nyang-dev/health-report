$os = Get-CimInstance Win32_OperatingSystem

"Computer name: $env:COMPUTERNAME"
"Windows version: $($os.Caption)"

$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$freeGB = [math]::Round($disk.FreeSpace / 1GB, 1)
$memoryGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)

"Free space on C: $freeGB GB"
"Usable memory: $memoryGB GB"

if ($freeGB -lt 50) {
	"Warning: Low disk space!"
}