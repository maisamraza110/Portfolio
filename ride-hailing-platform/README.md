# Ride Hailing Platform

## Folder Structure
- `backend/` Spring Boot 3, Java 17, JWT, PostgreSQL, Redis GEO, WebSockets.
- `customer_app/` Flutter customer app using Riverpod + clean-layered modules.
- `driver_app/` Flutter driver app with background location service abstraction.
- `admin-portal/` Next.js + TypeScript admin panel with JWT auth context.
- `infra/` Docker Compose for backend + postgres + redis.

## Core API Endpoints
- `POST /api/auth/register/customer`
- `POST /api/auth/login`
- `POST /api/rides`
- `PUT /api/rides/{rideId}/status/{status}`
- `GET /actuator/health`

## AWS readiness
- Containerized backend can be deployed to ECS/EKS.
- PostgreSQL can map to Amazon RDS.
- Redis can map to ElastiCache.
- WebSocket endpoint supports load-balanced sticky sessions.
