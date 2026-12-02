Feature: US24 Ver eventos asociados
Como usuario de GigMap
quiero ver los eventos relacionados en el perfil de un concierto
para conocer actividades cercanas en tiempo y lugar.

Scenario Outline: Ver eventos relacionados exitosamente

Given el <usuario> está autenticado.
And se encuentra en el perfil del concierto <concierto>.
When consulte el apartado de eventos relacionados
Then el sistema mostrará <evento> con su título, fecha y lugar.

Examples:
| usuario | concierto | evento |
| Diego Ramos | Rock Night | Previa en el parque |

Scenario Outline: Concierto sin eventos relacionados

Given el <usuario> está autenticado.
And el concierto <concierto> no tiene eventos relacionados.
When consulte el apartado de eventos relacionados
Then el sistema no mostrará eventos.

Examples:
| usuario | concierto |
| Diego Ramos | Rock Night |
