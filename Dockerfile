
FROM amazoncorretto:21

WORKDIR /root/mnt/servers/tomcat

COPY /root/mnt/servers/tomcat/ /root/mnt/servers/tomcat/

RUN rm -rf /root/mnt/servers/tomcat/webapps/*

COPY target/app.war /root/mnt/servers/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["/root/mnt/servers/tomcat/bin/catalina.sh", "run"]
