# First Deploy: Cloudflare Pages

當這是第一次上線時，按這個順序帶使用者完成。

## Step 1

確認本地頁面已正常開啟，不是目錄清單，不是 404。

## Step 2

若首頁不是 `index.html`，先整理成 `index.html`。

## Step 3

建立 GitHub repo，repo 名稱預設與專案資料夾一致。

## Step 4

完成本地：

- `git init`
- `git branch -M main`
- `git remote add origin`
- `git add .`
- `git commit`
- `git push -u origin main`

## Step 5

引導使用者進入 Cloudflare：

- `Workers & Pages`
- `Create application`
- 選 `Pages`
- 選 `Connect to Git`
- 選正確的 GitHub repo

## Step 6

要求使用者填這些 build 設定：

- Production branch：`main`
- Framework preset：`None`
- Build command：`exit 0`
- Build output directory：`/`
- Root directory：留空

## Step 7

要求使用者點：

- `Save and Deploy`

## Step 8

部署成功後，先驗證：

- `https://<site-name>.pages.dev`

## Step 9

若要綁 `89chency.com` 子網域：

- 進 `Custom domains`
- 輸入 `<subdomain>.89chency.com`
- 等狀態變成啟用

## Step 10

驗證正式網址正常，再回報完成。
