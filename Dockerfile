FROM eclipse-temurin:25-jdk-noble AS builder
WORKDIR /githubTaskTDH

COPY gradle/ gradle/
COPY gradlew gradlew
COPY settings.gradle.kts settings.gradle.kts

RUN ./gradlew dependencies --no-daemon

COPY src src

RUN ./gradlew bootJar --no-daemon -x test

FROM eclipse-temurin:25-jre-noble
WORKDIR /githubTaskTDH

RUN groupadd -r spring && useradd -r -g spring spring
USER spring:spring


COPY --from=builder /githubTaskTDH/build/libs/*.jar githubTaskTDH.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "githubTaskTDH.jar"]