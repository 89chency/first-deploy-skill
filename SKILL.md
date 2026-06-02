---
name: push-to-web
description: 將本地完成的靜態 HTML 網站第一次推到網路上。當使用者提到「第一次上線」、「推到網路上」、「部署到 Cloudflare Pages」、「幫我上線到 89chency.com 子網域」時，一定要用這個 skill。先自動完成本地檢查、GitHub 建 repo、git 初始化與 push；遇到 Cloudflare Pages 與自訂網域設定時，切換成一步一步的半自動導引。
---

# Push To Web

這個 skill 是「首次上線半自動部署 skill」。

目標不是宣稱一鍵全自動，而是：

1. 先自動做完能自動做的部分
2. 把 Cloudflare UI 操作縮成最少步驟
3. 一次只給使用者一個動作
4. 最後驗證網站真的有上線成功

## v1 適用範圍

只支援以下情境：

- 純靜態 HTML 網站
- 網站入口為 `index.html`
- 使用 GitHub 託管原始碼
- 使用 Cloudflare Pages 做首次部署
- 正式網址優先使用 `89chency.com` 子網域
- 執行環境是 Windows 本機

先不要把這個 skill 當成多框架萬用部署器。

## 必要輸入

優先從使用者與目前工作目錄取得這些資訊：

- 專案路徑
- repo 名稱
- 是否要使用 `89chency.com` 子網域
- 子網域名稱

如果專案內已有 `deploy.config.json`，優先讀它。

## Workflow

1. 確認真正的專案目錄
2. 執行 `scripts/detect-project.ps1`
3. 執行 `scripts/prepare-deploy.ps1`
4. 若未完成首次上線，依 `references/first-deploy-cloudflare-pages.md` 導引使用者
5. 需要 GitHub repo 時，執行 `scripts/deploy-git.ps1`
6. 有 `pages.dev` 或正式網址後，執行 `scripts/verify-deploy.ps1`
7. 用精簡格式回報結果

## 互動節奏

一定要一次只給使用者一個動作。

正確節奏：

1. 告訴使用者現在只要做哪一步
2. 等使用者回報結果
3. 再做下一步

不要一次丟 8 到 10 步。

## 自動模式

以下項目可自動做：

- 檢查 `index.html`
- 檢查資料檔與相對路徑
- 啟動或修正本地 `http.server`
- 建 GitHub repo
- 本地 `git init`
- 設定 `origin`
- `git add`
- `git commit`
- `git push`
- 驗證 `pages.dev` 與正式網址

## 半自動模式

以下項目改成逐步導引：

- 登入 Cloudflare
- 進入 `Workers & Pages`
- 選 `Pages` 而不是 `Worker`
- 選 `Connect to Git`
- 選取正確 repo
- 填入 build 設定
- 點 `Save and Deploy`
- 綁定 `89chency.com` 子網域

## Build 設定預設值

純靜態 HTML 網站的建議值：

- Production branch：`main`
- Framework preset：`None` / `無`
- Build command：`exit 0`
- Build output directory：`/`
- Root directory：留空

## Guardrails

- 不要假設 Cloudflare 已登入
- 不要在缺少 `index.html` 時直接部署
- 不要把需要使用者點擊的 UI 步驟假裝成已完成
- 不要直接優先使用根網域 `89chency.com`
- 子網域是 v1 的安全預設
- 若本地頁面尚未正常開啟，先不要進 GitHub 或 Cloudflare

## Output Format

每次回報時使用這個格式：

- 目前階段
- 已確認事項
- 這一步只要做什麼
- 做完後請使用者回什麼

## References

需要時讀：

- `references/deploy-config-schema.md`
- `references/first-deploy-cloudflare-pages.md`

只有在需要執行時才呼叫：

- `scripts/detect-project.ps1`
- `scripts/prepare-deploy.ps1`
- `scripts/deploy-git.ps1`
- `scripts/verify-deploy.ps1`

## Example Triggers

- 幫我把這個網站第一次推上去
- 這個 HTML 要第一次部署到 Cloudflare Pages
- 幫我上線到 89chency.com 子網域
- 推到網路上，這次是新的專案
