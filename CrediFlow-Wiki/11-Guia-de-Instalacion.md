# 11. Guía de instalación y ejecución

## Requisitos

| Herramienta | Para qué |
|---|---|
| [Node.js](https://nodejs.org) (versión LTS) y npm | Ejecutar la API y la app |
| [Git](https://git-scm.com) | Clonar los repositorios |
| SQL Server (Express o Developer) y SQL Server Management Studio (SSMS) | Base de datos |
| Expo Go en el celular | Probar la app. Su versión debe coincidir con el SDK del proyecto |
| Celular y PC en la **misma red WiFi** | La app necesita llegar a la API |

## 1. Base de datos

1. Instala SQL Server con **autenticación mixta** y, de preferencia, la **instancia por defecto**.
2. En *SQL Server Configuration Manager*, habilita **TCP/IP** (puerto 1433) y reinicia el servicio.
3. Abre SSMS, conéctate (en `localhost`, marcando *Trust server certificate*) y ejecuta [`extras/schema.sql`](extras/schema.sql). Crea la base `CrediFlowDB`, las tres tablas y el usuario `crediflow_app`.

## 2. Backend (API)

```bash
git clone https://github.com/SantiagoMoscoso/CrediFlow-API.git
cd CrediFlow-API
npm install
npm install -D typescript@5.6.3 --save-exact
```

Crea el archivo `.env` a partir de [`extras/.env.example`](extras/.env.example) y completa los valores:

```
PORT=3000
DB_SERVER=localhost
DB_DATABASE=CrediFlowDB
DB_USER=crediflow_app
DB_PASSWORD=la_contraseña_del_script
JWT_SECRET=una_clave_larga_y_aleatoria
```

Genera el `JWT_SECRET` con:

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

Arranca el servidor:

```bash
npm run dev
```

Debes ver `Conectado a SQL Server` y `Servidor corriendo en http://localhost:3000`.

## 3. Crear el administrador

1. Registra un usuario normal desde la app, o con `POST /users`.
2. Promuévelo en SSMS:

```sql
USE CrediFlowDB;
UPDATE Users SET Role = 'admin' WHERE Email = 'admin@crediflow.com';
```

3. Ese usuario debe **cerrar sesión e iniciar de nuevo**, porque el rol viaja dentro del token.

## 4. App móvil

```bash
git clone https://github.com/SantiagoMoscoso/Sistema_de_Prestamos_1.1.git
cd Sistema_de_Prestamos_1.1
npm install
```

1. Averigua la IP de tu PC con `ipconfig` (Dirección IPv4 del adaptador WiFi).
2. Ponla en `src/services/apiConfig.ts`:

```typescript
export const API_URL = "http://192.168.1.45:3000"; // usa tu IP
```

3. Arranca la app y escanea el QR con Expo Go:

```bash
npx expo start
```

## 5. Probar el flujo

1. Registra un cliente y solicita un préstamo: queda **Pendiente**.
2. Inicia sesión como administrador y aprueba la solicitud.
3. Vuelve al cliente, abre el **Historial** y registra un pago.

## Solución de problemas

| Síntoma | Causa probable | Solución |
|---|---|---|
| `Failed to connect to localhost:1433` | TCP/IP deshabilitado en SQL Server | Habilítalo en Configuration Manager y reinicia el servicio |
| `Login failed for user ''` | El `.env` no se cargó o está incompleto | Revisa que el archivo se llame `.env` y tenga `DB_USER` y `DB_PASSWORD` |
| `ETIMEOUT` con instancia con nombre | El servicio SQL Server Browser está detenido | Inícialo, o usa la instancia por defecto |
| `Cannot read properties of undefined (reading 'fileExists')` | Se instaló una versión de TypeScript demasiado nueva | `npm install -D typescript@5.6.3 --save-exact` |
| "No se pudo conectar con el servidor" en la app | IP equivocada, firewall o redes distintas | Revisa `apiConfig.ts`, permite Node.js en el Firewall de Windows y usa la misma WiFi |
| "Project is incompatible with this version of Expo Go" | Expo Go y el proyecto usan SDK distintos | `npx expo install expo@latest` y luego `npx expo install --fix` |
| 401 "Token inválido o vencido" | La sesión venció (dura 1 hora) | Inicia sesión de nuevo |
| El admin ve el panel de cliente | Su token es anterior a la promoción | Cierra sesión y vuelve a entrar |
