# language: en
# Fuente: §3.2, Tabla 21, p. 79
# El QR se conserva como variante que exige la historia. Su presencia web se evalúa por separado.
@HU018 @sprint1
Feature: HU018 - Confirmación de la entrega con QR o código

  @HU018-01
  Scenario: HU018-01 - Confirmar con el código numérico vigente
    Given las partes se encuentran en el punto acordado y cuentan con el código vigente del trato
    When se ingresa y confirma el código numérico
    Then el trato pasa a En préstamo
    And se registran la fecha y la hora de entrega y el plazo de devolución

  @HU018-02
  Scenario: HU018-02 - Rechazar un código incorrecto
    Given el trato tiene una entrega pendiente
    When se intenta confirmar con un código numérico incorrecto
    Then se rechaza la confirmación y se muestra el motivo
    And la entrega permanece pendiente

  @HU018-03
  Scenario: HU018-03 - Restablecer la confirmación con un nuevo código
    Given el código del trato es inválido o ya venció
    When se intenta confirmar y el prestamista busca generar un nuevo código
    Then se informa el motivo del rechazo
    And el prestamista puede generar un nuevo código sin perder el trato

  @HU018-04
  Scenario: HU018-04 - Confirmar la entrega escaneando el QR
    Given las partes se encuentran en el punto de entrega y el trato está pendiente
    When el prestamista muestra el QR y el prestatario lo escanea
    Then el trato pasa a En préstamo
    And se registran la fecha, la hora y el plazo de devolución
