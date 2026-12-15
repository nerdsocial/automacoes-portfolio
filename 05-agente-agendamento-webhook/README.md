# 05 - API de Agendamento com IA via Webhook (n8n + Gemini + Data Table)

API REST completa construída no n8n que recebe mensagens via **Webhook (`POST /agendamento`)**, interpreta a intenção do cliente com **Google Gemini** (com *Retry On Fail* configurado), roteia entre agendamento, cancelamento ou dúvida via **Switch**, persiste na **Data Table** com **Upsert** e devolve uma resposta estruturada em JSON via **Respond to Webhook**.
