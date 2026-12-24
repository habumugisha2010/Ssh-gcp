FROM debian:12-slim

# ===== TON COMPTE SSH (modifie ici) =====
ENV SSH_USER="jonathan"
ENV SSH_PASSWORD="habumugisha2010"
# ========================================

RUN apt-get update && \
    apt-get install -y --no-install-recommends openssh-server nodejs && \
    rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_*
COPY proxy.js start.sh /app/
EXPOSE 8080
CMD ["bash", "/app/start.sh"]
