# deploy.config.json

這個檔案用來記錄專案的首次上線結果，讓後續更新部署可以少問幾個問題。

## 建議欄位

### 必填

- `deployType`
- `entryFile`
- `repo`
- `hostingProvider`
- `siteName`
- `productionBranch`
- `firstDeployCompleted`

### 選填

- `pagesUrl`
- `productionDomain`
- `subdomainZone`
- `subdomainName`

## 範例

```json
{
  "deployType": "static-html",
  "entryFile": "index.html",
  "repo": "89chency/route-maps-site",
  "hostingProvider": "cloudflare-pages",
  "siteName": "route-maps-site",
  "productionBranch": "main",
  "pagesUrl": "https://route-maps-site.pages.dev",
  "productionDomain": "https://route-maps-site.89chency.com",
  "subdomainZone": "89chency.com",
  "subdomainName": "route-maps-site",
  "firstDeployCompleted": true
}
```

## 使用時機

- 第一次上線成功後寫入
- 後續部署前讀取
- 若欄位缺漏，skill 再向使用者確認
