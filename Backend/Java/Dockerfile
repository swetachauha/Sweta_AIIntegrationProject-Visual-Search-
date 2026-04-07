FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*
COPY pom.xml .
COPY src ./src
RUN cd /app/src/main/resources/static/images/products && unzip -o Images.zip && rm Images.zip
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar
COPY --from=builder /app/src/main/resources/static ./static
COPY --from=builder /app/src/main/resources/static/images/products ./images/products
EXPOSE 8080
CMD ["java", "-jar", "app.jar"]
