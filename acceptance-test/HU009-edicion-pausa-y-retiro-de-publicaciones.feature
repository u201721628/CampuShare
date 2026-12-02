# language: en
# Fuente: §3.2, Tabla 21, p. 76
@HU009 @sprint1
Feature: HU009 - Edición, pausa y retiro de publicaciones

  @HU009-01
  Scenario: HU009-01 - Editar una publicación activa
    Given el estudiante tiene una publicación activa sin entrega pendiente
    When edita sus datos y guarda los cambios
    Then la ficha muestra los datos actualizados

  @HU009-02
  Scenario: HU009-02 - Pausar y reactivar una publicación
    Given el estudiante tiene una publicación activa sin entrega pendiente
    When la pausa y luego la reactiva
    Then la publicación se oculta temporalmente del catálogo al pausarla
    And vuelve a aparecer al reactivarla

  @HU009-03
  Scenario: HU009-03 - Retirar una publicación sin compromisos pendientes
    Given el estudiante tiene una publicación activa sin entrega ni devolución pendiente
    When selecciona Retirar publicación y confirma
    Then la publicación desaparece del catálogo
    And se conserva en el registro de sus publicaciones con estado Retirada

  @HU009-04
  Scenario: HU009-04 - Impedir el retiro si hay entrega o devolución pendiente
    Given el estudiante tiene publicaciones con una entrega pendiente y con una devolución pendiente
    When intenta retirar cada publicación
    Then el sistema impide ambos retiros
    And los registros conservan el estado anterior
