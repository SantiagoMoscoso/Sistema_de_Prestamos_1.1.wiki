# CrediFlow

**Aplicación móvil para solicitar, aprobar y pagar préstamos en cuotas.**

Proyecto final de *Desarrollo de Dispositivos Móviles 2*, Tecnología en Desarrollo de Software, Institución Universitaria Pascual Bravo.
Autor: Santiago Moscoso Rodríguez.

## Qué es

CrediFlow permite que un **cliente** solicite un préstamo desde su celular, que un **administrador** lo apruebe o lo rechace según reglas de negocio, y que el cliente vaya pagando las cuotas mientras consulta su saldo. Todo queda registrado en una base de datos y protegido con autenticación por token y control de roles.

## Arquitectura en una línea

App móvil (React Native + Expo) → API REST (Node.js + Express + TypeScript) → Base de datos (SQL Server).

| Parte | Tecnología | Repositorio |
|---|---|---|
| Frontend (app móvil) | React Native, Expo, TypeScript, React Navigation, Expo SecureStore | [Sistema_de_Prestamos_1.1](https://github.com/SantiagoMoscoso/Sistema_de_Prestamos_1.1) |
| Backend (API REST) | Node.js, Express, TypeScript, JWT, bcryptjs, mssql | [CrediFlow-API](https://github.com/SantiagoMoscoso/CrediFlow-API) |
| Base de datos | SQL Server (script en [extras/schema.sql](extras/schema.sql)) | incluida en el repo del backend |

## Índice de la documentación

1. [Contexto del problema](01-Contexto-del-Problema)
2. [API REST](02-API-REST)
3. [Diseño de pantallas](03-Diseno-de-Pantallas)
4. [Flujo de navegación](04-Flujo-de-Navegacion)
5. [Modelo de monetización](05-Modelo-de-Monetizacion)
6. [Estrategia de visibilidad](06-Estrategia-de-Visibilidad)
7. [Riesgos y mitigaciones](07-Riesgos-y-Mitigaciones)
8. [Estudio de mercado y soluciones similares](08-Estudio-de-Mercado)
9. [Diferenciadores](09-Diferenciadores)
10. [Roadmap](10-Roadmap)
11. [Guía de instalación y ejecución](11-Guia-de-Instalacion)
12. [Diagramas](12-Diagramas)

## Estado del proyecto

Funcionalidades implementadas: registro e inicio de sesión, sesión persistente, solicitud de préstamo, aprobación o rechazo por un administrador con reglas evaluadas automáticamente, registro de pagos, cálculo del saldo pendiente e historial. Lo que queda para próximas versiones está en el [Roadmap](10-Roadmap).
