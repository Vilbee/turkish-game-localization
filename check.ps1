$ErrorActionPreference = "Stop"
$rows = Get-Content "$PSScriptRoot/strings.json" -Raw | ConvertFrom-Json
function Tokens($value) {
    ([regex]::Matches($value, '\{\w+\}|%[sd]') | ForEach-Object Value | Sort-Object -CaseSensitive) -join "|"
}
$seen = @{}
$errorsFound = 0
foreach ($row in $rows) {
    if (!$row.id -or $seen[$row.id] -or !$row.en -or [string]::IsNullOrWhiteSpace($row.tr) -or (Tokens $row.en) -cne (Tokens $row.tr)) {
        Write-Warning "Check translation, ID or placeholders in $($row.id)"
        $errorsFound++
    }
    if ($row.id) { $seen[$row.id] = $true }
}
Write-Output "$($rows.Count) entries, $errorsFound errors"
if ($errorsFound) { exit 1 }
