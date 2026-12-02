# language: en
# Fuente: §3.2, Tabla 21, p. 75
@HU007 @sprint1
Feature: HU007 - Selección de modalidad de publicación

  @HU007-01
  Scenario: HU007-01 - Publicar para préstamo
    Given el estudiante está creando una publicación con foto y curso
    When elige Préstamo, indica el plazo máximo y publica
    Then se muestra el campo de plazo máximo
    And el catálogo etiqueta la publicación como Préstamo

  @HU007-02
  Scenario: HU007-02 - Publicar para donación
    Given el estudiante está creando una publicación con foto y curso
    When elige Donación y publica
    Then la modalidad se puede completar sin plazo de préstamo ni material a cambio
    And el catálogo etiqueta la publicación como Donación

  @HU007-03
  Scenario: HU007-03 - Publicar para intercambio
    Given el estudiante está creando una publicación con foto y curso
    When elige Intercambio, indica el material deseado a cambio y publica
    Then se muestra el campo para el material a cambio
    And el catálogo etiqueta la publicación como Intercambio
