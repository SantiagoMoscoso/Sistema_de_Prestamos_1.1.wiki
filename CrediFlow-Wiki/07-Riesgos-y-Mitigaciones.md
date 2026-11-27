# 7. Riesgos y mitigaciones

Probabilidad e impacto en escala Baja, Media o Alta. La última columna indica si la mitigación ya está en el sistema.

| # | Riesgo | Prob. | Impacto | Mitigación | Estado |
|---|---|---|---|---|---|
| R1 | **Robo de contraseñas si se filtra la base de datos** | Media | Alta | Las contraseñas se guardan como hash bcrypt con sal propia; no se pueden revertir ni se devuelven en la API | Implementado |
| R2 | **Robo o reutilización de un token de sesión** | Media | Alta | El token vence a la hora, se guarda en Expo SecureStore (cifrado) y no en almacenamiento plano; al vencer, la app cierra la sesión sola | Implementado |
| R3 | **Acceso a datos de otros usuarios** (cambiar un id en la URL) | Alta | Alta | El dueño de cada recurso se toma del token, no de la petición; el historial de otro usuario responde 403 y un pago a préstamo ajeno responde 404 | Implementado |
| R4 | **Un cliente intenta usar funciones de administrador** | Media | Alta | El rol se valida en el servidor con un middleware, independiente de lo que muestre la app | Implementado |
| R5 | **Inyección SQL** | Media | Alta | Todas las consultas usan parámetros tipados en vez de armar texto | Implementado |
| R6 | **Sobreendeudamiento del cliente** | Media | Alta | Cupo según historial, máximo 2 préstamos activos, tope de 60 cuotas y bloqueo de nuevos préstamos si hay mora | Implementado |
| R7 | **Errores de cálculo con dinero** | Baja | Alta | Montos como `DECIMAL(12,2)` en la base y tolerancia de 0,01 al cerrar un préstamo; el saldo se calcula en el servidor | Implementado |
| R8 | **Secretos expuestos en el repositorio** | Media | Alta | El `.env` está en `.gitignore`, se publica un `.env.example` sin valores reales, y si un secreto llega al historial se rota | Implementado |
| R9 | **Caída del servidor o de la base de datos** | Media | Media | La app muestra "No se pudo conectar con el servidor" en vez de fallar; para producción, desplegar en la nube con monitoreo y copias de seguridad | Parcial |
| R10 | **Tráfico sin cifrar en producción** | Alta (si se despliega sin HTTPS) | Alta | Desplegar siempre detrás de HTTPS; hoy solo se usa en red local de desarrollo | Pendiente |
| R11 | **Suplantación de identidad al registrarse** | Media | Alta | Verificación de identidad y correo (Roadmap) | Pendiente |
| R12 | **Incumplimiento de normas de datos personales y financieras** | Media | Alta | Recoger solo los datos necesarios, pedir autorización de tratamiento y, para operar con dinero real, cumplir la regulación del sector financiero (Superintendencia Financiera y la Ley 1581 de 2012 de protección de datos) | Pendiente |
| R13 | **Mora que nadie detecta** | Alta | Media | Hoy el administrador la marca; con fechas de vencimiento el sistema la detectaría solo (Roadmap) | Parcial |
| R14 | **Adopción baja por desconfianza en lo digital** | Media | Media | Interfaz simple, mensajes claros, estados con colores y acompañamiento a las entidades piloto | Parcial |
| R15 | **Contraseñas débiles** | Alta | Media | Reglas de fortaleza y validación de correo en el servidor (Roadmap) | Pendiente |

## Prioridades antes de salir a producción

1. R10: HTTPS.
2. R12: revisión legal y autorización de tratamiento de datos.
3. R11 y R15: verificación de identidad y reglas de contraseña.
4. R13: fechas de vencimiento y mora automática.
