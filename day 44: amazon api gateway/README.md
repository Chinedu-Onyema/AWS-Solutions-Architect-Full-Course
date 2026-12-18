# Amazon API Gateway

## INTRODUCTION
Amazon API Gateway acts as a centralized front door for client traffic, from web browsers, mobile apps, third-party integrations, and IoT devices, routing requests to backend services such as AWS Lambda, EC2, ECS, databases, or HTTP endpoints while centralizing security and traffic management. It decouples clients from internal microservices and handles cross-cutting concerns before requests reach application code.

## KEY CAPABILITIES, API STYLES, AND HTTP OPERATIONS COVERED IN THIS MODULE INCLUDE:

1) Gateway Characteristics:

   Routing: Maps traffic by path (e.g., /api/v1/users/*), HTTP method, headers, or query parameters

   Authentication & Authorization: Validates identity (such as JWT signatures/expiry or OAuth token introspection) at the edge

   Rate Limiting: Controls traffic bursts and abuse via fixed window, sliding window, or token bucket policies

   Transformation: Reshapes headers, JSON payloads, protocol bridges, or aggregated BFF responses

   Load Balancing & Canary Releases: Distributes traffic across backends and supports weighted rollouts

   Caching: Serves repeat read responses from cache using URL, query, and header keys

   Observability: Emits structured logs, metrics, and traces for all API traffic

2) API Types:

   REST API: Request/response JSON APIs with full API Gateway features

   HTTP API: Lighter, lower-latency, cost-efficient request/response routing (commonly paired with Lambda)

   WebSocket API: Persistent bidirectional connections for real-time chat, notifications, and live feeds

   Private REST API: Accessible only inside a VPC for internal microservice-to-microservice calls

   GraphQL API: Single-endpoint flexible field selection to reduce over-fetching or under-fetching

3) Core HTTP Methods

   GET (read/fetch), POST (create), PUT (full replace), PATCH (partial update), DELETE (remove), HEAD (headers/metadata check), and OPTIONS (CORS preflight discovery)

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/Qepe150R18g
