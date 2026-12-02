# language: en
# Fuente: §3.2, Tabla 21, p. 80
@HU023 @sprint1
Feature: HU023 - Reporte de usuario por incumplimiento

  @HU023-01
  Scenario: HU023-01 - Registrar la incidencia del usuario reportado
    Given ocurrió un incumplimiento en un trato ficticio y el estudiante abrió el perfil de la contraparte
    When selecciona Reportar usuario desde el perfil de su contraparte, elige el motivo y envía el detalle
    Then el historial del usuario reportado refleja la incidencia

  @HU023-02
  Scenario: HU023-02 - Dar seguimiento al reporte en moderación
    Given se ha enviado un reporte de incumplimiento sobre un usuario de prueba
    When el equipo de moderación recibe el caso
    Then el reporte se atiende en menos de 24 horas
