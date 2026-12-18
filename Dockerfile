FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends bash cowsay fortune-mod netcat-openbsd curl ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && useradd --create-home --uid 10001 wisecow

WORKDIR /app
COPY wisecow.sh /app/wisecow.sh
RUN chmod +x /app/wisecow.sh && chown -R wisecow:wisecow /app

USER wisecow
EXPOSE 4499
HEALTHCHECK --interval=30s --timeout=3s --retries=3 CMD curl -fsS http://127.0.0.1:4499/ || exit 1
CMD ["bash", "/app/wisecow.sh"]
