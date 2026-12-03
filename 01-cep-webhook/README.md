# Cadastro de CEP por webhook (n8n)

## Problema
Receber um nome e um CEP via requisição HTTP, validar os dados de entrada, consultar o endereço no ViaCEP, registrar os dados válidos em uma planilha do Google Sheets e retornar o código HTTP correspondente.

## Como funciona
1. Um nó **Webhook** recebe uma requisição `POST` com JSON (`nome` e `cep`) na rota `/webhook/cep-validado`.
2. O nó **Limpar entrada** remove espaços extras do nome e deixa apenas dígitos no CEP.
3. O nó **Entrada válida?** valida se o nome não está vazio e se o CEP tem exatamente 8 dígitos; se falhar, responde **400** sem consultar a API nem gravar na planilha.
4. O nó **Consultar ViaCEP** busca o endereço na API pública do ViaCEP.
5. O nó **CEP existe?** verifica se o endereço foi encontrado; se não existir, responde **404** sem gravar na planilha.
6. Em caso de sucesso, **Montar linha** formata os campos, **Gravar na planilha** adiciona a linha no Google Sheets e **Responder 200** retorna os dados gravados.

![Fluxo no n8n](prints/fluxo.png)
![Planilha](prints/planilha.png)

## Como usar
1. Importe o arquivo `cep-webhook-validado.json` no n8n.
2. Configure a credencial OAuth2 do Google Sheets no nó **Gravar na planilha** e selecione a planilha/aba de destino.
3. Garanta que a planilha possui os cabeçalhos esperados (`nome`, `cep`, `cidade`, `uf`, `data`).
4. Publique o workflow (**Publish**) e envie um `POST` para `http://localhost:5678/webhook/cep-validado` com o corpo `{"nome": "Kauan", "cep": "01001000"}`.

## Testes
| # | Entrada | Esperado | Obtido | Linha na planilha? |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `{"nome":"Kauan","cep":"01001000"}` | `200`, linha nova | `200 OK` (dados gravados) | Sim |
| 2 | `{"nome":"Kauan","cep":"01001-000"}` | `200`, linha nova | `200 OK` (dados gravados) | Sim |
| 3 | `{"nome":"Kauan","cep":"99999999"}` | `404`, sem linha | `404 Not Found` (`CEP não encontrado`) | Não |
| 4 | `{"nome":"Kauan","cep":"123"}` | `400`, sem linha | `400 Bad Request` (entrada inválida) | Não |
| 5 | `{"nome":"Kauan","cep":"95010A10"}` | `400`, sem linha | `400 Bad Request` (entrada inválida) | Não |
| 6 | `{"nome":"Kauan"}` | `400`, sem linha | `400 Bad Request` (entrada inválida) | Não |
| 7 | `{"nome":"","cep":"01001000"}` | `400`, sem linha | `400 Bad Request` (entrada inválida) | Não |
| 8 | `{"nome":"Kauan","cep":"950100100"}` | `400`, sem linha | `400 Bad Request` (entrada inválida) | Não |
| 9 | `{"nome":"Kauan","cep":1001000}` | `400`, sem linha | `400 Bad Request` (zero inicial perdido, 7 dígitos) | Não |
| 10 | `{"nome":"Kauan",` | JSON inválido / erro | `400 Bad Request` (erro de parse JSON no webhook) | Não |

## Limitações conhecidas
- Execução em instância local do n8n (`localhost`), acessível apenas na máquina onde o ambiente está rodando.
- Não há bloqueio de cadastros duplicados na planilha.

## Próximos passos
- Adicionar verificação de duplicidade antes de inserir novas linhas.
- Enviar alertas automáticos em caso de falha na execução ou indisponibilidade externa.
