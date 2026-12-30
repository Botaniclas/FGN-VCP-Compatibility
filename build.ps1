param(
    [Parameter(Mandatory=$true)][string]$ValheimDirectory,
    [Parameter(Mandatory=$true)][string]$BepInExDirectory
)
$ErrorActionPreference = 'Stop'

$compiler = Join-Path $env:WINDIR 'Microsoft.NET/Framework/v4.0.30319/csc.exe'
$managed = Join-Path $ValheimDirectory 'valheim_Data/Managed'
$core = Join-Path $BepInExDirectory 'core'
$output = Join-Path $PSScriptRoot 'bin'
$dll = Join-Path $output 'BotanicFgnVcpPatcher.dll'
New-Item -ItemType Directory -Force -Path $output | Out-Null

$references = @('mscorlib.dll', 'System.dll', 'System.Core.dll', 'netstandard.dll',
    'UnityEngine.dll', 'UnityEngine.CoreModule.dll', 'assembly_valheim.dll') |
    ForEach-Object { Join-Path $managed $_ }
$references += @('BepInEx.dll', '0Harmony.dll', 'Mono.Cecil.dll', 'Mono.Cecil.Rocks.dll') |
    ForEach-Object { Join-Path $core $_ }
foreach ($path in @($compiler) + $references) {
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing build input: $path" }
}
$arguments = @('/nologo', '/noconfig', '/nostdlib+', '/target:library', '/optimize+',
    '/warnaserror+', '/langversion:5', "/out:$dll")
$arguments += $references | ForEach-Object { "/reference:$_" }
$arguments += Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src') -Filter '*.cs' -File |
    Select-Object -ExpandProperty FullName
& $compiler @arguments
if ($LASTEXITCODE -ne 0) { throw 'Compatibility patcher build failed.' }
Get-FileHash -LiteralPath $dll -Algorithm SHA256
