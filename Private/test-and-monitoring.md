# Test and Monitoring

This repo has no frontend. It's a pure backend learning project. The book it's based on focuses entirely on backend patterns. There are three ways to test and monitor it:

---

**1. Swagger UI — test the APIs manually**

Each service exposes its own Swagger UI. Open these in your browser once everything is running:

| Service | URL |
|---|---|
| Consumer Service | http://localhost:8081/swagger-ui/index.html |
| Order Service | http://localhost:8082/swagger-ui/index.html |
| Kitchen Service | http://localhost:8083/swagger-ui/index.html |
| Restaurant Service | http://localhost:8084/swagger-ui/index.html |
| Accounting Service | http://localhost:8085/swagger-ui/index.html |
| Delivery Service | http://localhost:8089/swagger-ui/index.html |

This is how you trigger sagas — create a consumer, create a restaurant, place an order.

---

**2. Zipkin — watch requests flow across services**

Already included in the stack at http://localhost:9411

When you place an order, Zipkin captures the full trace — you can see every service that was involved, in what order, and how long each step took. This is the best way to *see* the saga executing.

---

**3. Kafka GUI (Kowl) — watch messages on the broker**

Also already in the stack at http://localhost:9088

This shows you every Kafka topic and the actual messages flowing between services in real time. When you place an order you can watch the saga commands and events appear on the topics as they happen.

---

**The recommended flow for your first test:**

```
Swagger (trigger) → Zipkin (trace the saga) → Kafka GUI (see the messages)
```

That combination gives you a complete picture of what's happening without needing any frontend at all.