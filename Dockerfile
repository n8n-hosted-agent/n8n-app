FROM n8nio/n8n:latest
USER root
RUN mkdir -p /tmp/.n8n && chown -R node:node /tmp/.n8n && printf '%s\n' '#!/bin/sh' 'export N8N_PORT="${PORT:-5678}"' 'export N8N_LISTEN_ADDRESS=0.0.0.0' 'exec n8n start' > /usr/local/bin/start-n8n.sh && chmod +x /usr/local/bin/start-n8n.sh
USER node
ENV N8N_USER_FOLDER=/tmp/.n8n
CMD ["/usr/local/bin/start-n8n.sh"]
