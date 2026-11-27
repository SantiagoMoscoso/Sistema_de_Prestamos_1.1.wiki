# 2. API REST

La especificación completa está en [extras/openapi.yaml](extras/openapi.yaml) (OpenAPI 3.0). Esta página es la guía de lectura rápida.

## Cómo ver la documentación interactiva

- **Swagger Editor:** abre https://editor.swagger.io, elige *File → Import file* y carga `openapi.yaml`.
- **Postman:** *Import → File* con `openapi.yaml`; crea una colección con los 9 endpoints.
- **Dentro del propio backend (opcional):** ver la sección [Swagger UI en el backend](#swagger-ui-en-el-backend-opcional).

## Información general

| Dato | Valor |
|---|---|
| URL base (desarrollo) | `http://localhost:3000` (desde el celular: la IP de tu PC en la red WiFi) |
| Formato | JSON |
| Autenticación | `Authorization: Bearer <token>` (JWT, vence a la hora) |
| Roles | `cliente`, `admin` |
| Formato de error | `{ "code": "BAD_REQUEST", "message": "..." }` |

## Endpoints

| # | Método y ruta | Acceso | Qué hace |
|---|---|---|---|
| 1 | `POST /users` | Público | Registra un cliente y devuelve usuario y token |
| 2 | `POST /login` | Público | Inicia sesión y devuelve usuario y token |
| 3 | `POST /loans` | Cliente autenticado | Solicita un préstamo (queda `pending`) |
| 4 | `POST /loans/:id/payments` | Dueño del préstamo | Registra un pago |
| 5 | `GET /users/:id/loans` | El propio usuario o admin | Historial con saldo pendiente |
| 6 | `GET /loans/pending` | Admin | Lista solicitudes con el resultado de las reglas |
| 7 | `PATCH /loans/:id/approve` | Admin | Aprueba si cumple las reglas |
| 8 | `PATCH /loans/:id/reject` | Admin | Rechaza una solicitud pendiente |
| 9 | `PATCH /loans/:id/mora` | Admin | Marca un préstamo aprobado como en mora |

## Códigos de respuesta

| Código | Cuándo |
|---|---|
| 200 / 201 | Operación correcta / recurso creado |
| 400 | Datos faltantes o inválidos, o una regla de negocio no se cumple |
| 401 | Falta el token, es inválido o venció |
| 403 | El rol o el usuario del token no tiene permiso |
| 404 | El recurso no existe (o no pertenece al usuario) |
| 409 | Conflicto: correo repetido, préstamo en mora, estado que no corresponde |
| 500 | Error interno |

## Ejemplos

### 1. Registrar usuario

```http
POST /users
Content-Type: application/json

{ "name": "Ana", "lastName": "Gómez", "email": "ana@test.com", "password": "1234" }
```

```json
// 201
{
  "user": { "Id": 1, "Name": "Ana", "LastName": "Gómez", "Email": "ana@test.com", "Role": "cliente" },
  "token": "eyJhbGciOiJIUzI1NiIs..."
}
```

### 2. Iniciar sesión

```http
POST /login
Content-Type: application/json

{ "email": "ana@test.com", "password": "1234" }
```

La respuesta tiene el mismo formato que el registro. Con una contraseña incorrecta devuelve `401`.

### 3. Solicitar préstamo

```http
POST /loans
Authorization: Bearer <token>
Content-Type: application/json

{ "amount": 1000000, "installments": 10 }
```

```json
// 201
{ "Id": 3, "UserId": 1, "Amount": 1000000, "Installments": 10,
  "InstallmentValue": 100000, "Status": "pending", "CreatedAt": "2026-11-17T15:04:05.000Z" }
```

El `userId` no se envía: el servidor lo toma del token, así nadie puede pedir un préstamo a nombre de otro.

### 4. Registrar pago

```http
POST /loans/3/payments
Authorization: Bearer <token>
Content-Type: application/json

{ "amount": 300000 }
```

Devuelve `400` si el pago supera el saldo o si el préstamo no está aprobado, y `404` si el préstamo es de otro usuario.

### 5. Historial con saldo

```http
GET /users/1/loans
Authorization: Bearer <token>
```

```json
// 200
[
  { "Id": 3, "UserId": 1, "Amount": 1000000, "Installments": 10, "InstallmentValue": 100000,
    "Status": "approved", "CreatedAt": "2026-11-17T15:04:05.000Z",
    "totalPaid": 300000, "balance": 700000 }
]
```

### 6. Solicitudes pendientes (admin)

```http
GET /loans/pending
Authorization: Bearer <token_admin>
```

```json
// 200
[
  { "Id": 4, "UserId": 2, "Amount": 3000000, "Installments": 12, "InstallmentValue": 250000,
    "Status": "pending", "CreatedAt": "2026-11-17T16:10:00.000Z",
    "Name": "Luis", "LastName": "Pérez", "Email": "luis@test.com",
    "rules": { "maxAmount": 1000000, "activeLoans": 0, "ok": false,
               "reasons": ["El monto supera el cupo del cliente (1000000)"] } }
]
```

### 7, 8 y 9. Decisiones del administrador

```http
PATCH /loans/4/approve
Authorization: Bearer <token_admin>
```

```json
// 200
{ "message": "Préstamo aprobado" }
```

Si la solicitud no cumple las reglas, `approve` responde `400` con el motivo. `reject` y `mora` funcionan igual, cambiando el estado solo si el préstamo está en el estado de origen esperado (`pending` y `approved` respectivamente).

## Seguridad de la API

- Las contraseñas se guardan con **bcrypt** (10 rondas); la API nunca las devuelve.
- El **token** lleva el id y el rol del usuario, y está firmado con `JWT_SECRET`. Vence a la hora.
- El rol se valida **en el servidor** con un middleware (`requireRole`). La app oculta pantallas, pero la protección real está en la API.
- Cada consulta usa **parámetros** (`.input(...)`), lo que previene la inyección SQL.
- El dueño de un préstamo se toma del token, no de lo que envía el cliente.

## Swagger UI en el backend (opcional)

Para servir esta documentación en `http://localhost:3000/docs`:

```bash
npm install swagger-ui-express yamljs
npm install -D @types/swagger-ui-express @types/yamljs
```

Copia `openapi.yaml` a la raíz de `CrediFlow-API` y en `src/index.ts` agrega:

```typescript
import swaggerUi from "swagger-ui-express";
import YAML from "yamljs";

const openapiDoc = YAML.load("./openapi.yaml");
app.use("/docs", swaggerUi.serve, swaggerUi.setup(openapiDoc));
```
