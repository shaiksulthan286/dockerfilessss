# ======================
# Stage 1: Build JAR
# ======================
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Install git in Maven image
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Clone repo (replace with your GitHub repo URL)
RUN git clone https://github.com/shaiksulthan286/online_voting_system_backend-.git

# Build JAR
RUN mvn clean package -DskipTests

# ======================
# Stage 2: Runtime Image
# ======================
FROM eclipse-temurin:21-jre-jammy AS runtime
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

RUN useradd -m springuser
USER springuser

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
