FROM nginx:1.27.0

COPY nginx.conf /etc/nginx/nginx.tls.conf
COPY nginx.bootstrap.conf /etc/nginx/nginx.bootstrap.conf
COPY nginx/snippets/ /etc/nginx/snippets/
COPY docker-select-config.sh /usr/local/bin/docker-select-config.sh

EXPOSE 80 443

CMD ["/bin/sh", "/usr/local/bin/docker-select-config.sh"]
