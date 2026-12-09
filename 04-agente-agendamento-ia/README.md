# 04 - Agente de Agendamento com IA e Persistência (n8n + Gemini + Data Table)

Fluxo completo no n8n que recebe mensagens em linguagem natural, extrai dados estruturados via **Gemini** com `JSON.parse()` no nó **Code**, roteia por intenção (`agendar`, `cancelar`, `duvida`) via **Switch** e persiste na **Data Table** (`agendamentos_aula11`) usando **Upsert** (atualizando apenas o `status` no cancelamento sem perder o histórico).
