Feature: US34 Crear evento asociado
Como usuario
quiero crear eventos asociados
para conocer a otras personas con mis gustos y asistir juntos a más conciertos.

Scenario Outline: Creación y publicación inmediata

Given el <usuario> accede al detalle del concierto <concierto>.
When registre los datos válidos de <evento>
Then el sistema creará <evento> y lo mostrará en el detalle de <concierto>.

Examples:
| usuario | concierto | evento |
| Diego Ramos | Rock Night | Previa en el parque |

Scenario Outline: Fecha pasada

Given el <usuario> accede al detalle del concierto <concierto>.
When registre <evento> con una fecha pasada
Then el sistema rechazará la creación.

Examples:
| usuario | concierto | evento |
| Diego Ramos | Rock Night | Previa en el parque |

Scenario Outline: Servicio de conciertos no disponible

Given el <usuario> accede al detalle del concierto <concierto>.
And el servicio de conciertos no está disponible temporalmente.
When registre los datos válidos de <evento>
Then el sistema indicará que el servicio no está disponible y no creará <evento>.

Examples:
| usuario | concierto | evento |
| Diego Ramos | Rock Night | Previa en el parque |
