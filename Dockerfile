FROM tomcat:9.0-jdk17-temurin

# Elimina la app ROOT por defecto de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copia el proyecto (carpeta web/) como la app raíz
COPY src/main/web/ /usr/local/tomcat/webapps/ROOT/

EXPOSE 8080

CMD ["catalina.sh", "run"]
