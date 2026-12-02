# language: en
# Fuente: §3.2, Tabla 21, p. 84
@HU038 @sprint1
Feature: HU038 - Inicio de chat desde la ficha del material

  @HU038-01
  Scenario: HU038-01 - Crear una conversación vinculada al material
    Given el estudiante ve la ficha de un material disponible
    When selecciona la acción para escribir al propietario y envía un mensaje
    Then su lista de conversaciones muestra la conversación asociada a ese material

  @HU038-02
  Scenario: HU038-02 - Mostrar la conversación al propietario
    Given el estudiante inició una conversación desde una ficha de material
    When el propietario abre sus conversaciones desde su propia sesión
    Then la conversación asociada al material aparece en la lista del propietario
