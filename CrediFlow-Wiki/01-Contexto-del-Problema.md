# 1. Contexto del problema

## El problema

En Colombia, muchas personas que necesitan un crédito pequeño no acceden fácilmente al sistema financiero formal y terminan recurriendo a prestamistas informales (el conocido "gota a gota"), donde las condiciones no son claras ni hay registro de lo que se debe y lo que se ha pagado. Por otro lado, entidades pequeñas como cooperativas, fondos de empleados o prestamistas independientes suelen llevar las solicitudes, las aprobaciones y los pagos en cuadernos u hojas de cálculo, sin trazabilidad ni reglas aplicadas de forma consistente.

El resultado para el cliente es incertidumbre sobre su saldo y sus cuotas. Para quien presta, es desorden, errores de cálculo y decisiones de aprobación que dependen de la memoria o del criterio del momento.

## La solución

CrediFlow digitaliza el ciclo completo en una aplicación móvil:

- El cliente solicita el préstamo indicando monto y número de cuotas, y ve el valor de cada cuota antes de confirmar.
- Un administrador revisa las solicitudes pendientes. El sistema le muestra si cada una **cumple o no las reglas** de aprobación y no le deja aprobar la que las incumple.
- El cliente paga por cuotas, y la app le muestra su **saldo pendiente** y el estado de cada préstamo.

## Usuario final

| Rol | Quién es | Qué necesita |
|---|---|---|
| **Cliente** | Persona natural que necesita financiar un gasto de bajo monto. Usa un celular Android y no tiene conocimientos técnicos. | Pedir un préstamo sin trámites presenciales, saber cuánto pagará por cuota y cuánto le falta. |
| **Administrador** | Analista o encargado de la entidad que presta. | Ver las solicitudes pendientes, decidir con reglas claras y tener registro de cada operación. |

## Caso de uso principal

**Solicitar un préstamo, obtener su aprobación y pagarlo en cuotas.**

1. El cliente se registra o inicia sesión.
2. Solicita un préstamo con monto y cuotas. Queda en estado *pendiente*.
3. El administrador ve la solicitud, con el resultado de las reglas, y la aprueba o la rechaza.
4. Si fue aprobada, el cliente registra pagos desde su historial.
5. Cuando el saldo llega a cero, el préstamo pasa a *pagado*.

## Reglas de negocio

| Regla | Dónde se aplica |
|---|---|
| El monto debe ser mayor a 0 | Al solicitar |
| Las cuotas deben estar entre 1 y 60 | Al solicitar |
| No se puede solicitar un préstamo si se tiene uno en mora | Al solicitar |
| Cupo máximo según historial: cliente nuevo hasta $1.000.000, cliente con un préstamo pagado hasta $5.000.000 | Al aprobar |
| Máximo 2 préstamos activos (aprobados o en mora) por cliente | Al aprobar |
| Un pago no puede superar el saldo pendiente | Al pagar |
| Solo se pagan préstamos aprobados o en mora | Al pagar |

Los topes están en un solo archivo del backend (`src/config/loanRules.ts`), así que se pueden ajustar sin tocar la lógica.

## Alcance final de esta versión

**Incluido**

- App móvil con 6 pantallas: Login, Registro, Home, Solicitar préstamo, Historial y Panel de administrador.
- Autenticación con JWT, sesión persistente y cierre automático si el token vence.
- Control de roles (cliente y administrador) aplicado en el servidor.
- Contraseñas guardadas como hash bcrypt.
- API REST con 9 endpoints documentados en OpenAPI.
- Base de datos relacional con usuarios, préstamos y pagos.

**Fuera de alcance (ver [Roadmap](10-Roadmap))**

- Intereses y tabla de amortización: en esta versión la cuota es el monto dividido entre el número de cuotas.
- Desembolso real de dinero y pasarela de pagos: el pago se registra, no se cobra.
- Fechas de vencimiento y mora automática: hoy el administrador puede marcar la mora desde la API.
- Notificaciones, recuperación de contraseña y verificación de identidad.
