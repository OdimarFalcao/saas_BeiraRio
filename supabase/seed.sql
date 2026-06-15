-- =============================================================
-- Beira do Rio — Seed do cardápio oficial
-- Fonte: PROJETOS/TCC-BarBeiraRio/02 - Cardápio.md (vault)
-- Pendente confirmar com Gabriel: Água com gás R$5 e Strogonoff R$25
-- =============================================================

insert into public.products (nome, preco, categoria, vai_para_cozinha) values
-- Porções e petiscos (passam pela cozinha)
('Pastel',                    5.00, 'porcoes', true),
('Coxinha',                   5.00, 'porcoes', true),
('Batata Frita',             20.00, 'porcoes', true),
('Calabresa',                20.00, 'porcoes', true),
('Macaxeira Frita',          20.00, 'porcoes', true),
('Peixe Frito com Farofa',   40.00, 'porcoes', true),
('Filé com Fritas (porção)', 60.00, 'porcoes', true),

-- Refeições (passam pela cozinha)
('Galinha Caipira',         150.00, 'refeicoes', true),
('Strogonoff',               25.00, 'refeicoes', true),
('Capão Caipira',           200.00, 'refeicoes', true),
('Peixe Frito',              70.00, 'refeicoes', true),
('Peixe Cozido',             85.00, 'refeicoes', true),
('Filé com Fritas',          80.00, 'refeicoes', true),

-- Bebidas não alcoólicas (NÃO aparecem na tela da cozinha)
('Coca-Cola 1,5L',           10.00, 'bebidas_nao_alcoolicas', false),
('Coca-Cola 2L',             13.00, 'bebidas_nao_alcoolicas', false),
('Coca-Cola Zero 2L',        13.00, 'bebidas_nao_alcoolicas', false),
('Guaraná 1L',                8.00, 'bebidas_nao_alcoolicas', false),
('Pepsi 1L',                  8.00, 'bebidas_nao_alcoolicas', false),
('Jarra de Água de Coco',    20.00, 'bebidas_nao_alcoolicas', false),
('Jarra de Suco',            20.00, 'bebidas_nao_alcoolicas', false),
('Coco Verde',                5.00, 'bebidas_nao_alcoolicas', false),
('Água Mineral sem gás',      3.00, 'bebidas_nao_alcoolicas', false),
('Água Mineral com gás',      5.00, 'bebidas_nao_alcoolicas', false),

-- Bebidas alcoólicas (caipirinha é exceção: alguém prepara)
('Caipirinha',               12.00, 'bebidas_alcoolicas', true),
('Skol Garrafa 350ml',        5.00, 'bebidas_alcoolicas', false),
('Brahma Garrafa 350ml',      5.00, 'bebidas_alcoolicas', false),
('Heineken Longneck',        10.00, 'bebidas_alcoolicas', false),
('Corona Longneck',          12.00, 'bebidas_alcoolicas', false),
('Dreher',                   30.00, 'bebidas_alcoolicas', false),
('Ypióca',                   30.00, 'bebidas_alcoolicas', false),
('Whisky Black White',       80.00, 'bebidas_alcoolicas', false),
('Campari',                  30.00, 'bebidas_alcoolicas', false);
