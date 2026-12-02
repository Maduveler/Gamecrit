# GameCrit

Trabalho prático de Banco de Dados do curso de Sistemas de Informação. O GameCrit é uma plataforma para centralizar avaliações de jogos: o usuário monta a biblioteca dele, avalia os jogos que zerou, responde avaliações de outras pessoas e pode denunciar respostas impróprias, que depois passam por um moderador.

Aqui estão os scripts do banco (PostgreSQL) e um programa em Python que acessa esse banco pelo terminal.

## O que tem em cada pasta

- `sql/01_schema.sql`: cria as 17 tabelas, as chaves estrangeiras e as restrições `CHECK`.
- `sql/02_carga.sql`: coloca os dados de exemplo (usuários, jogos, avaliações, denúncias etc.).
- `sql/03_consultas.sql`: as 12 consultas do relatório.
- `programa/gamecrit.py`: o programa.
- `programa/requirements.txt`: a única dependência, que é o `psycopg2`.

## Como rodar

Você vai precisar do PostgreSQL e do Python 3 instalados.

Primeiro crie o banco e rode os scripts nessa ordem. A ordem importa, porque a carga depende das tabelas já existirem:

```bash
createdb -U postgres gamecrit
psql -U postgres -d gamecrit -f sql/01_schema.sql
psql -U postgres -d gamecrit -f sql/02_carga.sql
psql -U postgres -d gamecrit -f sql/03_consultas.sql
```

O último é opcional, ele só mostra o resultado das consultas. Se preferir o pgAdmin, crie um banco chamado `gamecrit`, abra o Query Tool e execute os três arquivos do mesmo jeito.

Depois instale a dependência e abra o programa:

```bash
cd programa
pip install -r requirements.txt
python gamecrit.py
```

O programa tenta conectar em `localhost`, porta `5432`, banco `gamecrit`, usuário `postgres` e senha `postgres`. Se a sua senha for outra, passe ela pela variável `PGPASSWORD` antes de rodar. No Linux:

```bash
PGPASSWORD=suasenha python gamecrit.py
```

No PowerShell do Windows:

```powershell
$env:PGPASSWORD="suasenha"; python gamecrit.py
```

As outras configurações também podem ser trocadas assim, pelas variáveis `PGHOST`, `PGPORT`, `PGDATABASE` e `PGUSER`.

## Como o código funciona

O programa é um arquivo só. Quando ele abre, a função `conectar()` cria a conexão com o banco, e a `main()` fica num laço mostrando o menu até a pessoa digitar 0.

Cada opção do menu chama uma função. Essa ligação está no dicionário `MENU`: a chave é o número digitado e o valor é o nome da opção junto com a função que roda. Para colocar uma opção nova, basta escrever a função e adicionar uma linha nesse dicionário.

Todas as funções do menu recebem a conexão, abrem um cursor, executam o SQL e, quando alteram algum dado, chamam `commit()`. Se der erro no banco, a `main()` desfaz a operação com `rollback()` e mostra a mensagem, então o programa não fecha por causa de um valor errado.

Os valores digitados nunca são colados direto no texto do SQL. Eles vão separados, nos `%s`, e o `psycopg2` cuida de passar para o banco. Fizemos assim para evitar SQL Injection.

Também tem três funções de apoio:

- `perguntar()` lê o que o usuário digita. Se ele só apertar Enter, ela devolve o valor que já existia, o que facilita na hora de editar.
- `imprimir_tabela()` mostra o resultado das consultas em colunas alinhadas.
- `proximo_id()` calcula o próximo id da tabela. No nosso modelo os ids são `INT` comum, sem `SERIAL`, então o programa pega o maior id e soma 1.

### Jogos (opções 1 a 5)

Esse é o CRUD completo de jogos. A opção 2 mostra os detalhes de um jogo, incluindo os requisitos mínimos e recomendados.

Na exclusão (opção 5), um jogo que está em alguma lista ou em destaque no perfil de alguém não pode ser apagado. Quem barra é o próprio banco, porque essas chaves estrangeiras estão com `ON DELETE RESTRICT`. O programa só pega esse erro e explica o motivo.

### Avaliações (opções 6 a 9)

Aqui dá para listar, publicar, editar e excluir avaliações. Na listagem, avaliações marcadas com spoiler aparecem como `[contem spoiler]` no lugar do texto.

Antes de publicar, o programa consulta a tabela `possui` para ver se aquele usuário tem o jogo como `ZERADO`. Se não tiver, a avaliação não é aceita. Essa é a regra RN01 do relatório.

### Moderação (opções 10 a 12)

A opção 10 mostra as denúncias que ainda não foram encerradas, junto com quem escreveu a resposta denunciada.

Na opção 11 o moderador muda o status da denúncia. Os status possíveis são `PENDENTE`, `EM_ANALISE` e `ENCERRADA`. Quando ele encerra, o programa pede a ação tomada (`NENHUMA`, `CONTEUDO_REMOVIDO`, `USUARIO_ADVERTIDO` ou `USUARIO_SUSPENSO`) e grava a data de avaliação com a data do dia. Se alguém digitar um status que não existe, o `CHECK` do banco recusa.

O modelo não tem um campo de status no usuário. Por isso a opção 12 descobre se alguém está suspenso olhando as denúncias: se existe denúncia encerrada com `USUARIO_SUSPENSO` em alguma resposta dessa pessoa, ela está suspensa.

### Relatórios (opções 13 e 14)

São as duas consultas que o professor pediu: jogos mais avaliados, com a nota média, e jogos que estão na biblioteca de mais usuários.

## Dica para testar

O `01_schema.sql` começa apagando as tabelas, então para voltar os dados ao estado original é só rodar `01_schema.sql` e `02_carga.sql` de novo.
