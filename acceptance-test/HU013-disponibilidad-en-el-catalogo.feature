# language: en
# Fuente: §3.2, Tabla 21, p. 77
@HU013 @sprint1
Feature: HU013 - Disponibilidad en el catálogo

  @HU013-01
  Scenario: HU013-01 - Ocultar un préstamo hasta su devolución en el catálogo predeterminado
    Given hay una entrega pendiente con un código de prueba y el catálogo está en Solo disponibles
    When confirma la entrega y después confirma la devolución
    Then el material no se muestra mientras está prestado
    And reaparece como disponible tras la devolución

  @HU013-02
  Scenario: HU013-02 - Ocultar el material prestado al explorar el catálogo sin el filtro
    Given hay una entrega confirmada y el material sigue prestado
    When el estudiante explora el catálogo con Solo disponibles desactivado
    Then el material prestado no aparece entre los resultados
