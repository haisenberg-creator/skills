param(
    [string]$TargetDir
)

$ErrorActionPreference = "Stop"

$scriptRoot = $PSScriptRoot
if (-not $scriptRoot) { $scriptRoot = "C:\Projects\mp-skills" }

$sourceDir = Join-Path $scriptRoot "skills"
$localAgentsDir = if ($TargetDir) {
    if (Test-Path (Join-Path $TargetDir ".agents")) {
        Join-Path $TargetDir ".agents\skills"
    } else {
        $TargetDir
    }
} else {
    Join-Path $scriptRoot ".agents\skills"
}

Write-Host "Syncing skills to $localAgentsDir..."

If (Test-Path $localAgentsDir) {
    Get-ChildItem -Path $localAgentsDir -Force | Remove-Item -Recurse -Force
} Else {
    New-Item -ItemType Directory -Path $localAgentsDir -Force | Out-Null
}

# Find all active skill directories (directories containing SKILL.md),
# excluding deprecated, misc, and node_modules (matching scripts/link-skills.sh).
$excludedSegments = @("deprecated", "misc", "node_modules")
$skillFiles = Get-ChildItem -Path $sourceDir -Recurse -Filter "SKILL.md" -File | Where-Object {
    $relativePath = $_.FullName.Substring($sourceDir.Length).TrimStart('\', '/')
    $segments = $relativePath -split '[\\/]'
    -not ($segments | Where-Object { $excludedSegments -contains $_ })
}

$count = 0
foreach ($skillFile in $skillFiles) {
    $skillDir = $skillFile.Directory
    $skillName = $skillDir.Name

    $localDest = Join-Path -Path $localAgentsDir -ChildPath $skillName
    Copy-Item -Path $skillDir.FullName -Destination $localDest -Recurse -Force

    $count++
}

Write-Host "Successfully synced $count skills to $localAgentsDir."
Write-Host "Important: Restart or refresh your session for the agent to load project skills."

