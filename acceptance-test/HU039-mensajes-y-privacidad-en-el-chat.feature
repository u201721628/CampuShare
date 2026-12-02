# language: en
# Fuente: §3.2, Tabla 21, p. 84, 85
@HU039 @sprint1
Feature: HU039 - Mensajes y privacidad en el chat

  @HU039-01
  Scenario: HU039-01 - Mostrar la hora de envío del mensaje
    Given existe una conversación de prueba abierta
    When el estudiante envía un mensaje de coordinación sin datos personales
    Then el hilo muestra el mensaje y la hora de envío

  @HU039-02
  Scenario: HU039-02 - Mostrar el mensaje en ambos hilos
    Given ambas partes pueden abrir por separado la misma conversación de prueba
    When una parte envía un mensaje
    Then el mensaje y su hora se muestran en las dos sesiones

  @HU039-03
  Scenario: HU039-03 - Evitar que se comparta el teléfono en el chat
    Given existe un chat abierto con otra persona
    When el estudiante intenta enviar un número de teléfono ficticio en un mensaje
    Then el número no se muestra en el hilo ni se comparte con la contraparte
