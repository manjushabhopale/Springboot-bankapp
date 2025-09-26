FROM maven:3.8.3-openjdk-17 as builder

WORKDIR /app

COPY . /app

RUN mvn clean install -DskipTests=true

FROM openjdk:17-alpine as deployer

COPY --from=builder /app/target/*.jar /app/target/bankapp.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","/app/target/bankapp.jar"]

