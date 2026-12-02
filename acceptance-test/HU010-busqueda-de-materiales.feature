# language: en
# Fuente: §3.2, Tabla 21, p. 76, 77
# La Tabla 21 conserva la redacción por curso y la propuesta 'NUEVO'; se incluyen ambas.
@HU010 @sprint1
Feature: HU010 - Búsqueda de materiales

  @HU010-01
  Scenario: HU010-01 - Buscar por nombre y código de curso
    Given el catálogo contiene materiales disponibles asociados al curso de prueba
    When busca el curso por nombre y luego por código
    Then cada búsqueda muestra los materiales disponibles asociados al curso

  @HU010-02
  Scenario: HU010-02 - Encontrar coincidencias y priorizar la misma sede
    Given hay materiales disponibles en más de una sede que coinciden con la categoría o el punto de recojo buscado
    When realiza una consulta por categoría y otra por punto de recojo
    Then se muestran únicamente las coincidencias disponibles de cada consulta
    And en cada lista las coincidencias de la misma sede aparecen primero si las hay

  @HU010-03
  Scenario: HU010-03 - Obtener un mensaje al buscar sin resultados
    Given el estudiante está en el catálogo
    When busca un código de curso sin materiales disponibles
    Then aparece un mensaje que comunica la ausencia de resultados

  @HU010-04
  Scenario: HU010-04 - Ofrecer una solicitud automática desde el estado vacío
    Given el estudiante está en el catálogo
    When busca sin obtener materiales disponibles
    Then el estado vacío ofrece registrar una solicitud automática
