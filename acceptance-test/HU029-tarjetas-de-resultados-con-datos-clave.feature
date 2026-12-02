# language: en
# Fuente: §3.2, Tabla 21, p. 82
@HU029 @sprint1
Feature: HU029 - Tarjetas de resultados con datos clave

  @HU029-01
  Scenario: HU029-01 - Revisar la información y el punto de recojo
    Given el catálogo tiene resultados en la misma sede del estudiante y en otra sede
    When observa las tarjetas de resultados
    Then las tarjetas muestran foto, categoría, curso, punto de recojo y disponibilidad
    And se destaca el punto de recojo de la misma sede
