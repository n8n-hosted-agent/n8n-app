FROM n8nio/n8n:latest
USER root
RUN printf '%s\n' '#!/bin/sh' 'export N8N_PORT="${PORT:-5678}"' 'export N8N_LISTEN_ADDRESS=0.0.0.0' 'exec n8n start' > /usr/local/bin/start-n8n.sh && chmod +x /usr/local/bin/start-n8n.sh
USER node
CMD ["/usr/local/bin/start-n8n.sh"]
