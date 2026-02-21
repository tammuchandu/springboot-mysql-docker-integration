# Use JDK 21
FROM eclipse-temurin:21-jdk-jammy

# Set working directory
WORKDIR /app

# Copy WAR built by Maven
COPY target/app.war app.war

# Expose port
EXPOSE 8080

# Run the Spring Boot WAR
ENTRYPOINT ["java", "-jar", "app.war"]