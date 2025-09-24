# Multi-stage build pour optimiser la taille de l'image finale
FROM maven:3.8-openjdk-17 as builder

# Définir le répertoire de travail
WORKDIR /app

# Copier pom.xml pour installer les dépendances (optimisation du cache Docker)
COPY pom.xml .
RUN mvn dependency:go-offline

# Copier le code source
COPY src ./src

# Compiler le code
RUN mvn clean compile test package

# Image finale
FROM openjdk:17-jdk-slim

WORKDIR /app

# Copier uniquement le JAR compilé depuis l'étape de build
COPY --from=builder /app/target/*.jar app.jar

# Exposer le port 8080
EXPOSE 8080

# Commande de démarrage (utilisant spring-boot:run via java -jar)
CMD ["java", "-jar", "app.jar"]