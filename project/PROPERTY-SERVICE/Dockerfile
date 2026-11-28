FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -B -q dependency:go-offline
COPY src ./src
RUN mvn -B -DskipTests clean package && find target -maxdepth 1 -name '*.jar' -exec cp {} app.jar \;

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/app.jar app.jar
ENTRYPOINT ["java", "-Xms64m", "-Xmx256m", "-jar", "app.jar"]
