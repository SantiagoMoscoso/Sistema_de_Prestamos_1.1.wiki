# 10. Roadmap y mejoras futuras

## Versión actual (1.0)

- [x] Registro, inicio de sesión y sesión persistente
- [x] Contraseñas con hash bcrypt
- [x] Autenticación con JWT y control de roles (cliente y administrador)
- [x] Solicitud de préstamo con validaciones y valor de cuota en vivo
- [x] Aprobación o rechazo por el administrador, con reglas evaluadas automáticamente
- [x] Registro de pagos y cálculo del saldo pendiente
- [x] Historial de préstamos con estados
- [x] API REST de 9 endpoints documentada en OpenAPI
- [x] Base de datos SQL Server con usuarios, préstamos y pagos
- [ ] Análisis de calidad de código con Sonar o herramienta similar (planificado antes de la entrega)

## Siguiente versión (1.1): completar el producto

| Mejora | Por qué |
|---|---|
| **Intereses y tabla de amortización** | Hoy la cuota es monto dividido entre cuotas; un préstamo real tiene tasa |
| **Fecha de vencimiento por cuota y mora automática** | Hoy el administrador marca la mora a mano; el sistema debería detectarla solo |
| **Botón "Marcar mora" en el panel de administrador** | El endpoint ya existe, falta la pantalla |
| **Listado de préstamos aprobados y en mora para el administrador** | Para dar seguimiento a la cartera, no solo a las solicitudes |
| **Validación de correo y fortaleza de contraseña en el servidor** | Hoy solo se exige que los campos no estén vacíos |
| **Recuperación de contraseña** | Hoy una contraseña olvidada no tiene solución |
| **Paginación del historial** | Para usuarios con muchos préstamos |
| **Pruebas automáticas y análisis con Sonar integrados en CI** | Calidad sostenida en cada cambio |

## Versión 2.0: llevarlo a producción

| Mejora | Por qué |
|---|---|
| **Despliegue en la nube con HTTPS y copias de seguridad** | Hoy solo corre en red local |
| **Publicación en Google Play** | Llegar a usuarios reales |
| **Notificaciones push** | Recordar cuotas y avisar decisiones de aprobación |
| **Verificación de identidad** | Prevenir suplantaciones |
| **Pasarela de pagos** | Cobrar las cuotas dentro de la app, no solo registrarlas |
| **Reportes y exportación para el administrador** | Control de la cartera |

## Versión 3.0: crecer

| Mejora | Por qué |
|---|---|
| **Varias entidades en la misma plataforma** (multi-entidad) | Habilita el modelo de suscripción |
| **Reglas configurables desde el panel** | Sin tocar código |
| **Historial crediticio y puntaje propio** | Cupos que crecen según el comportamiento de pago |
| **Versión para iOS** | Ampliar el público |
