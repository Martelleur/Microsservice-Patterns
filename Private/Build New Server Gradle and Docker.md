# Build New Server Gradle and Docker

```bash
# Step 1 - build the jar with your new springdoc dependency
./gradlew :ftgo-api-gateway:assemble

# Step 2 - rebuild the Docker image with the new jar
docker compose build --no-cache ftgo-api-gateway

# Step 3 - restart the container
docker compose up -d ftgo-api-gateway
```