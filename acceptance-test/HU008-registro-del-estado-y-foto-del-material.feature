# language: en
# Fuente: §3.2, Tabla 21, p. 76
@HU008 @sprint1
Feature: HU008 - Registro del estado y foto del material

  @HU008-01
  Scenario: HU008-01 - Mostrar estado y foto en la ficha
    Given el estudiante está publicando un material
    When selecciona el estado, adjunta una foto ficticia y publica
    Then la ficha muestra el estado elegido y la foto adjunta

  @HU008-02
  Scenario: HU008-02 - Consultar la referencia al devolver
    Given existe un préstamo con estado y foto registrados al publicar
    When el prestamista abre la confirmación de devolución
    Then el estado y la foto originales están disponibles como referencia para comparar el material
