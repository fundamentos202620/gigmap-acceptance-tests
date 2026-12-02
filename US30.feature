Feature: US30 Ver información detallada del evento asociado
Como fan
quiero ver la información completa de un evento
para decidir si asistir.

Scenario Outline: Acceso a detalles del evento asociado

Given el <fan> selecciona <evento>.
When acceda a su ficha de detalle
Then el sistema mostrará la ubicación, la fecha y la descripción de <evento>.

Examples:
| fan | evento |
| Diego Ramos | Previa en el parque |
