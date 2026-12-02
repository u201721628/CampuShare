# language: en
# Fuente: §3.2, Tabla 21, p. 78
@HU016 @sprint1
Feature: HU016 - Punto señalizado de entrega

  @HU016-01
  Scenario: HU016-01 - Registrar y mostrar el punto elegido
    Given el prestamista dispone de una solicitud que puede aceptar y de puntos señalizados en el campus
    When elige un punto y confirma el acuerdo
    Then la ficha del trato identifica el punto elegido y su ubicación referencial

  @HU016-02
  Scenario: HU016-02 - Notificar el punto al prestatario
    Given el prestamista puede acordar un punto seguro con un prestatario de prueba
    When confirma el punto elegido
    Then el prestatario recibe una notificación con ese punto
