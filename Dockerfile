# Build stage
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /build

COPY . .
RUN mvn clean package -DskipTests

# Run stage
FROM gcr.io/distroless/java17
WORKDIR /app

COPY --from=build /build/target/*.jar app.jar
USER nonroot
EXPOSE 8080
CMD ["app.jar"]
