FROM nginx:stable-alpine
ENV PORT=10000
ENV NGINX_ENVSUBST_FILTER=^PORT$
COPY *.html style.css /usr/share/nginx/html/
RUN mkdir -p /etc/nginx/templates && printf '%s\n' \
    'server {' \
    '  listen 0.0.0.0:${PORT};' \
    '  server_name _;' \
    '  root /usr/share/nginx/html;' \
    '  index index.html;' \
    '  server_tokens off;' \
    '  add_header X-Content-Type-Options nosniff always;' \
    '  add_header Referrer-Policy strict-origin-when-cross-origin always;' \
    '  location / { try_files $uri $uri/ =404; }' \
    '  location = /healthz { access_log off; default_type text/plain; return 200 "ok"; }' \
    '}' > /etc/nginx/templates/default.conf.template
EXPOSE 10000
