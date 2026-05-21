# Syntra System
Sistema Enterprise de Gestión de Incidentes, mantenimiento y mesa de ayuda.

Syntra es una plataforma web diseñada para centralizar la gestión de incidentes técnicos, solicitudes de soporte, mantenimiento y trazabilidad operativa dentro de empresas u organizaciones.

El objetivo principal del sistema es evitar la pérdida de incidencias en canales informales como correos, llamadas o mensajes, permitiendo un flujo profesional y estructurado de atención y seguimiento.

---

# Arquitectura General

El proyecto utiliza una arquitectura:

- Monorepo
- Monolito Modular
- Arquitectura por dominio/feature
- Capas internas por modulo

---

# Stack Tecnológico

## Frontend
- Next.js
- TypeScript
- TailwindCSS
- App Router

## Backend
- FastAPI
- Python
- SQLAlchemy
- PostgreSQL

## Infraestructura
- Docker
- Docker Compose

## Futuro
- Redis
- WebSockets
- Notificaciones en tiempo real
- Arquitectura de microservicios

---

# Ejecucion local

Frontend

```bash
cd frontend
pnpm dev
```

Backend

```bash
cd backend
uvicorn app.main:app --reload
```

---

# Docker

El proyecto esta preparado para Docker Compose

Proximamente

```bash
docker compose up
```