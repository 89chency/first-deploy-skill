param(
  [string]$ProjectPath = "."
)

$resolved = Resolve-Path $ProjectPath -ErrorAction Stop
$projectRoot = $resolved.Path

$candidateIndex = Join-Path $projectRoot "index.html"
$candidateHtml = Get-ChildItem -Path $projectRoot -Filter *.html -File -ErrorAction SilentlyContinue |
  Sort-Object Name

$entryFile = $null
if (Test-Path $candidateIndex) {
  $entryFile = "index.html"
} elseif ($candidateHtml) {
  $entryFile = $candidateHtml[0].Name
}

$jsonFiles = Get-ChildItem -Path $projectRoot -Filter *.json -File -ErrorAction SilentlyContinue |
  Select-Object -ExpandProperty Name

[pscustomobject]@{
  projectPath = $projectRoot
  hasGit = Test-Path (Join-Path $projectRoot ".git")
  entryFile = $entryFile
  hasIndexHtml = Test-Path $candidateIndex
  detectedType = if ($entryFile) { "static-html" } else { "unknown" }
  jsonFiles = @($jsonFiles)
} | ConvertTo-Json -Depth 4
