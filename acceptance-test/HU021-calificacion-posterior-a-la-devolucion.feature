# language: en
# Fuente: §3.2, Tabla 21, p. 80
@HU021 @sprint1
Feature: HU021 - Calificación posterior a la devolución

  @HU021-01
  Scenario: HU021-01 - Calificar y actualizar el promedio
    Given el prestamista confirma la devolución y tiene acceso a la calificación
    When asigna una puntuación entre una y cinco estrellas y envía un comentario ficticio
    Then la reseña aparece en el perfil del prestatario
    And el promedio se actualiza con la nueva puntuación

  @HU021-02
  Scenario: HU021-02 - Enviar una calificación sin comentario
    Given el prestamista confirma una devolución
    When asigna una puntuación válida y envía la calificación con el comentario vacío
    Then la calificación se registra en el perfil del prestatario
