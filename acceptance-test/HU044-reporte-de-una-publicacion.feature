# language: en
# Fuente: §3.2, Tabla 21, p. 86
@HU044 @sprint1
Feature: HU044 - Reporte de una publicación

  @HU044-01
  Scenario: HU044-01 - Reportar la publicación seleccionada
    Given el estudiante abre la ficha de una publicación de prueba
    When elige Reportar publicación, selecciona el motivo y confirma
    Then la publicación seleccionada queda marcada para revisión
    And se confirma al estudiante que el equipo la revisará

  @HU044-02
  Scenario: HU044-02 - Recibir el reporte en moderación
    Given se ha enviado el reporte de una publicación ficticia
    When el equipo de moderación consulta su bandeja
    Then la publicación reportada está disponible para revisión
