# language: en
# Fuente: §3.2, Tabla 21, p. 85, 86
@HU043 @sprint1
Feature: HU043 - Tiempo restante y advertencias de devolución

  @HU043-01
  Scenario: HU043-01 - Mostrar el plazo y distinguir un vencimiento cercano
    Given hay préstamos activos con más y con menos de 48 horas restantes
    When el estudiante abre sus préstamos activos
    Then se indica el tiempo restante
    And el préstamo que vence en menos de 48 horas se destaca con una advertencia

  @HU043-02
  Scenario: HU043-02 - Destacar un préstamo vencido
    Given el estudiante tiene un préstamo aún activo cuya fecha de devolución ya pasó
    When abre sus préstamos activos
    Then se avisa de que el plazo venció y se destaca el préstamo
