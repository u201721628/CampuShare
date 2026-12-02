# language: en
# Fuente: §3.2, Tabla 21, p. 85
@HU040 @sprint1
Feature: HU040 - Lista de conversaciones y mensajes no leídos

  @HU040-01
  Scenario: HU040-01 - Ordenar los hilos e identificar no leídos
    Given hay conversaciones con mensajes recientes y mensajes no leídos
    When el estudiante abre la lista de conversaciones
    Then la lista está ordenada por el mensaje más reciente
    And las conversaciones con mensajes sin leer están marcadas

  @HU040-02
  Scenario: HU040-02 - Ofrecer acceso al catálogo cuando no hay conversaciones
    Given el estudiante de prueba no tiene conversaciones
    When abre la lista de conversaciones
    Then se muestra un acceso a Buscar material
