param(
  [Parameter(Mandatory = $true)]
  [string]$Url
)

try {
  $response = Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 20
  [pscustomobject]@{
    url = $Url
    statusCode = [int]$response.StatusCode
    ok = ($response.StatusCode -ge 200 -and $response.StatusCode -lt 400)
  } | ConvertTo-Json -Depth 3
} catch {
  [pscustomobject]@{
    url = $Url
    statusCode = 0
    ok = $false
    error = $_.Exception.Message
  } | ConvertTo-Json -Depth 3
  exit 1
}
