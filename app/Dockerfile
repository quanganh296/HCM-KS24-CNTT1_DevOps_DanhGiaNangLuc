FROM gradle:8.5-jdk17-alpine AS build
WORKDIR /workspace
COPY build.gradle settings.gradle ./
COPY src ./src
RUN gradle bootJar --no-daemon

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -g 1001 -S appgroup && \
    adduser -u 1001 -S appuser -G appgroup
COPY --from=build /workspace/build/libs/*.jar app.jar
RUN chown -R appuser:appgroup /app
ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}
USER 1001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
