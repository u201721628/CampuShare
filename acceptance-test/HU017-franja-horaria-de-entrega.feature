# language: en
# Fuente: §3.2, Tabla 21, p. 78
@HU017 @sprint1
Feature: HU017 - Franja horaria de entrega

  @HU017-01
  Scenario: HU017-01 - Mostrar coincidencias y guardar la franja
    Given ambas partes tienen franjas disponibles con al menos una coincidencia
    When el estudiante compara las franjas que se muestran y confirma una
    Then solo se ofrecen franjas compartidas
    And la ficha del trato muestra la franja elegida

  @HU017-02
  Scenario: HU017-02 - Programar el recordatorio de la franja
    Given las partes han elegido un punto y existe una franja coincidente
    When confirman una franja horaria para la entrega
    Then se programa un recordatorio asociado a la franja acordada
