# 12. Diagramas

Todos los diagramas están escritos en [Mermaid](https://mermaid.js.org/), que GitHub dibuja directamente desde el Markdown, y corresponden al sistema implementado.

1. [Casos de uso](#1-diagrama-de-casos-de-uso)
2. [Secuencia](#2-diagramas-de-secuencia)
3. [Entidad-Relación](#3-diagrama-entidad-relación)
4. [Componentes](#4-diagrama-de-componentes)
5. [Estados del préstamo](#5-estados-de-un-préstamo-complemento)

---

## 1. Diagrama de casos de uso

Mermaid no tiene un tipo propio para casos de uso, así que se dibuja con nodos: los actores a los lados y los casos de uso (óvalos) dentro de la frontera del sistema.

```mermaid
flowchart LR
    CL["Cliente"]
    AD["Administrador"]

    subgraph SIS["Sistema CrediFlow"]
        direction TB
        UC1(["Registrarse"])
        UC2(["Iniciar sesión"])
        UC3(["Cerrar sesión"])
        UC4(["Solicitar préstamo"])
        UC5(["Consultar historial y saldo"])
        UC6(["Registrar pago"])
        UC7(["Ver solicitudes pendientes"])
        UC8(["Aprobar solicitud"])
        UC9(["Rechazar solicitud"])
        UC10(["Evaluar reglas de aprobación"])
        UC11(["Marcar préstamo en mora (solo API)"])
        UC12(["Validar token y rol"])
    end

    CL --- UC1
    CL --- UC2
    CL --- UC3
    CL --- UC4
    CL --- UC5
    CL --- UC6

    AD --- UC2
    AD --- UC3
    AD --- UC7
    AD --- UC8
    AD --- UC9
    AD --- UC11

    UC8 -.->|"include"| UC10
    UC7 -.->|"include"| UC10
    UC4 -.->|"include"| UC12
    UC5 -.->|"include"| UC12
    UC6 -.->|"include"| UC12
    UC7 -.->|"include"| UC12
```

---

## 2. Diagramas de secuencia

### 2.1 Registro e inicio de sesión

```mermaid
sequenceDiagram
    autonumber
    actor U as Usuario
    participant APP as App móvil
    participant SS as SecureStore
    participant API as API Express
    participant DB as SQL Server

    U->>APP: Escribe correo y contraseña
    APP->>API: POST /login
    API->>DB: SELECT usuario WHERE Email
    DB-->>API: Fila con hash bcrypt y rol
    API->>API: bcrypt.compare(contraseña, hash)
    alt Credenciales correctas
        API->>API: generateToken(id, rol) con vigencia de 1 hora
        API-->>APP: 200 usuario y token
        APP->>SS: Guarda token y usuario
        APP-->>U: Navega a Home o al Panel según el rol
    else Credenciales incorrectas
        API-->>APP: 401 Correo o contraseña incorrectos
        APP-->>U: Muestra el error
    end
```

### 2.2 Ciclo del préstamo: solicitud, aprobación y pago

```mermaid
sequenceDiagram
    autonumber
    actor C as Cliente
    participant APP as App móvil
    participant API as API Express
    participant DB as SQL Server
    actor A as Administrador

    C->>APP: Ingresa monto y cuotas
    APP->>API: POST /loans con token
    API->>API: authenticate valida el token
    API->>DB: Verifica que no tenga préstamo en mora
    API->>DB: INSERT préstamo con estado pending
    API-->>APP: 201 préstamo pendiente
    APP-->>C: Solicitud enviada

    A->>APP: Abre el panel de administrador
    APP->>API: GET /loans/pending con token admin
    API->>API: requireRole admin
    API->>DB: Consulta pendientes y evalúa reglas
    API-->>APP: Solicitudes con resultado de las reglas
    A->>APP: Pulsa Aprobar
    APP->>API: PATCH /loans/:id/approve
    API->>DB: Reevalúa reglas y actualiza a approved
    API-->>APP: 200 Préstamo aprobado

    C->>APP: Abre Historial y registra un pago
    APP->>API: POST /loans/:id/payments con token
    API->>DB: Suma pagos previos y calcula el saldo
    alt El pago es menor o igual al saldo
        API->>DB: INSERT pago
        opt El saldo llega a cero
            API->>DB: UPDATE préstamo a paid
        end
        API-->>APP: 201 pago registrado
    else El pago supera el saldo
        API-->>APP: 400 El pago no puede ser mayor al saldo
    end
    APP-->>C: Muestra el resultado y el saldo actualizado
```

---

## 3. Diagrama Entidad-Relación

```mermaid
erDiagram
    USERS ||--o{ LOANS : "solicita"
    LOANS ||--o{ PAYMENTS : "recibe"

    USERS {
        int Id PK "IDENTITY"
        nvarchar Name
        nvarchar LastName
        nvarchar Email UK "UNIQUE"
        nvarchar Password "hash bcrypt"
        nvarchar Role "cliente o admin"
    }

    LOANS {
        int Id PK "IDENTITY"
        int UserId FK
        decimal Amount "12,2"
        int Installments
        decimal InstallmentValue "12,2"
        nvarchar Status "pending, approved, rejected, mora, paid"
        datetime CreatedAt
    }

    PAYMENTS {
        int Id PK "IDENTITY"
        int LoanId FK
        decimal Amount "12,2"
        datetime PaymentDate
    }
```

Un usuario puede tener muchos préstamos y un préstamo puede recibir muchos pagos. El **saldo pendiente no se guarda**: se calcula como `Amount` menos la suma de los `Payments` del préstamo.

---

## 4. Diagrama de componentes

```mermaid
flowchart TB
    subgraph APP["App móvil (React Native + Expo)"]
        direction TB
        NAV["Navegación<br/>AppNavigator"]
        SCR["Pantallas<br/>Login, Registro, Home, Loan, History, Admin"]
        CMP["Componentes<br/>LoanCard"]
        CTX["Context y hooks<br/>AuthContext, LoansContext, useAuth, useLoans"]
        SRV["Servicios<br/>apiService, sessionService"]
        UTL["Utilidades y estilos<br/>loanCalculations, theme"]
        SEC[("Expo SecureStore<br/>token y usuario")]

        NAV --> SCR
        SCR --> CMP
        SCR --> CTX
        SCR --> UTL
        CTX --> SRV
        SRV --> SEC
    end

    subgraph API["Backend (Node.js + Express + TypeScript)"]
        direction TB
        RT["Rutas<br/>userRoutes, loanRoutes, adminRoutes"]
        MW["Middlewares<br/>authenticate, requireRole"]
        CTL["Controladores<br/>user, loan, admin"]
        CFG["Configuración<br/>pool de conexiones, loanRules"]

        RT --> MW
        MW --> CTL
        CTL --> CFG
    end

    DB[("SQL Server<br/>Users, Loans, Payments")]

    SRV -->|"HTTP/JSON + JWT"| RT
    CFG -->|"mssql"| DB
```

---

## 5. Estados de un préstamo (complemento)

```mermaid
stateDiagram-v2
    [*] --> pending : El cliente solicita
    pending --> approved : El admin aprueba (cumple las reglas)
    pending --> rejected : El admin rechaza
    approved --> mora : El admin marca mora
    approved --> paid : El saldo llega a cero
    mora --> paid : El saldo llega a cero
    rejected --> [*]
    paid --> [*]
```
