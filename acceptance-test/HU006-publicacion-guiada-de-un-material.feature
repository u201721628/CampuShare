# language: en
# Fuente: §3.2, Tabla 21, p. 75
@HU006 @sprint1
Feature: HU006 - Publicación guiada de un material

  @HU006-01
  Scenario: HU006-01 - Publicar en tres pasos
    Given el estudiante inició sesión y dispone de una imagen ficticia del material
    When completa los tres pasos con foto, curso y modalidad y confirma la publicación
    Then el material aparece en el catálogo
    And el panel personal lo muestra como disponible
