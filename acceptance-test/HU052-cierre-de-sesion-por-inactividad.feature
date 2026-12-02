# language: en
# Fuente: §5.2.2.1–2, pp. 178–179 (T052-01)
# El PDF no incluye un criterio en §3.2. Los tres casos se basan en el PBI T052-01 y el flujo con aviso y dos acciones de la figura de p. 179. Los tiempos usados al verificar provienen de la configuración local.
@HU052 @sprint2
Feature: HU052 - Cierre de sesión por inactividad

  @HU052-01
  Scenario: HU052-01 - Avisar y cerrar tras el periodo de inactividad
    Given el estudiante inició sesión en la WebApp
    When permanece sin interactuar hasta que aparece el aviso y deja transcurrir la cuenta regresiva
    Then la sesión se cierra
    And se exige iniciar sesión nuevamente para acceder a la WebApp

  @HU052-02
  Scenario: HU052-02 - Conservar la sesión mediante el aviso
    Given el estudiante tiene sesión activa y se muestra el aviso de inactividad
    When selecciona Seguir conectado antes de que termine la cuenta regresiva
    Then puede continuar en la WebApp con su sesión

  @HU052-03
  Scenario: HU052-03 - Cerrar la sesión desde el aviso
    Given el estudiante tiene sesión activa y se muestra el aviso de inactividad
    When selecciona Cerrar sesión
    Then se cierra la sesión y las vistas privadas vuelven a requerir autenticación
