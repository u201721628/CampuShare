# language: en
# Fuente: §3.2, Tabla 21, p. 79
@HU019 @sprint1
Feature: HU019 - Recordatorios de devolución

  @HU019-01
  Scenario: HU019-01 - Notificar un vencimiento a 48 horas
    Given el prestatario tiene un préstamo con fecha pactada que entra en la ventana de 48 horas
    When llega el momento del primer recordatorio
    Then el prestatario recibe una notificación de devolución próxima

  @HU019-02
  Scenario: HU019-02 - Enviar un segundo aviso el día de vencimiento
    Given el préstamo sigue activo y el prestatario ya recibió el primer recordatorio
    When llega el día del vencimiento
    Then el prestatario recibe una segunda notificación de devolución

  @HU019-03
  Scenario: HU019-03 - Mostrar el recordatorio en una sesión con un préstamo próximo a vencer
    Given el prestatario tiene en la demo un préstamo con menos de 48 horas para su vencimiento
    When abre una sesión nueva y consulta sus notificaciones
    Then la campana muestra el recordatorio para el material y su fecha de devolución
