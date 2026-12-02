Feature: US10 Registrarse como fan
Como nuevo usuario
quiero registrarme como fan
para participar en la comunidad y explorar conciertos.

Scenario Outline: Registro exitoso como fan

Given el <usuario> desea crear una cuenta como fan.
And se encuentra en la vista de <registro>.
When ingrese su <email>, <contrasena>, <username>
And seleccione el tipo de usuario “Fan”
And haga clic en el botón “Siguiente”
Then el sistema registrará la cuenta con perfil de fan.

Examples:
| usuario | registro | email | contrasena | username |
| Ariana Lizarbe | formulario de registro | ariana.fan@example.com | Fan12345* | arianafan |

Scenario Outline: Email ya registrado

Given el <usuario> desea crear una cuenta como fan.
And ya existe una cuenta con el <email>.
When complete el formulario de registro con el <email>
And haga clic en el botón “Siguiente”
Then el sistema no creará la cuenta
And indicará que el email ya está registrado.

Examples:
| usuario | email |
| Ariana Lizarbe | ariana.fan@example.com |
