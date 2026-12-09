-- ==========================================
-- AULA 11: SQL BÁSICO (SQLite)
-- ==========================================

DROP TABLE IF EXISTS agendamentos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nome TEXT NOT NULL,
  telefone TEXT NOT NULL
);

CREATE TABLE agendamentos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cliente_id INTEGER NOT NULL,
  servico TEXT NOT NULL,
  data_hora TEXT NOT NULL, -- Padrão ISO: YYYY-MM-DD HH:MM
  status TEXT NOT NULL,    -- confirmado, pendente, cancelado
  valor REAL NOT NULL,
  FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- Dados fictícios de clientes
INSERT INTO clientes (nome, telefone) VALUES
  ('Lucas Almeida', '11999990001'),
  ('Mariana Costa', '11999990002'),
  ('Rafael Souza', '11999990003'),
  ('Beatriz Lima', '11999990004'),
  ('Thiago Nunes', '11999990005');

-- Dados fictícios de agendamentos
INSERT INTO agendamentos (cliente_id, servico, data_hora, status, valor) VALUES
  (1, 'Corte de Cabelo', '2026-12-10 09:00', 'confirmado', 45.00),
  (2, 'Barba e Bigode', '2026-12-10 10:00', 'confirmado', 35.00),
  (1, 'Corte + Barba', '2026-12-11 14:00', 'pendente', 75.00),
  (3, 'Corte de Cabelo', '2026-12-11 15:30', 'cancelado', 45.00),
  (4, 'Sobrancelha', '2026-12-12 11:00', 'confirmado', 25.00),
  (2, 'Corte + Barba', '2026-12-12 16:00', 'confirmado', 75.00),
  (5, 'Corte de Cabelo', '2026-12-13 09:30', 'pendente', 45.00);

-- 1. Listar todos os clientes cadastrados
SELECT * FROM clientes;

-- 2. Listar apenas nome e telefone dos clientes em ordem alfabética
SELECT nome, telefone FROM clientes ORDER BY nome ASC;

-- 3. Filtrar agendamentos com status 'confirmado'
SELECT * FROM agendamentos WHERE status = 'confirmado';

-- 4. Ordenar agendamentos do mais recente para o mais antigo
SELECT * FROM agendamentos ORDER BY data_hora DESC;

-- 5. Pegar os 3 próximos agendamentos confirmados
SELECT * FROM agendamentos WHERE status = 'confirmado' ORDER BY data_hora ASC LIMIT 3;

-- 6. Buscar agendamentos com valor acima de R$ 40,00
SELECT servico, data_hora, valor FROM agendamentos WHERE valor > 40.00;

-- 7. Contar quantos agendamentos existem no total
SELECT COUNT(*) AS total_agendamentos FROM agendamentos;

-- 8. Contar agendamentos agrupados por status
SELECT status, COUNT(*) AS quantidade FROM agendamentos GROUP BY status;

-- 9. Somar o faturamento por serviço (apenas confirmados)
SELECT servico, COUNT(*) AS qtd, SUM(valor) AS faturamento
FROM agendamentos
WHERE status = 'confirmado'
GROUP BY servico;

-- 10. Calcular o ticket médio dos agendamentos confirmados
SELECT ROUND(AVG(valor), 2) AS ticket_medio FROM agendamentos WHERE status = 'confirmado';

-- 11. INNER JOIN: listar agendamentos trazendo o nome e telefone do cliente
SELECT a.id, c.nome, c.telefone, a.servico, a.data_hora, a.status
FROM agendamentos a
INNER JOIN clientes c ON a.cliente_id = c.id;

-- 12. LEFT JOIN: listar TODOS os clientes, mesmo quem não tem agendamento
SELECT c.nome, a.servico, a.status
FROM clientes c
LEFT JOIN agendamentos a ON c.id = a.cliente_id;

-- 13. Atualizar o status do agendamento id 3 de 'pendente' para 'confirmado' (COM WHERE!)
UPDATE agendamentos SET status = 'confirmado' WHERE id = 3;

-- 14. Inserir um novo agendamento de teste
INSERT INTO agendamentos (cliente_id, servico, data_hora, status, valor)
VALUES (5, 'Barba e Bigode', '2026-12-14 10:00', 'pendente', 35.00);

-- 15. Apagar o agendamento cancelado de id 4 (COM WHERE!)
DELETE FROM agendamentos WHERE id = 4;
