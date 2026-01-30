FROM n8nio/n8n:latest
RUN npm install -g playwright && \
    playwright install chromium && \
    playwright install-deps chromium && \
    npm install n8n-nodes-playwright
EXPOSE 5678
CMD ["n8n", "start"]
