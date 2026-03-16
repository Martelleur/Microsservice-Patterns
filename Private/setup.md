# Setup

## Java

**Use WSL**
```bash
wsl -d Debian
```

**Set JAVA version 11**
```bash
sdk env
```

## Gradle

**Build and start prohram**
```
./gradlew buildContracts
./gradlew assemble
./gradlew :composeUp
```

**OBS!** May need to run `./gradlew :composeUp` twice or start application services when infrastructure servies is healthy

**Required env (OBS one time)**
```bash
cat >> set-env.sh << 'EOF'
export EVENTUATE_COMMON_VERSION=0.15.0.RELEASE
export EVENTUATE_MESSAGING_KAFKA_IMAGE_VERSION=0.15.0.RELEASE
export EVENTUATE_CDC_VERSION=0.13.0.RELEASE
export EVENTUATE_SAGA_VERSION=0.19.0.RELEASE
export EVENTUATE_JAVA_BASE_IMAGE_VERSION=BUILD-15
EOF
```

```bash
source set-env.sh
```


```bash
docker compose up -d \
  ftgo-consumer-service \
  ftgo-order-service \
  ftgo-kitchen-service \
  ftgo-restaurant-service \
  ftgo-accounting-service \
  ftgo-delivery-service
```

```
**What these Gradle commands are doing:**

`./gradlew` — the Gradle wrapper. Instead of using your system Gradle, it uses the exact version bundled with the repo (`gradle/wrapper/gradle-wrapper.properties`). This guarantees everyone building the project uses the same Gradle version regardless of what's installed locally.

`buildContracts` — a custom task defined in this repo. It generates Spring Cloud Contract stubs — essentially code that simulates how services expect to communicate with each other. Other services use these stubs in their tests to verify their messages match the expected format without needing the real service running.

`assemble` — a standard Gradle lifecycle task. It compiles all Java source code across every module in the multi-module project and packages each service into a runnable JAR file. It does **not** run tests — it's purely compile and package.

`composeUp` — another custom task, provided by the Gradle Docker Compose plugin. It reads `docker-compose.yml`, builds Docker images for each service (using the JARs that `assemble` produced), and starts all containers including infrastructure like MySQL, Kafka and ZooKeeper.

So the full sequence is:
```
buildContracts → generates stubs
assemble       → compiles code + produces JARs
composeUp      → builds Docker images + starts everything
```
