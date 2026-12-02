# language: en
# Fuente: §3.2, Tabla 21, p. 87, 88
@HU051 @sprint1
Feature: HU051 - Bloqueo de usuarios

  @HU051-01
  Scenario: HU051-01 - Confirmar el bloqueo desde el perfil o la conversación
    Given el estudiante desea restringir el contacto con una contraparte de prueba
    When elige Bloquear usuario desde su perfil o conversación y confirma la acción
    Then queda registrado el bloqueo
    And las publicaciones del usuario bloqueado se ocultan al estudiante

  @HU051-02
  Scenario: HU051-02 - Aplicar el bloqueo a la contraparte
    Given se ha confirmado el bloqueo en una cuenta de prueba
    When la contraparte bloqueada intenta buscar publicaciones, enviar una solicitud y escribir a esa cuenta
    Then no puede ver las publicaciones de la otra cuenta ni enviarle nuevas solicitudes o mensajes
