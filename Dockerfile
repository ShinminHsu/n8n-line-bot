FROM docker.n8n.io/n8nio/n8n

# 設定環境變數
ENV GENERIC_TIMEZONE=Asia/Taipei
ENV TZ=Asia/Taipei
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true
ENV N8N_RUNNERS_ENABLED=true

# 複製 workflow 檔案
COPY n8n_japan_receipt_ai_recognition_expense_sharing.json /tmp/workflow.json

# 暴露端口 (Render 會自動偵測 PORT 環境變數)
EXPOSE 5678

# 使用官方鏡像的默認啟動方式
# 不需要指定 CMD，使用繼承的 ENTRYPOINT