param(
    [Parameter(Mandatory = $true)]
    [string]$QueryFile,

    [Parameter(Mandatory = $true)]
    [string]$OutputFile,

    [string]$DatabaseName = 'analytics',
    [string]$DatabaseUser = 'analytics',
    [string]$DatabasePassword = 'analytics',
    [string]$HostName = 'localhost',
    [int]$Port = 5433
)

$ErrorActionPreference = 'Stop'
$env:PGPASSWORD = $DatabasePassword

$query = Get-Content -Path $QueryFile -Raw
$command = "EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) $query"
$raw = psql -h $HostName -p $Port -U $DatabaseUser -d $DatabaseName -X -q -t -A -P pager=off -c $command
Set-Content -Path $OutputFile -Value $raw