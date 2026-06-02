# First Deploy Semi-Auto Skill Design

## 目標

建立一個「首次上線半自動部署 skill」。

這個 skill 的用途是：

1. 使用者在本地完成一個靜態 HTML 網站
2. skill 先自動完成可程式化的整理、檢查、GitHub 建 repo、git 初始化、commit、push
3. 遇到 Cloudflare Pages 首次建立與自訂網域設定時，切換成逐步導引
4. 最後再自動驗證 `pages.dev` 與正式網址是否成功

這個 skill 的設計重點不是「一鍵全自動」，而是：

- 能自動的先自動
- 不能自動的縮成最少手動步驟
- 以首次上線成功為唯一目標

## 適用範圍

### v1 支援

- 純靜態 HTML 網站
- 網站入口檔為 `index.html`
- 本地 Windows 環境
- GitHub 作為原始碼託管
- Cloudflare Pages 作為部署平台
- `89chency.com` 底下的子網域綁定

### v1 不支援

- React / Vue / Vite / Next.js 等需要 build 的框架
- VPS / FTP / Docker / 傳統主機
- 直接部署到根網域 `89chency.com`
- 完全無人值守的首次 Cloudflare 設定

## 核心定位

這個 skill 應被定義成：

**首次上線半自動部署 skill**

而不是：

- 後續更新專用 deploy skill
- 完全全自動部署器
- 多平台萬用部署工具

## 使用者觸發語句

以下語句應觸發 skill：

- 幫我把這個專案第一次推上網站
- 幫我做首次上線部署
- 把這個 HTML 第一次部署到 Cloudflare Pages
- 幫我上線，網域用 89chency.com 子網域
- 推到網路上，這次是第一次上線

## 使用者最少提供的輸入

### 必填

- `project_path`
- `repo_name`
- `use_89chency_subdomain`
- `subdomain_name`

### 由 skill 推得或補齊

- `index.html` 是否存在
- 是否已有 GitHub repo
- 是否已有本地 git repo
- 是否可正常本地預覽
- 正式網址
- `pages.dev` 網址

## 輸入範例

```text
專案路徑：G:\其他電腦\我的電腦\AI工作區\route-maps-site
repo 名稱：route-maps-site
使用 89chency.com 子網域：是
子網域名稱：route-maps-site
```

## 成功案例依據

本 spec 依據已成功完成的真實流程整理，案例為：

- 本地專案：`G:\其他電腦\我的電腦\AI工作區\route-maps-site`
- GitHub repo：`89chency/route-maps-site`
- Pages 網址：`https://route-maps-site.pages.dev`
- 正式網址：`https://route-maps-site.89chency.com`

這代表本 skill 的 v1 流程不是假設，而是已驗證可行。

## 自動化程度

| 階段 | 自動化程度 | 說明 |
|---|---|---|
| 專案檢查 | 高 | 可自動檢查入口檔、缺檔、資料檔、路徑 |
| 本地預覽 | 高 | 可協助開 localhost 並檢查頁面 |
| 專案整理 | 高 | 可提示或執行 `route-maps.html -> index.html` 類整理 |
| GitHub 建 repo | 高 | 可透過 `gh` 自動建立 |
| git 初始化 / push | 高 | 可自動完成 |
| Pages 首次建立 | 中 | 通常需要使用者登入並點擊 |
| 自訂網域綁定 | 中 | 通常需要使用者在 UI 中確認 |
| 上線驗證 | 高 | 可自動驗證網址 |

## 標準流程

### 階段 1：專案辨識

skill 先做：

1. 確認專案目錄存在
2. 檢查是否存在 `index.html`
3. 若沒有 `index.html`，尋找最可能首頁檔，例如 `route-maps.html`
4. 檢查是否有 JSON / 圖片 / 其他依賴資產
5. 檢查是否能以本機 `http.server` 正常預覽

若首頁不是 `index.html`，skill 應優先提示或協助整理成 `index.html`。

### 階段 2：本地驗證

skill 先做：

1. 啟動或修正本地 server
2. 驗證首頁不是目錄清單
3. 驗證頁面不是 404
4. 檢查主要資料檔是否可讀取
5. 對明顯不影響部署的小錯誤，例如 `favicon.ico` 404，標記為可忽略

### 階段 3：GitHub 準備

skill 可自動做：

1. 建議 repo 名稱
2. 使用 `gh repo create` 建立 GitHub repo
3. 本地 `git init`
4. 切到 `main`
5. 設定 `origin`
6. `git add .`
7. `git commit`
8. `git push -u origin main`

### 階段 4：Cloudflare Pages 首次部署

這一段預設切換成半自動導引。

skill 應逐步引導使用者完成：

1. 進入 `Workers & Pages`
2. 建立 `Pages` 專案，不是 `Worker`
3. 選擇 `Connect to Git`
4. 選擇 GitHub repo
5. 設定 build 欄位

### 階段 5：Build 設定建議

針對純靜態 HTML，skill 應給出固定建議：

| 欄位 | 建議值 |
|---|---|
| Production branch | `main` |
| Framework preset | `None` / `無` |
| Build command | `exit 0` |
| Build output directory | `/` |
| Root directory | 留空 |

### 階段 6：Pages 驗證

首次部署完成後，skill 應協助確認：

1. `*.pages.dev` 網址是否建立
2. 首頁是否正常顯示
3. 是否出現 404
4. 頁面主要資料是否正常載入

### 階段 7：自訂網域綁定

若使用者要綁 `89chency.com` 子網域，skill 應引導：

1. 進入 `Custom domains`
2. 輸入子網域，例如 `route-maps-site.89chency.com`
3. 確認 Cloudflare 自動建立 DNS
4. 等待狀態變為啟用 / 使用中
5. 驗證正式網址

### 階段 8：完成回報

skill 最後應輸出：

- GitHub repo URL
- `pages.dev` URL
- 正式網址
- 是否部署成功
- 是否仍有待辦

## 模式切換規則

### 自動模式

以下可自動執行：

- 本地檔案檢查
- 本地預覽檢查
- GitHub repo 建立
- git 初始化、commit、push
- 網址驗證

### 半自動模式

以下切換成逐步導引：

- Cloudflare 登入
- Pages 首次建立
- 選 repo
- 填 build 設定
- 點 `Save and Deploy`
- 綁定子網域

## Guardrails

- 不要宣稱首次上線可全自動完成
- 不要在缺少 `index.html` 時直接進 Pages
- 不要在未驗證本地頁面時就建 repo
- 不要將 Cloudflare UI 點擊步驟假裝成已自動完成
- 不要直接建根網域 `89chency.com`
- 子網域是 v1 預設安全方案

## 建議專案設定檔

每個專案可在成功上線後寫入一份 `deploy.config.json`：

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
  "firstDeployCompleted": true
}
```

## skill 輸出格式

每次執行時，skill 應以精簡格式回報：

- 目前階段
- 已確認事項
- 這一步只要做什麼
- 做完後要回什麼

也就是：

1. 一次只給使用者一個動作
2. 使用者完成後再進下一步

## 為什麼要一次一個動作

這個案例已證明：

- 使用者不適合一次接收 8 到 10 步
- 一次一個動作，成功率更高
- skill 應優先降低操作負擔，而不是追求單次說明完整

因此此 skill 的互動節奏應固定為：

1. 只給一個步驟
2. 等使用者回報
3. 再給下一步

## 失敗處理

| 情境 | skill 行為 |
|---|---|
| 沒有 `index.html` | 提示整理首頁檔名 |
| localhost 開到錯目錄 | 協助關閉舊 server，改開正確路徑 |
| GitHub repo 不存在 | 自動建立或引導建立 |
| `git push` 失敗 | 回報錯誤並停在可重試狀態 |
| Pages 設定錯誤 | 回到 build 設定頁重新確認 |
| `pages.dev` 404 | 先檢查 `index.html` 與輸出目錄 |
| 自訂網域無法啟用 | 檢查 DNS / zone / UI 狀態 |

## 成功標準

本 skill 的完成標準：

1. 使用者提供最少資訊即可開始
2. skill 自動完成 GitHub 與本地檢查
3. 使用者只需處理最少量 Cloudflare UI 操作
4. `pages.dev` 網址正常
5. `89chency.com` 子網域正常

## 下一步

此 spec 完成後，後續實作應拆成：

- `SKILL.md`
- 本地檢查腳本
- GitHub / git 腳本
- 驗證腳本
- Cloudflare Pages 首次部署導引模板
