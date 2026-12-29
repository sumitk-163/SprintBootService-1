
FROM amazoncorretto:21

WORKDIR /root/mnt/project

COPY target/app.jar app.jar

EXPOSE 8080

CMD ["java", "-jar", "app.jar"]
