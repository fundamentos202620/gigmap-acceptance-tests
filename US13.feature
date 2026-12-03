Feature: US13 Ver información detallada del concierto
Como fan
quiero ver la información completa de un concierto
para decidir si asistir.

Scenario Outline: Acceso a los detalles del concierto

Given el <fan> se encuentra en la vista de <lista_conciertos>.
When seleccione el concierto <concierto>
Then el sistema mostrará el nombre, la ubicación, la fecha, la imagen y la descripción de <concierto>.

Examples:
| fan | lista_conciertos | concierto |
| Diego Ramos | conciertos disponibles | Rock Night |

Scenario Outline: Datos del artista no disponibles

Given el <fan> se encuentra en la vista de <lista_conciertos>.
And los datos del artista no están disponibles temporalmente.
When seleccione el concierto <concierto>
Then el sistema mostrará la información de <concierto> sin los datos del artista.

Examples:
| fan | lista_conciertos | concierto |
| Diego Ramos | conciertos disponibles | Rock Night |
