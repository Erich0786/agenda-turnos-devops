# Dockerfile
FROM nginx:1.27-alpine

# Copia los archivos estáticos del portal Agenda Turnos hacia el directorio de Nginx
COPY src/ /usr/share/nginx/html/

# Expone el puerto interno por defecto de Nginx
EXPOSE 80

# Inicia Nginx en primer plano para que el contenedor mantenga su ciclo de vida
CMD ["nginx", "-g", "daemon off;"]
