Feature: US17 Confirmar o marcar asistencia a un concierto
Como fan
quiero poder marcar un concierto como “Marcar asistencia”
para llevar un seguimiento de los conciertos que planeo asistir.

Scenario Outline: Confirmar asistencia a un evento

Given el <fan> visualiza los detalles del concierto <concierto>.
When haga clic en el botón “Confirmar asistencia”
Then el concierto se agregará a su “GigList”
And el botón cambiará a “Cancelar asistencia”.

Examples:
| fan | concierto |
| Ariana Lizarbe | Rock Night |

Scenario Outline: Cancelar asistencia

Given el <fan> ya confirmó su asistencia al concierto <concierto>.
When haga clic en el botón “Cancelar asistencia”
Then el concierto se eliminará de su lista de eventos futuros
And volverá a estar disponible para confirmar.

Examples:
| fan | concierto |
| Ariana Lizarbe | Rock Night |
