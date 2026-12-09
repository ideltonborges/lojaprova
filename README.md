# Loja Web

**Aluno:** Idelton Borges de Alencar

Aplicação de e-commerce acadêmica desenvolvida em Java 21, Servlets, JSP/JSTL e PostgreSQL. O projeto mantém autenticação e carrinho em sessão e grava pedidos e itens em uma transação JDBC.

## Executar no GitHub Codespaces

1. Publique este repositório no GitHub e abra-o em um Codespace.
2. Na primeira inicialização, o Dev Container sobe PostgreSQL 16, cria as tabelas e os dados de demonstração com `src/main/db/schema.sql`, compila o WAR com Maven e inicia Tomcat 9.
3. Aguarde a porta **8080** ficar pronta e abra a URL encaminhada. A configuração solicita visibilidade **Public**; confira a visibilidade da porta na aba **Ports** antes de compartilhar.
4. Para reiniciar os serviços no terminal do Codespace, execute `docker compose -f .devcontainer/docker-compose.yml up --build`.

O banco usa volume Docker persistente. Para recriar o banco e executar novamente o script inicial (isso apaga os dados locais), use `docker compose -f .devcontainer/docker-compose.yml down -v` e depois reabra/reconstrua o Codespace.

## Credenciais de demonstração

- Carlos Lima: `carlos@email.com` / `123456`
- Ana Beatriz Santos: `ana@email.com` / `123456`

## Endpoints principais

| Método | Caminho | Uso |
| --- | --- | --- |
| GET | `/` | Página inicial |
| GET, POST | `/login` | Formulário e autenticação |
| GET | `/produtos` | Catálogo do PostgreSQL |
| GET | `/carrinho` | Visualizar carrinho |
| POST | `/carrinho/itens` | Adicionar produto (campo `id`) |
| DELETE | `/carrinho/itens?id={id}` | Remover produto |
| DELETE | `/carrinho` | Limpar carrinho |
| GET | `/checkout` | Revisar pedido |
| POST | `/pedidos` | Confirmar e persistir pedido |
| GET | `/pedidos` | Exibir confirmação |
| GET, POST | `/logout` | Encerrar sessão |

## Testar o fechamento do pedido

1. Acesse `/login` e entre com uma das credenciais de demonstração.
2. Em `/produtos`, adicione um ou mais produtos e abra `/carrinho`.
3. Clique **Finalizar compra**, confira cliente, quantidades, subtotais e total em `/checkout` e confirme.
4. A confirmação deve exibir o número do pedido e o total; volte ao carrinho e confirme que está vazio.
5. Para conferir os registros no Codespace, execute:

   ```bash
   docker compose -f .devcontainer/docker-compose.yml exec db psql -U postgres -d loja \
     -c 'SELECT * FROM pedido ORDER BY id DESC LIMIT 5' \
     -c 'SELECT * FROM pedido_item ORDER BY id DESC LIMIT 10'
   ```

6. Para verificar rollback, crie temporariamente um gatilho de falha no banco:

   ```sql
   CREATE FUNCTION rejeitar_item_pedido() RETURNS trigger AS $$
   BEGIN RAISE EXCEPTION 'Falha simulada para validar rollback'; END;
   $$ LANGUAGE plpgsql;
   CREATE TRIGGER falhar_item_pedido BEFORE INSERT ON pedido_item
   FOR EACH ROW EXECUTE FUNCTION rejeitar_item_pedido();
   ```

   No Codespace, use `docker compose -f .devcontainer/docker-compose.yml exec db psql -U postgres -d loja` para abrir o `psql` e colar o SQL. Adicione um produto, tente confirmar e confira que não surgiu pedido parcial e que o carrinho continua preenchido. Em seguida, remova o gatilho com `DROP TRIGGER falhar_item_pedido ON pedido_item; DROP FUNCTION rejeitar_item_pedido();`, confirme novamente e verifique que pedido e itens foram gravados juntos. O DAO executa `rollback()` em falhas de SQL ou runtime e o Servlet só limpa o carrinho depois de `commit` bem-sucedido.
7. Teste o bloqueio abrindo `/produtos` em uma janela anônima: deve redirecionar para `/login`. A página `/assets/css/style.css` continua pública.

As credenciais acima são somente para demonstração local/Codespaces. A aplicação acadêmica armazena senha em texto simples e não deve ser usada com dados reais.
