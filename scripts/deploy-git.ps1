param(
  [string]$ProjectPath = ".",
  [string]$CommitMessage = "feat: initial site deploy",
  [switch]$Push
)

$resolved = Resolve-Path $ProjectPath -ErrorAction Stop
$projectRoot = $resolved.Path

if (-not (Test-Path (Join-Path $projectRoot ".git"))) {
  throw "Git repository not found: $projectRoot"
}

git -C $projectRoot status --short

if ($Push) {
  git -C $projectRoot add .
  $statusLines = git -C $projectRoot status --short
  if ($statusLines) {
    git -C $projectRoot commit -m $CommitMessage
  }
  git -C $projectRoot push
}
