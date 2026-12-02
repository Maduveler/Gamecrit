DROP TABLE IF EXISTS curte, destaca, tem, segue_franquia, possui, segue_usuario,
    denuncia, respostas, avaliacao, mensagem, topico, lista, hardware,
    jogo, genero, franquia, usuario CASCADE;

CREATE TABLE usuario (
    nome_de_usuario VARCHAR PRIMARY KEY,
    senha VARCHAR,
    conta_steam VARCHAR,
    bio VARCHAR,
    email VARCHAR
);

CREATE TABLE jogo (
    titulo VARCHAR,
    desenvolvedora VARCHAR,
    data_de_lancamento DATE,
    imagem_da_capa VARCHAR,
    fk_genero_genero_PK INT,
    id_jogo INT PRIMARY KEY,
    requisitosMin VARCHAR,
    requisitosRecom VARCHAR,
    fk_franquia_nome VARCHAR
);

CREATE TABLE avaliacao (
    id INT PRIMARY KEY,
    n_de_estrelas INT,
    comentario VARCHAR,
    data DATE,
    spoiler BOOLEAN,
    fk_usuario_nome_de_usuario VARCHAR,
    fk_jogo_id_jogo INT
);

CREATE TABLE respostas (
    resposta VARCHAR,
    id_resposta INT PRIMARY KEY,
    fk_avaliacao_id INT,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE hardware (
    processador VARCHAR,
    placa_mae VARCHAR,
    qtd_memoria_ram VARCHAR,
    armazenamento_secundario VARCHAR,
    placa_de_video VARCHAR,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE franquia (
    nome VARCHAR PRIMARY KEY
);

CREATE TABLE denuncia (
    id INT PRIMARY KEY,
    motivo VARCHAR,
    dataCriacao DATE,
    status VARCHAR,
    dataAvaliacao DATE,
    acao VARCHAR,
    fk_respostas_id_resposta INT,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE topico (
    id_topico INT PRIMARY KEY,
    data_criacao DATE,
    fk_jogo_id_jogo INT,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE mensagem (
    id_mensagem INT PRIMARY KEY,
    texto VARCHAR,
    data_envio DATE,
    fk_topico_id_topico INT,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE lista (
    id_lista INT PRIMARY KEY,
    titulo VARCHAR,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE genero (
    genero_PK INT NOT NULL PRIMARY KEY,
    genero VARCHAR
);

CREATE TABLE segue_usuario (
    fk_usuario_nome_de_usuario VARCHAR,
    fk_usuario_nome_de_usuario_ VARCHAR
);

CREATE TABLE possui (
    fk_usuario_nome_de_usuario VARCHAR,
    fk_jogo_id_jogo INT,
    status VARCHAR,
    tempo_de_jogo VARCHAR
);

CREATE TABLE segue_franquia (
    fk_franquia_nome VARCHAR,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE tem (
    fk_jogo_id_jogo INT,
    fk_lista_id_lista INT
);

CREATE TABLE destaca (
    fk_jogo_id_jogo INT,
    fk_usuario_nome_de_usuario VARCHAR
);

CREATE TABLE curte (
    fk_avaliacao_id INT,
    fk_usuario_nome_de_usuario VARCHAR
);

ALTER TABLE jogo ADD CONSTRAINT FK_jogo_2
    FOREIGN KEY (fk_genero_genero_PK)
    REFERENCES genero (genero_PK)
    ON DELETE NO ACTION;

ALTER TABLE jogo ADD CONSTRAINT FK_jogo_3
    FOREIGN KEY (fk_franquia_nome)
    REFERENCES franquia (nome)
    ON DELETE RESTRICT;

ALTER TABLE avaliacao ADD CONSTRAINT FK_avaliacao_2
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE avaliacao ADD CONSTRAINT FK_avaliacao_3
    FOREIGN KEY (fk_jogo_id_jogo)
    REFERENCES jogo (id_jogo)
    ON DELETE CASCADE;

ALTER TABLE respostas ADD CONSTRAINT FK_respostas_2
    FOREIGN KEY (fk_avaliacao_id)
    REFERENCES avaliacao (id)
    ON DELETE CASCADE;

ALTER TABLE respostas ADD CONSTRAINT FK_respostas_3
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE hardware ADD CONSTRAINT FK_hardware_1
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE denuncia ADD CONSTRAINT FK_denuncia_2
    FOREIGN KEY (fk_respostas_id_resposta)
    REFERENCES respostas (id_resposta)
    ON DELETE CASCADE;

ALTER TABLE denuncia ADD CONSTRAINT FK_denuncia_3
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE topico ADD CONSTRAINT FK_topico_2
    FOREIGN KEY (fk_jogo_id_jogo)
    REFERENCES jogo (id_jogo)
    ON DELETE CASCADE;

ALTER TABLE topico ADD CONSTRAINT FK_topico_3
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE mensagem ADD CONSTRAINT FK_mensagem_2
    FOREIGN KEY (fk_topico_id_topico)
    REFERENCES topico (id_topico)
    ON DELETE CASCADE;

ALTER TABLE mensagem ADD CONSTRAINT FK_mensagem_3
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE lista ADD CONSTRAINT FK_lista_2
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE segue_usuario ADD CONSTRAINT FK_segue_usuario_1
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE segue_usuario ADD CONSTRAINT FK_segue_usuario_2
    FOREIGN KEY (fk_usuario_nome_de_usuario_)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE CASCADE;

ALTER TABLE possui ADD CONSTRAINT FK_possui_1
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE SET NULL;

ALTER TABLE possui ADD CONSTRAINT FK_possui_2
    FOREIGN KEY (fk_jogo_id_jogo)
    REFERENCES jogo (id_jogo)
    ON DELETE SET NULL;

ALTER TABLE segue_franquia ADD CONSTRAINT FK_segue_franquia_1
    FOREIGN KEY (fk_franquia_nome)
    REFERENCES franquia (nome)
    ON DELETE SET NULL;

ALTER TABLE segue_franquia ADD CONSTRAINT FK_segue_franquia_2
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE SET NULL;

ALTER TABLE tem ADD CONSTRAINT FK_tem_1
    FOREIGN KEY (fk_jogo_id_jogo)
    REFERENCES jogo (id_jogo)
    ON DELETE RESTRICT;

ALTER TABLE tem ADD CONSTRAINT FK_tem_2
    FOREIGN KEY (fk_lista_id_lista)
    REFERENCES lista (id_lista)
    ON DELETE SET NULL;

ALTER TABLE destaca ADD CONSTRAINT FK_destaca_1
    FOREIGN KEY (fk_jogo_id_jogo)
    REFERENCES jogo (id_jogo)
    ON DELETE RESTRICT;

ALTER TABLE destaca ADD CONSTRAINT FK_destaca_2
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE SET NULL;

ALTER TABLE curte ADD CONSTRAINT FK_curte_1
    FOREIGN KEY (fk_avaliacao_id)
    REFERENCES avaliacao (id)
    ON DELETE SET NULL;

ALTER TABLE curte ADD CONSTRAINT FK_curte_2
    FOREIGN KEY (fk_usuario_nome_de_usuario)
    REFERENCES usuario (nome_de_usuario)
    ON DELETE SET NULL;

ALTER TABLE denuncia ADD CONSTRAINT CK_denuncia_status
    CHECK (status IN ('PENDENTE', 'EM_ANALISE', 'ENCERRADA'));

ALTER TABLE denuncia ADD CONSTRAINT CK_denuncia_acao
    CHECK (acao IS NULL OR acao IN ('NENHUMA', 'CONTEUDO_REMOVIDO',
                                    'USUARIO_ADVERTIDO', 'USUARIO_SUSPENSO'));

ALTER TABLE denuncia ADD CONSTRAINT CK_denuncia_datas
    CHECK (dataAvaliacao IS NULL OR dataAvaliacao >= dataCriacao);

ALTER TABLE denuncia ADD CONSTRAINT CK_denuncia_encerrada
    CHECK (status <> 'ENCERRADA' OR (dataAvaliacao IS NOT NULL AND acao IS NOT NULL));

ALTER TABLE avaliacao ADD CONSTRAINT CK_avaliacao_estrelas
    CHECK (n_de_estrelas BETWEEN 1 AND 5);

ALTER TABLE possui ADD CONSTRAINT CK_possui_status
    CHECK (status IN ('JOGANDO', 'ZERADO', 'QUERO_JOGAR', 'ABANDONADO'));

ALTER TABLE segue_usuario ADD CONSTRAINT CK_segue_usuario_proprio
    CHECK (fk_usuario_nome_de_usuario <> fk_usuario_nome_de_usuario_);
