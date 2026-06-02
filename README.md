# first-deploy-skill

首次上線半自動部署 skill。

## 目的

協助使用者把本地完成的靜態 HTML 網站第一次部署到：

- GitHub
- Cloudflare Pages
- `89chency.com` 子網域

這個 skill 的原則是：

- 能自動的先自動
- 不能自動的縮成最少步驟
- 一次只給使用者一個動作

## 目前範圍

v1 支援：

- 純靜態 HTML
- `index.html`
- Windows 本機
- GitHub
- Cloudflare Pages
- `89chency.com` 子網域

## 結構

- `SKILL.md`：skill 主體
- `scripts/`：專案檢查、部署前檢查、git、驗證腳本
- `references/`：Cloudflare Pages 與設定檔說明
- `evals/`：後續 skill 測試用
- `docs/specs/`：設計規格

## 目前狀態

此 repo 來自已驗證成功的實戰流程：

- GitHub repo：`89chency/route-maps-site`
- Pages：`route-maps-site.pages.dev`
- 正式網址：`route-maps-site.89chency.com`
