# language: en
# Fuente: §3.2, Tabla 21, p. 87
@HU050 @sprint1
Feature: HU050 - Recomendaciones de seguridad

  @HU050-01
  Scenario: HU050-01 - Mostrar los consejos y permitir reportar
    Given la solicitud está aceptada y la entrega todavía no se realiza
    When el estudiante abre el trato
    Then ve recomendaciones sobre puntos seguros, verificación del código y protección de datos personales
    And puede abrir el formulario para reportar un problema desde el trato
