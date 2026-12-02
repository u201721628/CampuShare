# language: en
# Fuente: §3.2, Tabla 21, p. 82
@HU030 @sprint1
Feature: HU030 - Indicador de cercanía

  @HU030-01
  Scenario: HU030-01 - Distinguir las tres clases de cercanía
    Given hay materiales disponibles en la misma sede, en una cercana y en una lejana
    When el estudiante consulta sus resultados según su sede
    Then cada tarjeta usa el color correspondiente a la cercanía
    And las tres clases tienen una etiqueta de texto
