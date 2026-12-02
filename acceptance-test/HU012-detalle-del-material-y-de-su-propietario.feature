# language: en
# Fuente: §3.2, Tabla 21, p. 77
@HU012 @sprint1
Feature: HU012 - Detalle del material y de su propietario

  @HU012-01
  Scenario: HU012-01 - Consultar la ficha y la reputación del propietario
    Given el estudiante selecciona un material de los resultados de búsqueda
    When abre la ficha del material y consulta el historial del propietario desde ella
    Then se ven fotos, estado, modalidad, curso y disponibilidad
    And se ven el distintivo de verificación, calificación e historial del propietario
