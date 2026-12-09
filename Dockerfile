# ==============================
# BUILD STAGE
# ==============================
FROM maven:3.9.9-eclipse-temurin-17 AS build

WORKDIR /app

# Copy Maven configuration
COPY pom.xml .

# Copy project source code
COPY src ./src

# Build Spring Boot application
RUN mvn clean package -DskipTests

# ==============================
# RUN STAGE
# ==============================
FROM eclipse-temurin:17-jre

WORKDIR /app

# Copy generated JAR file
COPY --from=build /app/target/*.jar app.jar

# Application port
EXPOSE 8080

# Start application
ENTRYPOINT ["java", "-jar", "app.jar"]
