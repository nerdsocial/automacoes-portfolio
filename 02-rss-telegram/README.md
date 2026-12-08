# 02 - Monitor RSS para Telegram

Fluxo agendado no n8n que lê um feed RSS, ordena pelas notícias mais recentes, limita aos 3 últimos itens, evita duplicatas entre execuções, formata o texto em JavaScript e envia ao Telegram.

## Componentes
- **Schedule Trigger:** Execução periódica.
- **RSS Read + Sort + Limit + Remove Duplicates:** Coleta, filtragem e controle de repetição.
- **Code (JavaScript):** Limpeza e corte de título em até 100 caracteres.
- **Error Trigger:** Workflow auxiliar para alertar falhas via Telegram.
