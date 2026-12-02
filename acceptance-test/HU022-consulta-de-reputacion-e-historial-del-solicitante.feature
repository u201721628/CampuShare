# language: en
# Fuente: §3.2, Tabla 21, p. 80
# Verificación complementaria basada en §3.4, p. 98. La descripción del criterio en §3.2, p. 80, repite el resultado de reporte de HU023. La prueba de consulta no sustituye ese criterio.
@HU022 @sprint1 @consulta_documentada
Feature: HU022 - Consulta de reputación e historial del solicitante

  @HU022-01
  Scenario: HU022-01 - Consultar los datos de reputación del solicitante
    Given el prestamista consulta una solicitud recibida
    When abre el perfil del solicitante
    Then puede consultar su calificación, número de tratos, devoluciones a tiempo e historial de incidencias
