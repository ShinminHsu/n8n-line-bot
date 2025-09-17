# LINE Bot n8n Workflow

這是一個用於 LINE Bot 的 n8n workflow 專案，包含日本收據 AI 辨識和費用分攤功能。

## 檔案說明

- `Dockerfile`: Docker 容器配置
- `render.yaml`: Render 部署配置
- `n8n_japan_receipt_ai_recognition_expense_sharing.json`: n8n workflow 定義

## 部署到 Render

1. 將此專案推送到 GitHub
2. 在 Render 建立新的 Web Service
3. 連接你的 GitHub repository
4. 選擇 `line-bot` 資料夾作為根目錄
5. Render 會自動偵測 Dockerfile 並部署

## 環境變數設定

在 Render 的環境變數中設定：
- `GENERIC_TIMEZONE`: Asia/Taipei
- `TZ`: Asia/Taipei
- `N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS`: true
- `N8N_RUNNERS_ENABLED`: true

## LINE Bot Webhook 設定

部署完成後，將 Render 提供的 URL 設定為 LINE Bot 的 Webhook URL:
`https://your-app-name.onrender.com/webhook/line`