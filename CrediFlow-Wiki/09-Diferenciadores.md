# 9. Diferenciadores de la aplicación

| Diferenciador | En qué consiste | Por qué importa |
|---|---|---|
| **Aprobación con reglas visibles** | El administrador ve, junto a cada solicitud, si cumple el cupo y el máximo de préstamos activos, con el motivo exacto si no. El botón de aprobar se deshabilita, y el servidor vuelve a validarlo | Decisiones consistentes y explicables; el administrador no depende de su memoria |
| **Reglas configurables en un solo archivo** | Cupo por historial y máximo de préstamos activos viven en `loanRules.ts` | Cada entidad puede tener sus propios topes sin tocar la lógica |
| **Transparencia para el cliente** | Ve el valor de la cuota antes de confirmar, el estado de cada préstamo con colores y el saldo pendiente | Reduce la incertidumbre que hoy genera el crédito informal |
| **Seguridad desde el diseño** | Contraseñas con bcrypt, JWT con vencimiento, token en SecureStore, roles validados en el servidor y consultas parametrizadas | Proteger datos financieros no es opcional |
| **Sesión persistente y segura** | La app recuerda al usuario al reabrirse y cierra sola la sesión cuando el token vence | Comodidad sin sacrificar seguridad |
| **Arquitectura separada** | App móvil y API en repositorios independientes, con la base de datos documentada | Permite que varias apps o entidades usen el mismo backend |
| **API documentada** | Especificación OpenAPI con los 9 endpoints, lista para Swagger o Postman | Facilita la integración y las pruebas |
| **Enfoque en entidades pequeñas** | No compite como prestamista, sino como herramienta de gestión | Atiende un público que las grandes apps no cubren |

## Frente a las apps grandes

| | Apps de bancos y billeteras | CrediFlow |
|---|---|---|
| Quién presta | La propia entidad dueña de la app | Cualquier entidad que use la plataforma |
| Reglas de aprobación | Internas y no visibles | Visibles y configurables |
| Gestión de la cartera por la entidad | Sistemas internos propios | Panel de administrador incluido |
| Adaptable a una entidad pequeña | No | Sí |

Esta comparación describe el enfoque de la solución. CrediFlow es, hoy, un proyecto académico sin intereses ni desembolso real, y no tiene la escala ni los controles regulatorios de esas entidades.
