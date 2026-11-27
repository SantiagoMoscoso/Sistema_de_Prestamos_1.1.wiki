# 3. Diseño de pantallas

## Wireframes

![Wireframes de las 6 pantallas de CrediFlow](images/wireframes.png)

> Los wireframes usan la paleta, los textos y la distribución reales de la app. Si tu wiki no muestra la imagen, arrastra `images/wireframes.png` al editor de la página para subirla.

## Pantallas

| # | Pantalla | Rol | Propósito | Elementos principales |
|---|---|---|---|---|
| 1 | **Login** | Sin sesión | Entrar a la cuenta | Correo, contraseña, botón "Iniciar sesión", enlace a Registro, mensaje de error |
| 2 | **Registro** | Sin sesión | Crear una cuenta de cliente | Nombre, apellido, correo, contraseña, botón "Crear cuenta", enlace a Login |
| 3 | **Home** | Cliente | Punto de partida | Saludo con el nombre, accesos a "Solicitar préstamo" e "Historial", cerrar sesión |
| 4 | **Solicitar préstamo** | Cliente | Pedir un préstamo | Monto, número de cuotas (1 a 60), **valor por cuota en vivo**, botón de confirmar, mensajes de éxito o error |
| 5 | **Historial** | Cliente | Seguir sus préstamos y pagar | Tarjeta por préstamo con monto, **estado**, cuotas, saldo pendiente y campo para pagar (solo si está aprobado o en mora) |
| 6 | **Panel de administrador** | Administrador | Decidir las solicitudes | Tarjeta por solicitud con datos del cliente, **resultado de las reglas**, botones Aprobar (deshabilitado si no cumple) y Rechazar |

## Estados de un préstamo en pantalla

| Estado | Etiqueta | Color | ¿Se puede pagar? |
|---|---|---|---|
| `pending` | Pendiente | Dorado | No |
| `approved` | Al día | Verde | Sí |
| `mora` | En mora | Rojo | Sí |
| `paid` | Pagado | Gris | No |
| `rejected` | Rechazado | Gris | No |

## Decisiones de diseño

- **Feedback antes de confirmar:** en la pantalla de solicitud, el valor de cada cuota se calcula mientras el usuario escribe, para que sepa qué está pidiendo.
- **Estados siempre visibles:** cada préstamo muestra una etiqueta de color, para que el cliente no tenga que interpretar nada.
- **Reglas a la vista del administrador:** en vez de aprobar a ciegas, ve el motivo exacto por el que una solicitud no cumple, y el botón de aprobar se deshabilita.
- **Errores claros:** los mensajes salen del servidor (por ejemplo, "El pago no puede ser mayor al saldo pendiente") y se muestran en rojo junto al formulario.
- **Pantallas según rol:** el navegador solo registra las pantallas que le corresponden al usuario, por lo que un cliente no puede llegar al panel de administración.

## Sistema visual

| Elemento | Valor |
|---|---|
| Fondo | `#EFF3F1` (verde-salvia muy pálido) |
| Texto y botón principal | `#142433` (azul marino casi negro) |
| Acento / links / confirmar | `#2F6F5E` (verde profundo) |
| Detalle puntual | `#C9A227` (dorado apagado, línea bajo el logo y estado "Pendiente") |
| Texto secundario | `#5C6B64` |
| Error | `#B3261E` |
| Tipografía | Fuente del sistema, con jerarquía por peso y tamaño (título 30, subtítulo 20, texto 16, detalle 14) |
| Componentes | Tarjetas blancas con esquinas de 12 px, inputs de 8 px, botones de ancho completo |

Los valores viven en un único archivo (`src/styles/theme.ts`), por lo que cambiar la identidad visual es editar un solo lugar.

## Capturas de la app

Agrega aquí capturas reales tomadas con Expo Go, una por pantalla (arrástralas al editor del wiki):

| Login | Registro | Home |
|---|---|---|
| _captura_ | _captura_ | _captura_ |

| Solicitar préstamo | Historial | Panel de administrador |
|---|---|---|
| _captura_ | _captura_ | _captura_ |
