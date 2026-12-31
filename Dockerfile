FROM tomcat:9.0-jdk11-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY WebContent/ /usr/local/tomcat/webapps/ROOT/
