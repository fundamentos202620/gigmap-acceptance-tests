Feature: US25 Confirmar o marcar asistencia a eventos asociados
Como usuario
quiero marcar mi asistencia a un evento asociado
para llevar un seguimiento de los eventos a los que planeo asistir.

Scenario Outline: Confirmar asistencia

Given el <usuario> visualiza el detalle de <evento>.
When confirme su asistencia
Then el sistema registrará al <usuario> como participante de <evento>.

Examples:
| usuario | evento |
| Diego Ramos | Previa en el parque |

Scenario Outline: Cancelar asistencia

Given el <usuario> confirmó su asistencia a <evento>.
When cancele su asistencia
Then el sistema retirará al <usuario> de los participantes de <evento>.

Examples:
| usuario | evento |
| Diego Ramos | Previa en el parque |

Scenario Outline: Evento inexistente

Given el <usuario> está autenticado.
And <evento> ya no existe.
When confirme su asistencia
Then el sistema indicará que el evento no fue encontrado.

Examples:
| usuario | evento |
| Diego Ramos | Previa en el parque |
