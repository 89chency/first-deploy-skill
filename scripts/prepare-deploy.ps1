param(
  [string]$ProjectPath = "."
)

$resolved = Resolve-Path $ProjectPath -ErrorAction Stop
$projectRoot = $resolved.Path
$configPath = Join-Path $projectRoot "deploy.config.json"

$config = $null
if (Test-Path $configPath) {
  $config = Get-Content -Raw $configPath | ConvertFrom-Json
}

$remoteUrl = ""
try {
  $remoteUrl = (git -C $projectRoot remote get-url origin 2>$null).Trim()
} catch {
  $remoteUrl = ""
}

$entryPath = Join-Path $projectRoot "index.html"
$jsonFiles = Get-ChildItem -Path $projectRoot -Filter *.json -File -ErrorAction SilentlyContinue |
  Select-Object -ExpandProperty Name

[pscustomobject]@{
  projectPath = $projectRoot
  configPath = if (Test-Path $configPath) { $configPath } else { "" }
  hasConfig = Test-Path $configPath
  hasOrigin = -not [string]::IsNullOrWhiteSpace($remoteUrl)
  remoteUrl = $remoteUrl
  hasIndexHtml = Test-Path $entryPath
  jsonFiles = @($jsonFiles)
  firstDeployCompleted = if ($config) { [bool]$config.firstDeployCompleted } else { $false }
  repo = if ($config) { $config.repo } else { "" }
  hostingProvider = if ($config) { $config.hostingProvider } else { "" }
} | ConvertTo-Json -Depth 5
