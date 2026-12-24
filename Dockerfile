# Stage 1: Build Java 17 WAR artifact with Maven
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests

# Stage 2: Minimal Tomcat 10.1 runtime
FROM tomcat:10.1-jdk17-temurin
LABEL maintainer="srinutechguru@gmail.com"
LABEL org.opencontainers.image.source="https://github.com/srinutechguru/cap02-fintech-java-microservices"

RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=builder /build/target/cap02-fintech-java.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
HEALTHCHECK --interval=15s --timeout=3s --start-period=15s --retries=3 \
  CMD curl -sf http://localhost:8080/health || exit 1
CMD ["catalina.sh", "run"]
