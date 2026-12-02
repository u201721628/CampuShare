# language: en
# Fuente: §3.2, Tabla 21, p. 77, 78
@HU014 @sprint1
Feature: HU014 - Solicitud de préstamo

  @HU014-01
  Scenario: HU014-01 - Enviar solicitud con fecha de devolución
    Given una sesión de la demo muestra un material disponible para préstamo
    When el solicitante elige una fecha de devolución y envía la solicitud
    Then su bandeja registra el envío
    And el solicitante recibe una notificación cuando la contraparte simulada acepta

  @HU014-02
  Scenario: HU014-02 - Notificar cuando el propietario rechaza
    Given un solicitante ha enviado una solicitud y el propietario puede responder de forma independiente
    When el propietario rechaza la solicitud
    Then el solicitante recibe una notificación de rechazo

  @HU014-03
  Scenario: HU014-03 - Resolver la pérdida de disponibilidad al enviar
    Given el estudiante abrió el formulario de un material disponible y otro estudiante confirmó su entrega antes del envío
    When envía el formulario
    Then el sistema informa que el material dejó de estar disponible
    And ofrece registrar una solicitud automática o consultar materiales similares
