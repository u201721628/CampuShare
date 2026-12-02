# language: en
# Fuente: §3.2, Tabla 21, p. 75
@HU004 @sprint1
Feature: HU004 - Navegación principal con barra de pestañas

  @HU004-01
  Scenario: HU004-01 - Navegar entre búsqueda, publicación y conversaciones
    Given el estudiante inició sesión y usa la vista móvil
    When selecciona sucesivamente las pestañas de búsqueda, publicación y conversaciones
    Then se abre la pantalla correspondiente en cada selección
    And la barra inferior sigue visible y resalta la pestaña activa

  @HU004-02
  Scenario: HU004-02 - Abrir el perfil desde la barra inferior
    Given el estudiante inició sesión y usa la vista móvil
    When selecciona Perfil en la barra inferior
    Then se muestra el perfil
    And la barra sigue visible y resalta Perfil
