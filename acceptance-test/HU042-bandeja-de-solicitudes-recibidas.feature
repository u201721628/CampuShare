# language: en
# Fuente: §3.2, Tabla 21, p. 85
@HU042 @sprint1
Feature: HU042 - Bandeja de solicitudes recibidas

  @HU042-01
  Scenario: HU042-01 - Consultar solicitudes y sus acciones
    Given el prestamista tiene publicaciones con solicitudes de prueba
    When abre las solicitudes recibidas
    Then cada solicitud identifica el material, el solicitante, la calificación y la fecha pedida
    And están disponibles las acciones para aceptar o rechazar
