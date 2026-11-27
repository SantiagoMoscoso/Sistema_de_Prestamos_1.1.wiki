# 5. Modelo de monetización

CrediFlow no presta dinero propio: es la **herramienta con la que una entidad pequeña gestiona sus préstamos**. Por eso el modelo de ingresos se piensa de cara a esa entidad (B2B), y no cobrando al cliente final.

## Fuentes de ingreso

| Fuente | Cómo funciona | Quién paga | Etapa |
|---|---|---|---|
| **Suscripción mensual por entidad** | Plan según la cantidad de préstamos activos que maneja la entidad | La entidad que presta | Principal |
| **Comisión por préstamo aprobado** | Un valor fijo o un porcentaje pequeño por cada préstamo que se aprueba en la plataforma | La entidad que presta | Complementaria |
| **Módulos premium** | Reportes de cartera, notificaciones de cobro, exportación de datos, reglas de aprobación personalizadas | La entidad que presta | Futura |
| **Servicios de implementación** | Configuración inicial, migración de la cartera que hoy está en hojas de cálculo, capacitación | La entidad que presta | Opcional |

El **cliente final no paga nada** por usar la app. Esto ayuda a la adopción, porque quien pide el préstamo no tiene una barrera adicional.

## Planes de ejemplo

> Valores ilustrativos para explicar el modelo. Habría que validarlos con entidades reales antes de fijarlos.

| Plan | Para quién | Préstamos activos | Incluye |
|---|---|---|---|
| **Básico** | Prestamista independiente | Hasta 100 | App cliente, panel de administrador, reglas por defecto |
| **Entidad** | Cooperativa o fondo pequeño | Hasta 1.000 | Todo lo anterior, reglas configurables y reportes |
| **A medida** | Entidad grande | Sin tope | Integraciones, soporte prioritario, instalación propia |

## Por qué este modelo y no otros

- **Intereses como ingreso propio:** exigiría operar como prestamista y cumplir la regulación financiera. Para un producto de software es más viable cobrar por la herramienta.
- **Publicidad:** una app que maneja datos financieros pierde confianza si muestra anuncios.
- **Cobro al cliente final:** frena la adopción, y el cliente ya paga el costo del préstamo a la entidad.

## Cómo se mediría si funciona

| Métrica | Qué dice |
|---|---|
| Entidades activas | Si el producto se adopta |
| Préstamos gestionados por entidad al mes | Si lo usan de verdad y no solo lo instalan |
| Tasa de cancelación mensual | Si la entidad se queda |
| Costo de conseguir cada entidad frente a lo que paga en un año | Si el negocio es sostenible |

## Nota sobre esta versión

La versión actual es un producto académico: **no incluye cobro, planes ni facturación**. Este modelo describe cómo se llevaría a producción; la arquitectura (API separada, roles y reglas configurables en un archivo) ya está pensada para que más de una entidad pueda usarla.
