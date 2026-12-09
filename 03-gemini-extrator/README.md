# 03 - Extrator de Dados com Google Gemini (JSON Estruturado)

Fluxo no n8n que recebe mensagens de texto livre de clientes, utiliza o modelo **Gemini 2.5 Flash** com `Temperature 0.1` e saída em JSON estruturado, e valida os campos extraídos (`cliente_nome`, `telefone`, `servico`, `data_relativa`, `horario`, `intencao`) via nó **Code** (JavaScript).
