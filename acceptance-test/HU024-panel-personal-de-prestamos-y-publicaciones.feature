# language: en
# Fuente: §3.2, Tabla 21, p. 80, 81
@HU024 @sprint1
Feature: HU024 - Panel personal de préstamos y publicaciones

  @HU024-01
  Scenario: HU024-01 - Consultar actividad y totales de préstamo
    Given el estudiante tiene publicaciones y préstamos de prueba
    When consulta Mis préstamos y Mis publicaciones
    Then puede consultar publicaciones, préstamos activos e historial
    And ve los totales de materiales prestados y recibidos

  @HU024-02
  Scenario: HU024-02 - Mostrar la actividad en el panel personal
    Given el estudiante tiene una publicación y préstamos de prueba
    When abre el panel de su actividad
    Then el panel da acceso a sus publicaciones junto a sus préstamos activos e historial
