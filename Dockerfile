# mini-chat/Dockerfile (versão ineficiente)
FROM alpine:3.20

RUN apk update
RUN apk add bash curl vim nano gcc g++ make python3 py3-pip nodejs npm socat git

RUN mkdir /tmp/downloads
RUN curl -L https://github.com/alpinelinux/alpine-conf/archive/refs/heads/master.zip -o /tmp/downloads/test.zip
RUN unzip /tmp/downloads/test.zip -d /tmp/downloads
RUN rm -rf /tmp/downloads

ENV PORT=9000
ENV PATH="/usr/local/bin:${PATH}"

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 777 /usr/local/bin/entrypoint.sh
RUN echo "Script de entrada pronto."

# Abre a porta
EXPOSE 9000

# Comando final
CMD ["/usr/local/bin/entrypoint.sh"]
