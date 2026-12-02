# language: en
# Fuente: §3.2, Tabla 21, p. 77
@HU011 @sprint1
Feature: HU011 - Filtros de catálogo

  @HU011-01
  Scenario: HU011-01 - Aplicar filtros combinados
    Given el estudiante visualiza resultados y mantiene activo Solo disponibles
    When filtra por facultad y tipo de material
    Then la lista contiene solo materiales disponibles que cumplen ambos filtros
    And el total mostrado coincide con el número de resultados
