INSERT INTO genero (genero_PK, genero) VALUES
(1, 'RPG'),
(2, 'Metroidvania'),
(3, 'Acao-Aventura'),
(4, 'FPS'),
(5, 'Plataforma'),
(6, 'Estrategia');

INSERT INTO franquia (nome) VALUES
('The Witcher'),
('The Legend of Zelda'),
('Hollow Knight'),
('Souls'),
('Halo'),
('Mass Effect');

INSERT INTO usuario (nome_de_usuario, senha, conta_steam, bio, email) VALUES
('zezinho54',  '$2b$12$Qe1mZfH0aX9w1Lk3', 'https://steamcommunity.com/id/zezinho54', 'Fa de RPG e de historias longas.',       'juninhoplays@hotmail.com'),
('ana_gamer',  '$2b$12$Lp8sTn2Rv7Yc0Hd4', 'https://steamcommunity.com/id/anagamer',  'Metroidvanias e jogos dificeis.',        'ana.gamer@gmail.com'),
('kaique_rpg', '$2b$12$Wm4xBc9Ek1Nq6Ut7', NULL,                                       'Platinando tudo que aparece.',           'kaique.rpg@outlook.com'),
('luna_plays', '$2b$12$Jd5vGh3Ps8Zr2Ma1', 'https://steamcommunity.com/id/lunaplays',  'Indies e trilhas sonoras.',              'luna.plays@gmail.com'),
('mod_carla',  '$2b$12$Xt7aKe6Lw0Bf9Sy3', NULL,                                       'Moderadora da comunidade GameCrit.',     'carla.mod@gamecrit.com'),
('pedro_noob', '$2b$12$Hn2cVu5Qo4Ij8Ge6', NULL,                                       'Comecando agora no mundo dos games.',    'pedro.noob@yahoo.com');

INSERT INTO jogo (id_jogo, titulo, desenvolvedora, data_de_lancamento, imagem_da_capa,
                  fk_genero_genero_PK, requisitosMin, requisitosRecom, fk_franquia_nome) VALUES
(1, 'The Witcher 3: Wild Hunt', 'CD Projekt Red', '2015-05-19', 'https://img.gamecrit.com/capas/1.jpg', 1,
    'CPU: Intel Core i5-2500K | RAM: 6 GB | GPU: GTX 660 | Disco: 35 GB',
    'CPU: Intel Core i7-3770 | RAM: 8 GB | GPU: GTX 770 | Disco: 35 GB', 'The Witcher'),
(2, 'Hollow Knight', 'Team Cherry', '2017-02-24', 'https://img.gamecrit.com/capas/2.jpg', 2,
    'CPU: Intel Core 2 Duo E5200 | RAM: 4 GB | GPU: GeForce 9800GTX+ | Disco: 9 GB',
    'CPU: Intel Core i5 | RAM: 8 GB | GPU: GTX 560 | Disco: 9 GB', 'Hollow Knight'),
(3, 'The Legend of Zelda: Breath of the Wild', 'Nintendo', '2017-03-03', 'https://img.gamecrit.com/capas/3.jpg', 3,
    'Exclusivo de console (Nintendo Switch)', 'Exclusivo de console (Nintendo Switch)', 'The Legend of Zelda'),
(4, 'Dark Souls III', 'FromSoftware', '2016-04-12', 'https://img.gamecrit.com/capas/4.jpg', 1,
    'CPU: Intel Core i3-2100 | RAM: 4 GB | GPU: GTX 750 Ti | Disco: 25 GB',
    'CPU: Intel Core i7-3770 | RAM: 8 GB | GPU: GTX 970 | Disco: 25 GB', 'Souls'),
(5, 'Halo Infinite', '343 Industries', '2021-12-08', 'https://img.gamecrit.com/capas/5.jpg', 4,
    'CPU: AMD Ryzen 5 1600 | RAM: 8 GB | GPU: GTX 1050 Ti | Disco: 50 GB',
    'CPU: AMD Ryzen 7 3700X | RAM: 16 GB | GPU: RTX 2070 | Disco: 50 GB', 'Halo'),
(6, 'Celeste', 'Maddy Makes Games', '2018-01-25', 'https://img.gamecrit.com/capas/6.jpg', 5,
    'CPU: Intel Core i3 M380 | RAM: 2 GB | GPU: Intel HD 4000 | Disco: 1.2 GB',
    'CPU: Intel Core i5 | RAM: 4 GB | GPU: GTX 650 | Disco: 1.2 GB', NULL),
(7, 'Hollow Knight: Silksong', 'Team Cherry', '2025-09-04', 'https://img.gamecrit.com/capas/7.jpg', 2,
    'CPU: Intel Core i3-3240 | RAM: 4 GB | GPU: GTX 560 Ti | Disco: 8 GB',
    'CPU: Intel Core i5-3470 | RAM: 8 GB | GPU: GTX 1050 | Disco: 8 GB', 'Hollow Knight'),
(8, 'Mass Effect Legendary Edition', 'BioWare', '2021-05-14', 'https://img.gamecrit.com/capas/8.jpg', 1,
    'CPU: Intel Core i5-3570 | RAM: 8 GB | GPU: GTX 760 | Disco: 120 GB',
    'CPU: Intel Core i7-7700 | RAM: 16 GB | GPU: GTX 1070 | Disco: 120 GB', 'Mass Effect');

INSERT INTO hardware (processador, placa_mae, qtd_memoria_ram, armazenamento_secundario, placa_de_video, fk_usuario_nome_de_usuario) VALUES
('AMD Ryzen 5 5600',   'ASUS TUF B550M',     '16 GB', 'SSD NVMe 1 TB', 'NVIDIA RTX 3060',  'zezinho54'),
('Intel Core i7-12700','MSI PRO Z690-A',     '32 GB', 'SSD NVMe 2 TB', 'NVIDIA RTX 4070',  'ana_gamer'),
('Intel Core i5-9400F','Gigabyte B365M',     '16 GB', 'HD 1 TB',       'NVIDIA GTX 1660',  'kaique_rpg'),
('AMD Ryzen 7 5800X',  'ASRock B550 Steel',  '32 GB', 'SSD SATA 1 TB', 'AMD RX 6700 XT',   'luna_plays'),
('Intel Core i3-10100','ASUS Prime H410M',   '8 GB',  'SSD SATA 480 GB','Intel UHD 630',   'pedro_noob'),
('Intel Core i5-8250U','Notebook (integrada)','8 GB', 'SSD SATA 256 GB','NVIDIA MX150',    'zezinho54');

INSERT INTO possui (fk_usuario_nome_de_usuario, fk_jogo_id_jogo, status, tempo_de_jogo) VALUES
('zezinho54',  1, 'ZERADO',      '140h'),
('zezinho54',  2, 'ZERADO',      '45h'),
('zezinho54',  4, 'JOGANDO',     '30h'),
('zezinho54',  6, 'QUERO_JOGAR', '0h'),
('ana_gamer',  1, 'ZERADO',      '98h'),
('ana_gamer',  2, 'ZERADO',      '60h'),
('ana_gamer',  3, 'ZERADO',      '110h'),
('ana_gamer',  7, 'JOGANDO',     '12h'),
('kaique_rpg', 1, 'ZERADO',      '200h'),
('kaique_rpg', 4, 'ZERADO',      '85h'),
('kaique_rpg', 8, 'ZERADO',      '120h'),
('kaique_rpg', 5, 'ABANDONADO',  '6h'),
('luna_plays', 2, 'ZERADO',      '38h'),
('luna_plays', 6, 'ZERADO',      '25h'),
('luna_plays', 3, 'JOGANDO',     '40h'),
('mod_carla',  5, 'ZERADO',      '22h'),
('mod_carla',  1, 'QUERO_JOGAR', '0h'),
('pedro_noob', 2, 'ABANDONADO',  '3h'),
('pedro_noob', 6, 'ZERADO',      '18h'),
('pedro_noob', 4, 'QUERO_JOGAR', '0h');

INSERT INTO avaliacao (id, n_de_estrelas, comentario, data, spoiler, fk_usuario_nome_de_usuario, fk_jogo_id_jogo) VALUES
(1,  5, 'Narrativa excelente e missoes secundarias memoraveis.',      '2026-09-02', FALSE, 'zezinho54',  1),
(2,  4, 'Mundo enorme, mas o combate envelhece mal.',                 '2026-09-05', FALSE, 'ana_gamer',  1),
(3,  5, 'O final com a Ciri como bruxa me emocionou demais.',         '2026-09-07', TRUE,  'kaique_rpg', 1),
(4,  5, 'Arte linda e exploracao muito recompensadora.',              '2026-09-10', FALSE, 'zezinho54',  2),
(5,  5, 'Melhor metroidvania que ja joguei.',                         '2026-09-12', FALSE, 'ana_gamer',  2),
(6,  4, 'Dificil, mas justo.',                                        '2026-09-15', FALSE, 'luna_plays', 2),
(7,  5, 'Liberdade total de exploracao.',                             '2026-09-18', FALSE, 'ana_gamer',  3),
(8,  4, 'Chefes incriveis e level design interligado.',               '2026-09-20', FALSE, 'kaique_rpg', 4),
(9,  3, 'Boa remasterizacao, mas o primeiro jogo envelheceu.',        '2026-09-22', FALSE, 'kaique_rpg', 8),
(10, 5, 'Plataforma precisa e historia tocante.',                     '2026-09-25', FALSE, 'luna_plays', 6),
(11, 2, 'Campanha curta e mundo aberto vazio.',                       '2026-09-28', FALSE, 'mod_carla',  5),
(12, 4, 'Viciante; morri umas duas mil vezes.',                       '2026-10-01', FALSE, 'pedro_noob', 6);

INSERT INTO curte (fk_avaliacao_id, fk_usuario_nome_de_usuario) VALUES
(1,  'ana_gamer'),
(1,  'kaique_rpg'),
(1,  'luna_plays'),
(5,  'zezinho54'),
(5,  'luna_plays'),
(4,  'ana_gamer'),
(10, 'pedro_noob'),
(3,  'zezinho54'),
(7,  'kaique_rpg');

INSERT INTO respostas (id_resposta, resposta, fk_avaliacao_id, fk_usuario_nome_de_usuario) VALUES
(1, 'Concordo, as missoes do Barao Sangrento sao as melhores.',   1,  'ana_gamer'),
(2, 'Discordo, o combate melhora muito na dificuldade maxima.',   2,  'kaique_rpg'),
(3, 'Jogo superestimado, quem gosta disso nao entende nada.',     5,  'pedro_noob'),
(4, 'A trilha sonora tambem e impecavel.',                        4,  'luna_plays'),
(5, 'Voce jogou so a campanha? O multiplayer compensa.',          11, 'zezinho54'),
(6, 'COMPRE MOEDAS BARATAS EM www.site-suspeito.com',             12, 'pedro_noob'),
(7, 'O segundo jogo continua impecavel na remasterizacao.',       9,  'ana_gamer');

INSERT INTO denuncia (id, motivo, dataCriacao, status, dataAvaliacao, acao, fk_respostas_id_resposta, fk_usuario_nome_de_usuario) VALUES
(1, 'Ofensa',                  '2026-10-02', 'ENCERRADA',  '2026-10-03', 'USUARIO_SUSPENSO',  3, 'ana_gamer'),
(2, 'Spam',                    '2026-10-04', 'ENCERRADA',  '2026-10-04', 'CONTEUDO_REMOVIDO', 6, 'luna_plays'),
(3, 'Spam',                    '2026-10-04', 'EM_ANALISE', NULL,         NULL,                6, 'zezinho54'),
(4, 'Ofensa',                  '2026-10-06', 'ENCERRADA',  '2026-10-07', 'NENHUMA',           2, 'zezinho54'),
(5, 'Spoiler nao sinalizado',  '2026-10-08', 'PENDENTE',   NULL,         NULL,                1, 'pedro_noob'),
(6, 'Ofensa',                  '2026-10-02', 'ENCERRADA',  '2026-10-05', 'USUARIO_SUSPENSO',  3, 'kaique_rpg');

INSERT INTO topico (id_topico, data_criacao, fk_jogo_id_jogo, fk_usuario_nome_de_usuario) VALUES
(1, '2026-10-01', 2, 'ana_gamer'),
(2, '2026-10-02', 1, 'zezinho54'),
(3, '2026-10-03', 7, 'luna_plays'),
(4, '2026-10-05', 4, 'kaique_rpg'),
(5, '2026-10-06', 6, 'pedro_noob');

INSERT INTO mensagem (id_mensagem, texto, data_envio, fk_topico_id_topico, fk_usuario_nome_de_usuario) VALUES
(1, 'Alguma dica para enfrentar a Hornet?',                   '2026-10-02', 1, 'zezinho54'),
(2, 'Aprenda o padrao dos ataques e use o feitico de alma.',  '2026-10-02', 1, 'ana_gamer'),
(3, 'Qual a melhor ordem para jogar as DLCs?',                '2026-10-02', 2, 'kaique_rpg'),
(4, 'Hearts of Stone primeiro, depois Blood and Wine.',       '2026-10-03', 2, 'zezinho54'),
(5, 'Silksong valeu a espera?',                               '2026-10-03', 3, 'ana_gamer'),
(6, 'Build de forca ou de destreza para o primeiro jogo?',    '2026-10-05', 4, 'luna_plays'),
(7, 'O capitulo 7 e o mais dificil, nao desista!',            '2026-10-07', 5, 'luna_plays');

INSERT INTO lista (id_lista, titulo, fk_usuario_nome_de_usuario) VALUES
(1, 'RPGs para comecar',               'zezinho54'),
(2, 'Jogos dificeis que valem a pena', 'ana_gamer'),
(3, 'Indies favoritos',                'luna_plays'),
(4, 'Para jogar em 2027',              'pedro_noob'),
(5, 'Maratona de fim de ano',          'kaique_rpg');

INSERT INTO tem (fk_jogo_id_jogo, fk_lista_id_lista) VALUES
(1, 1), (8, 1),
(4, 2), (2, 2), (6, 2),
(2, 3), (6, 3), (7, 3),
(4, 4),
(1, 5), (8, 5);

INSERT INTO destaca (fk_jogo_id_jogo, fk_usuario_nome_de_usuario) VALUES
(1, 'zezinho54'),
(2, 'zezinho54'),
(3, 'ana_gamer'),
(2, 'ana_gamer'),
(8, 'kaique_rpg'),
(6, 'luna_plays'),
(6, 'pedro_noob');

INSERT INTO segue_usuario (fk_usuario_nome_de_usuario, fk_usuario_nome_de_usuario_) VALUES
('zezinho54',  'ana_gamer'),
('ana_gamer',  'zezinho54'),
('kaique_rpg', 'ana_gamer'),
('luna_plays', 'ana_gamer'),
('pedro_noob', 'kaique_rpg'),
('mod_carla',  'luna_plays');

INSERT INTO segue_franquia (fk_franquia_nome, fk_usuario_nome_de_usuario) VALUES
('The Witcher',   'zezinho54'),
('Hollow Knight', 'ana_gamer'),
('Hollow Knight', 'luna_plays'),
('Souls',         'kaique_rpg'),
('Mass Effect',   'kaique_rpg'),
('Halo',          'mod_carla');
