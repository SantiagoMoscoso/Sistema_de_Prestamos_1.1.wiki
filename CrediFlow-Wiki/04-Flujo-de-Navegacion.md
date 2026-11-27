# 4. Flujo principal de navegación

La app no decide con `navigation.navigate` a dónde ir después del login. El navegador (`AppNavigator`) mira **dos cosas**, la sesión y el rol, y solo registra las pantallas que le corresponden a cada caso. Cuando la sesión cambia (login, logout o token vencido), el navegador cambia de grupo automáticamente.

```mermaid
flowchart TD
    A(["Abrir la app"]) --> B{"¿Leyendo la sesión guardada?"}
    B -->|"Sí"| C["Pantalla de carga"]
    C --> D{"¿Hay sesión en SecureStore?"}
    B -->|"No"| D
    D -->|"No"| E["Login"]
    E <-->|"Enlace"| F["Registro"]
    E -->|"Credenciales correctas"| G{"¿Qué rol tiene?"}
    F -->|"Cuenta creada"| G
    D -->|"Sí"| G
    G -->|"cliente"| H["Home"]
    G -->|"admin"| P["Panel de administrador"]
    H --> I["Solicitar préstamo"]
    H --> J["Historial"]
    I -->|"Solicitud enviada"| H
    J -->|"Registrar pago"| J
    P -->|"Aprobar o rechazar"| P
    H -->|"Cerrar sesión"| E
    P -->|"Cerrar sesión"| E
    J -.->|"Token vencido (401)"| E
    P -.->|"Token vencido (401)"| E
```

## Grupos de pantallas

| Condición | Pantallas disponibles |
|---|---|
| Sin sesión | Login, Registro |
| Sesión con rol `cliente` | Home, Solicitar préstamo, Historial |
| Sesión con rol `admin` | Panel de administrador |

## Qué pasa al cerrar y reabrir la app

1. El token y los datos del usuario están guardados en **Expo SecureStore**, que los cifra con el almacén seguro del sistema.
2. Al arrancar, `AuthContext` los lee. Mientras tanto se muestra un indicador de carga.
3. Si hay sesión, el usuario entra directo a su pantalla según el rol. Si no, ve el Login.
4. Si el token venció, la primera petición recibe `401`, la app borra la sesión y vuelve al Login.
