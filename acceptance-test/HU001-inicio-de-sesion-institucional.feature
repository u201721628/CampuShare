# language: en
# Fuente: §3.2, Tabla 21, p. 74
# La verificación de pertenencia se evalúa de forma separada del acceso por formato en la demo.
@HU001 @sprint1
Feature: HU001 - Inicio de sesión institucional

  @HU001-01
  Scenario: HU001-01 - Ingreso con correo institucional
    Given el estudiante abre CampuShare sin una sesión activa
    When envía el formulario con un correo institucional y la contraseña de prueba
    Then accede a la pantalla principal de la demo

  @HU001-02
  Scenario: HU001-02 - Rechazo de correo no institucional
    Given el estudiante abre el formulario de inicio de sesión
    When envía un correo de prueba ajeno a un dominio universitario
    Then se rechaza el acceso
    And se informa que debe utilizar un correo institucional

  @HU001-03
  Scenario: HU001-03 - Verificación de la pertenencia institucional
    Given se dispone de una identidad institucional de prueba cuya vigencia está controlada
    When el estudiante intenta ingresar con un correo institucional de prueba que no corresponde a una cuenta vigente
    Then el sistema rechaza el acceso porque no pudo verificar su pertenencia a la universidad
