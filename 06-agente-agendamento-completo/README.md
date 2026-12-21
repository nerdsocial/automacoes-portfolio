# 06 - Agente de Agendamento Inteligente Completo (n8n + Gemini + Data Table)

API REST completa construída no n8n que recebe mensagens via **Webhook (`POST /agendamento`)**, extrai intenção e dados com **Google Gemini**, consulta disponibilidade em tempo real na **Data Table (`agendamentos_aula11`)** com `Get row(s)` + `If`, persiste agendamentos/cancelamentos com `Upsert` e gera respostas humanizadas com instâncias dedicadas do Gemini para cada cenário (confirmação, horário ocupado, cancelamento e dúvida).
