# 🐚 Mini Chat com Docker e Socat

Um exemplo simples e divertido para demonstrar comunicação entre containers Linux usando **sockets TCP**.

Cada container roda um script **sh** que:
- escuta mensagens em uma porta TCP (9000)
- imprime as mensagens recebidas com o nome do host
- compartilha uma rede Docker (`chatnet`) para se comunicarem

Ideal para aulas ou demonstrações práticas de redes entre containers.

---

## 🧱 Estrutura do projeto

mini-chat/
├─ Dockerfile
├─ entrypoint.sh
└─ docker-compose.yml


🚀 Executando

1. Suba os containers
docker compose up -d --build
docker compose ps

2. Veja os logs em tempo real
docker compose logs -f c1
docker compose logs -f c2
docker compose logs -f c3

3. Envie mensagens entre containers

Use nomes de host e a porta 9000:

### c1 → c2
docker compose exec c1 sh -lc "echo 'olá c2, aqui é o c1' | socat -u - TCP:c2:9000"

### c2 → c3
docker compose exec c2 sh -lc "echo 'ping do c2 para c3' | socat -u - TCP:c3:9000"

### c3 → c1
docker compose exec c3 sh -lc "echo 'c3 chamando c1 👋' | socat -u - TCP:c1:9000"


💡 No Windows, use aspas duplas por fora e simples por dentro:

docker compose exec c1 sh -lc "echo 'mensagem' | socat -u - TCP:c2:9000"

🧠 Entendendo o que acontece

Cada container executa socat ouvindo na porta 9000.

Quando outro container envia um texto via TCP:<host>:9000, o destino imprime e loga a mensagem.

A rede chatnet garante a resolução de nomes (c1, c2, c3).

Como todos usam Alpine e apenas socat, o ambiente é leve e portátil.

🧹 Encerrando

docker compose down -v

Dicas de reuso:

image: mini-chat:latest
build: .

```
# mini-chat/Dockerfile
FROM alpine:3.20

# pacotes mínimos (socat para TCP)
RUN apk add --no-cache socat

# porta do "chat"
ENV PORT=9000

# script de entrada
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 9000
CMD ["/usr/local/bin/entrypoint.sh"]
```