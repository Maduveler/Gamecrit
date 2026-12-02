import os
from datetime import date

import psycopg2

STATUS_DENUNCIA = ("PENDENTE", "EM_ANALISE", "ENCERRADA")
ACOES = ("NENHUMA", "CONTEUDO_REMOVIDO", "USUARIO_ADVERTIDO", "USUARIO_SUSPENSO")


def conectar():
    return psycopg2.connect(
        host=os.getenv("PGHOST", "localhost"),
        port=os.getenv("PGPORT", "5432"),
        dbname=os.getenv("PGDATABASE", "gamecrit"),
        user=os.getenv("PGUSER", "postgres"),
        password=os.getenv("PGPASSWORD", "postgres"),
    )


def perguntar(texto, padrao=None):
    sufixo = f" [{padrao}]" if padrao not in (None, "") else ""
    valor = input(f"{texto}{sufixo}: ").strip()
    return valor if valor else padrao


def imprimir_tabela(cabecalho, linhas):
    if not linhas:
        print("  (nenhum registro)")
        return
    larguras = [max(len(str(c)), *(len(str(l[i])) for l in linhas)) for i, c in enumerate(cabecalho)]
    print("  " + " | ".join(str(c).ljust(w) for c, w in zip(cabecalho, larguras)))
    print("  " + "-+-".join("-" * w for w in larguras))
    for l in linhas:
        print("  " + " | ".join(str(v if v is not None else "").ljust(w) for v, w in zip(l, larguras)))


def proximo_id(cur, tabela, coluna):
    cur.execute(f"SELECT COALESCE(MAX({coluna}), 0) + 1 FROM {tabela}")
    return cur.fetchone()[0]


def listar_jogos(con):
    with con.cursor() as cur:
        cur.execute("""
            SELECT j.id_jogo, j.titulo, j.desenvolvedora, j.data_de_lancamento,
                   g.genero, j.fk_franquia_nome
            FROM jogo j
            LEFT JOIN genero g ON g.genero_PK = j.fk_genero_genero_PK
            ORDER BY j.id_jogo""")
        imprimir_tabela(["id", "titulo", "desenvolvedora", "lancamento", "genero", "franquia"], cur.fetchall())


def detalhar_jogo(con):
    id_jogo = int(perguntar("id do jogo"))
    with con.cursor() as cur:
        cur.execute("""SELECT titulo, desenvolvedora, data_de_lancamento, imagem_da_capa,
                              requisitosMin, requisitosRecom, fk_franquia_nome
                       FROM jogo WHERE id_jogo = %s""", (id_jogo,))
        j = cur.fetchone()
        if not j:
            print("  Jogo nao encontrado.")
            return
        rotulos = ["Titulo", "Desenvolvedora", "Lancamento", "Capa",
                   "Requisitos minimos", "Requisitos recomendados", "Franquia"]
        for r, v in zip(rotulos, j):
            print(f"  {r}: {v}")


def inserir_jogo(con):
    with con.cursor() as cur:
        cur.execute("SELECT genero_PK, genero FROM genero ORDER BY genero_PK")
        imprimir_tabela(["id", "genero"], cur.fetchall())
        novo_id = proximo_id(cur, "jogo", "id_jogo")
        dados = (
            perguntar("Titulo"),
            perguntar("Desenvolvedora"),
            perguntar("Data de lancamento (AAAA-MM-DD)"),
            perguntar("URL da capa"),
            int(perguntar("id do genero")),
            novo_id,
            perguntar("Requisitos minimos"),
            perguntar("Requisitos recomendados"),
            perguntar("Franquia (Enter = nenhuma)"),
        )
        cur.execute("""INSERT INTO jogo (titulo, desenvolvedora, data_de_lancamento, imagem_da_capa,
                                         fk_genero_genero_PK, id_jogo, requisitosMin, requisitosRecom,
                                         fk_franquia_nome)
                       VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)""", dados)
    con.commit()
    print(f"  Jogo cadastrado com id {novo_id}.")


def atualizar_jogo(con):
    id_jogo = int(perguntar("id do jogo a alterar"))
    with con.cursor() as cur:
        cur.execute("""SELECT titulo, desenvolvedora, requisitosMin, requisitosRecom
                       FROM jogo WHERE id_jogo = %s""", (id_jogo,))
        atual = cur.fetchone()
        if not atual:
            print("  Jogo nao encontrado.")
            return
        print("  (Enter mantem o valor atual)")
        novos = (
            perguntar("Titulo", atual[0]),
            perguntar("Desenvolvedora", atual[1]),
            perguntar("Requisitos minimos", atual[2]),
            perguntar("Requisitos recomendados", atual[3]),
            id_jogo,
        )
        cur.execute("""UPDATE jogo SET titulo = %s, desenvolvedora = %s,
                              requisitosMin = %s, requisitosRecom = %s
                       WHERE id_jogo = %s""", novos)
    con.commit()
    print("  Jogo atualizado.")


def excluir_jogo(con):
    id_jogo = int(perguntar("id do jogo a excluir"))
    try:
        with con.cursor() as cur:
            cur.execute("DELETE FROM jogo WHERE id_jogo = %s", (id_jogo,))
            print("  Jogo excluido." if cur.rowcount else "  Jogo nao encontrado.")
        con.commit()
    except psycopg2.errors.ForeignKeyViolation:

        con.rollback()
        print("  Nao e possivel excluir: o jogo esta em alguma lista ou destaque de perfil.")


def listar_avaliacoes(con):
    id_jogo = int(perguntar("id do jogo"))
    with con.cursor() as cur:
        cur.execute("""
            SELECT a.id, a.fk_usuario_nome_de_usuario, a.n_de_estrelas,
                   CASE WHEN a.spoiler THEN '[contem spoiler]' ELSE a.comentario END,
                   a.data, COUNT(c.fk_usuario_nome_de_usuario)
            FROM avaliacao a
            LEFT JOIN curte c ON c.fk_avaliacao_id = a.id
            WHERE a.fk_jogo_id_jogo = %s
            GROUP BY a.id ORDER BY a.data DESC""", (id_jogo,))
        imprimir_tabela(["id", "autor", "estrelas", "comentario", "data", "curtidas"], cur.fetchall())


def inserir_avaliacao(con):
    usuario = perguntar("Seu nome de usuario")
    id_jogo = int(perguntar("id do jogo"))
    with con.cursor() as cur:

        cur.execute("""SELECT 1 FROM possui WHERE fk_usuario_nome_de_usuario = %s
                       AND fk_jogo_id_jogo = %s AND status = 'ZERADO'""", (usuario, id_jogo))
        if cur.fetchone() is None:
            print("  RN01: so e possivel avaliar jogos marcados como ZERADO na sua biblioteca.")
            return
        estrelas = int(perguntar("Estrelas (1 a 5)"))
        comentario = perguntar("Comentario")
        spoiler = perguntar("Contem spoiler? (s/n)", "n").lower() == "s"
        novo_id = proximo_id(cur, "avaliacao", "id")
        cur.execute("""INSERT INTO avaliacao (id, n_de_estrelas, comentario, data, spoiler,
                                              fk_usuario_nome_de_usuario, fk_jogo_id_jogo)
                       VALUES (%s, %s, %s, %s, %s, %s, %s)""",
                    (novo_id, estrelas, comentario, date.today(), spoiler, usuario, id_jogo))
    con.commit()
    print(f"  Avaliacao {novo_id} publicada.")


def atualizar_avaliacao(con):
    id_av = int(perguntar("id da avaliacao"))
    with con.cursor() as cur:
        cur.execute("SELECT n_de_estrelas, comentario FROM avaliacao WHERE id = %s", (id_av,))
        atual = cur.fetchone()
        if not atual:
            print("  Avaliacao nao encontrada.")
            return
        estrelas = int(perguntar("Estrelas (1 a 5)", atual[0]))
        comentario = perguntar("Comentario", atual[1])
        cur.execute("UPDATE avaliacao SET n_de_estrelas = %s, comentario = %s WHERE id = %s",
                    (estrelas, comentario, id_av))
    con.commit()
    print("  Avaliacao atualizada.")


def excluir_avaliacao(con):
    id_av = int(perguntar("id da avaliacao"))
    with con.cursor() as cur:

        cur.execute("DELETE FROM avaliacao WHERE id = %s", (id_av,))
        print("  Avaliacao excluida." if cur.rowcount else "  Avaliacao nao encontrada.")
    con.commit()


def fila_moderacao(con):
    with con.cursor() as cur:
        cur.execute("""
            SELECT d.id, d.status, d.motivo, d.dataCriacao,
                   r.fk_usuario_nome_de_usuario, r.resposta
            FROM denuncia d
            JOIN respostas r ON r.id_resposta = d.fk_respostas_id_resposta
            WHERE d.status <> 'ENCERRADA'
            ORDER BY d.dataCriacao""")
        imprimir_tabela(["id", "status", "motivo", "criada em", "autor", "conteudo"], cur.fetchall())


def avaliar_denuncia(con):
    id_den = int(perguntar("id da denuncia"))
    print("  Status possiveis:", ", ".join(STATUS_DENUNCIA))
    status = perguntar("Novo status").upper()
    acao, data_av = None, None
    if status == "ENCERRADA":
        print("  Acoes possiveis:", ", ".join(ACOES))
        acao = perguntar("Acao do moderador").upper()
        data_av = date.today()
    with con.cursor() as cur:
        cur.execute("""UPDATE denuncia SET status = %s, acao = %s, dataAvaliacao = %s
                       WHERE id = %s""", (status, acao, data_av, id_den))
        if cur.rowcount == 0:
            print("  Denuncia nao encontrada.")
            return

    con.commit()
    print("  Denuncia atualizada.")


def usuario_suspenso(con):
    usuario = perguntar("Nome de usuario")
    with con.cursor() as cur:
        cur.execute("""SELECT COUNT(*) FROM denuncia d
                       JOIN respostas r ON r.id_resposta = d.fk_respostas_id_resposta
                       WHERE r.fk_usuario_nome_de_usuario = %s
                         AND d.acao = 'USUARIO_SUSPENSO'""", (usuario,))
        n = cur.fetchone()[0]
    print(f"  {usuario} esta SUSPENSO ({n} denuncia(s) procedente(s))." if n
          else f"  {usuario} nao possui suspensoes.")


def relatorio_mais_avaliados(con):
    with con.cursor() as cur:
        cur.execute("""SELECT j.titulo, COUNT(a.id), ROUND(AVG(a.n_de_estrelas), 1)
                       FROM jogo j LEFT JOIN avaliacao a ON a.fk_jogo_id_jogo = j.id_jogo
                       GROUP BY j.id_jogo, j.titulo
                       ORDER BY 2 DESC, 3 DESC NULLS LAST""")
        imprimir_tabela(["jogo", "avaliacoes", "media"], cur.fetchall())


def relatorio_mais_usuarios(con):
    with con.cursor() as cur:
        cur.execute("""SELECT j.titulo, COUNT(DISTINCT p.fk_usuario_nome_de_usuario)
                       FROM jogo j JOIN possui p ON p.fk_jogo_id_jogo = j.id_jogo
                       GROUP BY j.id_jogo, j.titulo ORDER BY 2 DESC""")
        imprimir_tabela(["jogo", "usuarios"], cur.fetchall())


MENU = {
    "1": ("Listar jogos", listar_jogos),
    "2": ("Ver detalhes/requisitos de um jogo", detalhar_jogo),
    "3": ("Cadastrar jogo", inserir_jogo),
    "4": ("Alterar jogo", atualizar_jogo),
    "5": ("Excluir jogo", excluir_jogo),
    "6": ("Listar avaliacoes de um jogo", listar_avaliacoes),
    "7": ("Publicar avaliacao", inserir_avaliacao),
    "8": ("Editar avaliacao", atualizar_avaliacao),
    "9": ("Excluir avaliacao", excluir_avaliacao),
    "10": ("[Moderador] Fila de denuncias", fila_moderacao),
    "11": ("[Moderador] Avaliar denuncia", avaliar_denuncia),
    "12": ("[Moderador] Verificar se usuario esta suspenso", usuario_suspenso),
    "13": ("Relatorio: jogos mais avaliados", relatorio_mais_avaliados),
    "14": ("Relatorio: jogos com mais usuarios", relatorio_mais_usuarios),
}


def main():
    con = conectar()
    try:
        while True:
            print("\n=========== GameCrit ===========")
            for k, (nome, _) in MENU.items():
                print(f" {k:>2} - {nome}")
            print("  0 - Sair")
            opcao = input("> ").strip()
            if opcao == "0":
                break
            if opcao not in MENU:
                print("  Opcao invalida.")
                continue
            try:
                MENU[opcao][1](con)
            except (ValueError, TypeError):
                con.rollback()
                print("  Valor invalido digitado.")
            except psycopg2.Error as e:
                con.rollback()
                print(f"  Erro do banco: {e.pgerror or e}")
    finally:
        con.close()


if __name__ == "__main__":
    main()
