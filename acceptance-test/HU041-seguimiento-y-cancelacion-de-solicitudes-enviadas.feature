# language: en
# Fuente: §3.2, Tabla 21, p. 85
@HU041 @sprint1
Feature: HU041 - Seguimiento y cancelación de solicitudes enviadas

  @HU041-01
  Scenario: HU041-01 - Mostrar los cuatro estados
    Given el prestatario tiene solicitudes enviadas en distintos estados
    When abre la bandeja de enviadas y cancela una solicitud pendiente
    Then las solicitudes muestran su estado como Pendiente, Aceptada, Rechazada o Cancelada según corresponda

  @HU041-02
  Scenario: HU041-02 - Cancelar una solicitud aceptada sin entrega
    Given el prestatario tiene una solicitud aceptada cuya entrega aún no se realizó
    When confirma la cancelación
    Then la solicitud aparece como Cancelada
