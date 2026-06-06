param(
    [string]$DatabaseUrl = 'postgresql://analytics:analytics@localhost:5433/analytics'
)

$ErrorActionPreference = 'Stop'

Write-Host 'This script is a helper for capturing EXPLAIN ANALYZE and pgbench output after the database is up.'
Write-Host 'It expects the dockerized PostgreSQL service to be reachable on localhost:5432.'
Write-Host "Database URL: $DatabaseUrl"
