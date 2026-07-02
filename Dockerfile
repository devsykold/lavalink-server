FROM eclipse-temurin:17-jre-jammy

WORKDIR /opt/Lavalink

RUN wget -O Lavalink.jar https://github.com/lavalink-devs/Lavalink/releases/download/4.0.8/Lavalink.jar
RUN mkdir -p plugins && wget -O plugins/youtube-plugin.jar https://maven.lavalink.dev/releases/dev/lavalink/youtube/youtube-plugin/1.18.1/youtube-plugin-1.18.1.jar

COPY application.yml /opt/Lavalink/application.yml

EXPOSE 80

ENTRYPOINT ["java", "-jar", "/opt/Lavalink/Lavalink.jar"]
