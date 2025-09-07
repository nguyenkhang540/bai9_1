# syntax=docker/dockerfile:1

# ===== Build stage: compile WAR với Maven =====
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
# Tải deps trước để tận dụng cache
RUN mvn -B -q -DskipTests dependency:go-offline
COPY src ./src
RUN mvn -B -DskipTests clean package

# ===== Runtime stage: chạy trên Tomcat 10 (JDK 17) =====
FROM tomcat:10.1-jdk17-temurin

# Xoá webapps mặc định cho sạch
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy WAR build xong và deploy thành ROOT.war (truy cập ở /)
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
# CMD mặc định của image: catalina.sh run
