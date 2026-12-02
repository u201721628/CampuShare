# language: en
# Fuente: §3.2, Tabla 21, p. 79, 80
@HU020 @sprint1
Feature: HU020 - Devolución del material e incidencias por daños

  @HU020-01
  Scenario: HU020-01 - Cerrar la devolución y restablecer la disponibilidad
    Given el prestatario entregó el material en el punto acordado y el préstamo está activo
    When se confirma la devolución en buen estado
    Then el trato sale de los préstamos activos e ingresa al historial
    And el material vuelve a estar disponible

  @HU020-02
  Scenario: HU020-02 - Confirmación y calificación de ambas partes
    Given existe un préstamo activo entre dos estudiantes de prueba
    When ambas partes confirman la devolución del material
    Then se completa el cierre con las dos confirmaciones
    And ambos pueden calificarse

  @HU020-03
  Scenario: HU020-03 - Registrar la incidencia de un material devuelto con daños
    Given el prestatario devolvió el material en el punto acordado
    When el prestamista declara el daño y adjunta una foto ficticia
    Then la incidencia queda registrada en el historial del trato

  @HU020-04
  Scenario: HU020-04 - Derivar a moderación la devolución con daños
    Given el prestamista ha documentado los daños con fotos ficticias
    When confirma la devolución con daños
    Then el equipo de moderación recibe la incidencia y sus fotos
