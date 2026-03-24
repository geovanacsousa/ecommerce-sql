-- ============================================
-- E-COMMERCE DATABASE - SEED (DADOS DE EXEMPLO)
-- ============================================

-- ----------------------
-- CATEGORIAS
-- ----------------------
INSERT INTO categorias (nome) VALUES
    ('Eletrônicos'),
    ('Vestuário'),
    ('Livros'),
    ('Casa e Jardim'),
    ('Esportes');

-- ----------------------
-- CLIENTES
-- ----------------------
INSERT INTO clientes (nome, email, telefone, cidade, estado) VALUES
    ('Ana Paula Silva',    'ana.silva@email.com',    '11 91234-5678', 'São Paulo',       'SP'),
    ('Carlos Mendes',      'carlos.mendes@email.com','21 98765-4321', 'Rio de Janeiro',  'RJ'),
    ('Fernanda Costa',     'fer.costa@email.com',    '31 99001-1234', 'Belo Horizonte',  'MG'),
    ('Ricardo Oliveira',   'r.oliveira@email.com',   '41 97654-3210', 'Curitiba',        'PR'),
    ('Juliana Rocha',      'ju.rocha@email.com',     '51 96543-2109', 'Porto Alegre',    'RS'),
    ('Marcos Alves',       'marcos.alves@email.com', '85 95432-1098', 'Fortaleza',       'CE'),
    ('Patrícia Nunes',     'pat.nunes@email.com',    '71 94321-0987', 'Salvador',        'BA'),
    ('Thiago Ferreira',    'thiago.f@email.com',     '62 93210-9876', 'Goiânia',         'GO'),
    ('Camila Santos',      'camila.s@email.com',     '48 92109-8765', 'Florianópolis',   'SC'),
    ('Bruno Lima',         'bruno.lima@email.com',   '92 91098-7654', 'Manaus',          'AM');

-- ----------------------
-- PRODUTOS
-- ----------------------
INSERT INTO produtos (nome, descricao, preco, estoque, categoria_id) VALUES
    ('Smartphone Galaxy A55',  'Tela 6.6", 128GB, câmera tripla', 1899.90, 50,  1),
    ('Notebook Dell Inspiron', 'Core i5, 16GB RAM, SSD 512GB',    3499.00, 20,  1),
    ('Fone Bluetooth JBL',     'Sem fio, até 30h de bateria',       299.90, 80,  1),
    ('Camiseta Dry-Fit',       'Tecido respirável, várias cores',    89.90, 200, 2),
    ('Tênis Running Pro',      'Solado antiderrapante, leve',       349.90, 60,  2),
    ('Jaqueta Impermeável',    'Resistente à chuva, capuz removível',249.90, 40,  2),
    ('Clean Code',             'Robert C. Martin - Prentice Hall',   79.90, 100, 3),
    ('O Programador Pragmático','Hunt & Thomas - edição revisada',   89.90, 75,  3),
    ('Panela de Pressão 6L',   'Aço inox, válvula de segurança',    159.90, 35,  4),
    ('Kit Ferramentas 40 peças','Chaves, martelo e alicates',       119.90, 45,  4),
    ('Bicicleta Speed 21v',    'Quadro alumínio, freio a disco',   1299.00, 15,  5),
    ('Tapete de Yoga 6mm',     'Antiderrapante, PVC ecológico',      79.90, 90,  5);

-- ----------------------
-- PEDIDOS
-- ----------------------
INSERT INTO pedidos (cliente_id, status, total, criado_em) VALUES
    (1,  'entregue',  1899.90, '2024-11-05 10:22:00'),
    (1,  'entregue',   169.80, '2024-12-10 14:35:00'),
    (2,  'entregue',  3499.00, '2024-11-20 09:10:00'),
    (2,  'pago',       299.90, '2025-01-08 16:45:00'),
    (3,  'entregue',   439.80, '2024-12-01 11:00:00'),
    (4,  'enviado',   1299.00, '2025-01-15 13:20:00'),
    (5,  'entregue',   249.80, '2024-11-28 08:50:00'),
    (5,  'pago',       349.90, '2025-01-22 17:10:00'),
    (6,  'cancelado',  159.90, '2024-12-18 10:05:00'),
    (7,  'entregue',   599.80, '2024-12-05 12:30:00'),
    (8,  'pendente',   119.90, '2025-01-29 09:55:00'),
    (9,  'entregue',  1979.80, '2024-11-15 15:40:00'),
    (10, 'pago',        79.90, '2025-01-18 11:25:00'),
    (3,  'enviado',   3499.00, '2025-01-25 14:00:00');

-- ----------------------
-- ITENS DOS PEDIDOS
-- ----------------------
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unit) VALUES
    (1,  1,  1, 1899.90),
    (2,  4,  1,   89.90),
    (2,  12, 1,   79.90),
    (3,  2,  1, 3499.00),
    (4,  3,  1,  299.90),
    (5,  5,  1,  349.90),
    (5,  4,  1,   89.90),
    (6,  11, 1, 1299.00),
    (7,  6,  1,  249.90),
    (8,  5,  1,  349.90),
    (9,  9,  1,  159.90),
    (10, 1,  1, 1899.90),
    (10, 3,  1,  299.90),-- fone junto com smartphone
    (11, 10, 1,  119.90),
    (12, 1,  1, 1899.90),
    (12, 3,  1,   79.90),
    (13, 7,  1,   79.90),
    (14, 2,  1, 3499.00);
