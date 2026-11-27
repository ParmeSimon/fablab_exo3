# Exo.3, première partie : à compléter (les TODO).
# Deux étapes : construire le jar avec un JDK et Maven, puis le faire tourner avec un JRE, sans root.
# Modèle : la slide « Le build multi-stage ».

# Étape 1 : construire le jar
FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -B dependency:go-offline
COPY src ./src
RUN ./mvnw -B package -DskipTests

FROM eclipse-temurin:17-jre
RUN groupadd --system app && useradd --system --gid app app
WORKDIR /app
COPY --from=build /src/target/fablab-api-*.jar app.jar
USER app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
