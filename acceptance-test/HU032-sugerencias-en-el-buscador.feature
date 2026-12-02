# language: en
# Fuente: §3.2, Tabla 21, p. 83
@HU032 @sprint1
Feature: HU032 - Sugerencias en el buscador

  @HU032-01
  Scenario: HU032-01 - Sugerir términos y buscar al elegirlos
    Given el estudiante está en el buscador
    When escribe al menos dos caracteres de un curso, de una categoría y de un punto de recojo y selecciona una sugerencia de cada tipo
    Then se muestran sugerencias que corresponden al texto escrito
    And al elegirlas se ejecuta la búsqueda con el término seleccionado
