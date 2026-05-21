# Syntra Backend

Backend principal del sistema Syntra.

Desarrollado con:
- FastAPI
- Python
- PostgreSQL
- SQLAlchemy

---

# Objetivo del Backend

El backend de Syntra está diseñado para gestionar:

- autenticación y autorización
- tickets e incidencias
- asignaciones de técnicos
- métricas SLA
- auditoría y trazabilidad
- mantenimiento de activos
- notificaciones automáticas

La arquitectura busca ser:
- modular
- mantenible
- escalable
- desacoplada
- preparada para crecimiento enterprise

---

# Arquitectura Utilizada

El proyecto utiliza una arquitectura:

- Modular Monolith
- Organización por dominios/features
- Capas internas por módulo

Esto significa que cada dominio contiene su propia lógica y responsabilidades internas.

---

## Explicacion de carpetas

# app/

COntiene toda la aplicacion principal

---

# core/

Contiene configuraciones globales del sistema

Ejemplos:

- conexión a base de datos
- configuración de seguridad
- variables de entorno
- utilidades globales
- JWT
- middlewares

---
# auth/

Módulo encargado de:

- login
- autenticación JWT
- autorización
- control de roles
- permisos

---
# tickets/

Core principal del sistema

- creación de tickets
- estados
- prioridades
- asignaciones
- comentarios
- historial de cambios

---

# assets/

Gestion de activos o recursos fisicos

- laptops
- servidores
- impresoras
- equipos

---

# maintenance/

Modulo orientado al mantenimiento tecnico y operativo

- mantenimientos preventivos
- mantenimientos correctivos
- programación de revisiones

---

# notifications/

Sistema de notificaciones

- correos
- alertas
- eventos
- futuras notificaciones realtime

---

# sla/

Control de metricas SLA

- tiempo de respuesta
- tiempo de resolución
- tickets vencidos
- métricas operativas

---

# reports

Generacion de reportes

- reportes
- estadísticas
- dashboards
- exportaciones futuras

---

# audit/

Registro y trazabilidad del sistema

- cambios de estado
- asignaciones
- acciones importantes
- historial operativo

---

# Variables de entorno

DATABASE_URL=
JWT_SECRET=
JWT_ALGORITHM=
ACCESS_TOKEN_EXPIRE_MINUTES=

---

## Ejecucion Local

---

# Instalar dependencias

```bash
uv sync
```

---

# Ejecutcar Servidor

```bash
uvicorn app.main:app --reload
```

---

# Swagger

FastAPI genera la documentacion automatica, mas facil xd

```bash
http://localhost:8000/docs
```

