FROM nginx:alpine

# Création du répertoire de cache avec les droits Nginx
RUN mkdir -p /var/cache/nginx && chown -R nginx:nginx /var/cache/nginx

# Remplacement de la configuration par défaut
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]