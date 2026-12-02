# language: en
# Fuente: §3.2, Tabla 21, p. 78
@HU015 @sprint1
Feature: HU015 - Respuesta a una solicitud de préstamo

  @HU015-01
  Scenario: HU015-01 - Aceptar tras consultar la reputación
    Given el prestamista tiene una solicitud recibida
    When revisa el perfil del solicitante y acepta la solicitud
    Then queda registrado el trato aceptado
    And el solicitante recibe la notificación de aceptación

  @HU015-02
  Scenario: HU015-02 - Rechazar tras consultar la reputación
    Given el prestamista tiene una solicitud recibida
    When revisa el perfil del solicitante y confirma el rechazo
    Then la solicitud deja de figurar como pendiente
    And el solicitante recibe la notificación de rechazo

  @HU015-03
  Scenario: HU015-03 - Registrar la decisión en la bandeja del prestamista
    Given el prestamista tiene solicitudes recibidas y puede consultar la reputación de los solicitantes
    When revisa la reputación y acepta una solicitud o confirma el rechazo de otra en dos ejecuciones independientes
    Then la aceptación crea un trato pendiente de entrega
    And el rechazo quita la solicitud de la bandeja de pendientes
