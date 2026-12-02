SELECT j.titulo,
       COUNT(a.id)                       AS qtd_avaliacoes,
       ROUND(AVG(a.n_de_estrelas), 1)    AS nota_media
FROM jogo j
LEFT JOIN avaliacao a ON a.fk_jogo_id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
ORDER BY qtd_avaliacoes DESC, nota_media DESC NULLS LAST;

SELECT j.titulo,
       COUNT(DISTINCT p.fk_usuario_nome_de_usuario)                 AS qtd_usuarios,
       SUM(CAST(REPLACE(p.tempo_de_jogo, 'h', '') AS INT))          AS horas_totais,
       COUNT(*) FILTER (WHERE p.status = 'ZERADO')                  AS qtd_zerados
FROM jogo j
INNER JOIN possui p ON p.fk_jogo_id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
ORDER BY qtd_usuarios DESC, horas_totais DESC;

SELECT g.genero,
       COUNT(DISTINCT j.id_jogo)          AS qtd_jogos,
       COUNT(a.id)                        AS qtd_avaliacoes,
       ROUND(AVG(a.n_de_estrelas), 1)     AS nota_media
FROM genero g
LEFT JOIN jogo j      ON j.fk_genero_genero_PK = g.genero_PK
LEFT JOIN avaliacao a ON a.fk_jogo_id_jogo = j.id_jogo
GROUP BY g.genero_PK, g.genero
ORDER BY nota_media DESC NULLS LAST;

SELECT d.id                              AS denuncia,
       d.status,
       d.motivo,
       d.dataCriacao,
       DATE '2026-10-10' - d.dataCriacao AS dias_em_aberto,
       d.fk_usuario_nome_de_usuario      AS denunciante,
       r.fk_usuario_nome_de_usuario      AS autor_do_conteudo,
       r.resposta                        AS conteudo_denunciado
FROM denuncia d
INNER JOIN respostas r ON r.id_resposta = d.fk_respostas_id_resposta
WHERE d.status IN ('PENDENTE', 'EM_ANALISE')
ORDER BY d.dataCriacao, d.id;

SELECT r.fk_usuario_nome_de_usuario    AS usuario,
       COUNT(DISTINCT d.id)            AS denuncias_com_suspensao,
       MAX(d.dataAvaliacao)            AS data_ultima_suspensao
FROM denuncia d
INNER JOIN respostas r ON r.id_resposta = d.fk_respostas_id_resposta
WHERE d.acao = 'USUARIO_SUSPENSO'
GROUP BY r.fk_usuario_nome_de_usuario
ORDER BY denuncias_com_suspensao DESC;

SELECT d.status,
       COUNT(*)                                          AS qtd_denuncias,
       ROUND(AVG(d.dataAvaliacao - d.dataCriacao), 1)    AS media_dias_ate_avaliacao
FROM denuncia d
GROUP BY d.status
ORDER BY qtd_denuncias DESC;

SELECT a.id,
       j.titulo,
       a.fk_usuario_nome_de_usuario                                       AS autor,
       a.n_de_estrelas,
       CASE WHEN a.spoiler THEN '[contem spoiler]' ELSE a.comentario END  AS comentario,
       COUNT(c.fk_usuario_nome_de_usuario)                                AS curtidas
FROM avaliacao a
INNER JOIN jogo j  ON j.id_jogo = a.fk_jogo_id_jogo
LEFT JOIN curte c  ON c.fk_avaliacao_id = a.id
GROUP BY a.id, j.titulo, a.fk_usuario_nome_de_usuario, a.n_de_estrelas, a.spoiler, a.comentario
ORDER BY curtidas DESC, a.id
LIMIT 5;

SELECT u.nome_de_usuario,
       COUNT(DISTINCT a.id)            AS avaliacoes,
       COUNT(DISTINCT r.id_resposta)   AS respostas,
       COUNT(DISTINCT m.id_mensagem)   AS mensagens,
       COUNT(DISTINCT a.id) + COUNT(DISTINCT r.id_resposta) + COUNT(DISTINCT m.id_mensagem) AS total
FROM usuario u
LEFT JOIN avaliacao a ON a.fk_usuario_nome_de_usuario = u.nome_de_usuario
LEFT JOIN respostas r ON r.fk_usuario_nome_de_usuario = u.nome_de_usuario
LEFT JOIN mensagem  m ON m.fk_usuario_nome_de_usuario = u.nome_de_usuario
GROUP BY u.nome_de_usuario
ORDER BY total DESC, u.nome_de_usuario;

SELECT f.nome                                         AS franquia,
       COUNT(DISTINCT j.id_jogo)                      AS qtd_jogos,
       COUNT(DISTINCT sf.fk_usuario_nome_de_usuario)  AS qtd_seguidores
FROM segue_franquia sf
RIGHT JOIN franquia f ON f.nome = sf.fk_franquia_nome
LEFT JOIN jogo j      ON j.fk_franquia_nome = f.nome
GROUP BY f.nome
ORDER BY qtd_seguidores DESC, qtd_jogos DESC;

SELECT t.id_topico,
       j.titulo                        AS jogo,
       t.fk_usuario_nome_de_usuario    AS criado_por,
       COUNT(m.id_mensagem)            AS qtd_mensagens,
       MAX(m.data_envio)               AS ultima_mensagem
FROM topico t
INNER JOIN jogo j     ON j.id_jogo = t.fk_jogo_id_jogo
LEFT JOIN mensagem m  ON m.fk_topico_id_topico = t.id_topico
GROUP BY t.id_topico, j.titulo, t.fk_usuario_nome_de_usuario
ORDER BY qtd_mensagens DESC, t.id_topico;

SELECT p.fk_usuario_nome_de_usuario  AS usuario,
       j.titulo,
       j.requisitosMin,
       j.requisitosRecom,
       h.processador,
       h.qtd_memoria_ram,
       h.placa_de_video
FROM possui p
INNER JOIN jogo j     ON j.id_jogo = p.fk_jogo_id_jogo
LEFT JOIN hardware h  ON h.fk_usuario_nome_de_usuario = p.fk_usuario_nome_de_usuario
WHERE p.status = 'QUERO_JOGAR'
ORDER BY usuario, j.titulo;

SELECT j.id_jogo, j.titulo, j.desenvolvedora
FROM jogo j
LEFT JOIN avaliacao a ON a.fk_jogo_id_jogo = j.id_jogo
WHERE a.id IS NULL
ORDER BY j.titulo;
