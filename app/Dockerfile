FROM gradle:8.10.2-jdk17 AS build

   WORKDIR /app
   COPY . .
   RUN gradle clean bootJar --no-daemon 

   FROM eclipse-temurin:17-jre-alpine

   WORKDIR /app
   RUN addgroup -S appgroup && \
        adduser -S -u 1001 -G appgroup appuser
   COPY --from=build /app/build/libs/shoplite.jar app.jar
   USER 1001
   EXPOSE 8080
   ENTRYPOINT ["java", "-jar", "app.jar"]