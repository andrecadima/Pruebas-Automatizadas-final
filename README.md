# Pruebas-Automatizadas-final
Proyecto de Gestión de Calidad de Sistemas de la UCB. Automatización de pruebas BDD para Demoblaze con Ruby, Cucumber y Capybara.

## Procedencia

La suite parte del [proyecto del semestre anterior](https://github.com/andrecadima/Pruebas-automatizadas-/tree/cf97f79d5809eec14ab29ec93cc91afb14296bfb), desarrollado por Andre Cadima, Alejandra Salinas Vega y Jesús Ariel Mamani Gutierrez. Los commits de importación identifican los flujos reutilizados. Los commits posteriores registran los cambios de este sprint.

## Instalación

Se requiere Ruby 3.0 o superior y Google Chrome. Ejecuta los comandos desde la raíz del repositorio.

```bash
gem install bundler -v 2.5.23
bundle install
```

Selenium Manager localiza Chrome y descarga el ChromeDriver compatible cuando hace falta. Puedes copiar `.env.example` a `.env` para ejecutar con la ventana visible (`HEADLESS=0`) o indicar tu propio `CHROMEDRIVER_PATH`.

Las pruebas de autenticación crean cuentas ficticias por defecto. Si defines `DEMOBLAZE_USER` y `DEMOBLAZE_PASSWORD` para una cuenta de prueba existente, la suite la usa para los escenarios de inicio y cierre de sesión. Los escenarios de compra siempre crean una cuenta propia.

## Ejecución

| Prueba | Comando | Reporte |
| --- | --- | --- |
| Smoke test | `bundle exec cucumber --profile smoke` | `reports/smoke.html` |
| Regresión completa | `bundle exec cucumber --profile regression` | `reports/regression.html` |
| Validación de pasos de Gherkin | `bundle exec cucumber --dry-run` | Consola |

El perfil `smoke` ejecuta los escenarios etiquetados con `@smoke`. Incluye inicio de sesión, filtros y paginación, carrito, compra y comprobaciones de la página de inicio. Para ejecutar un archivo por separado, usa `bundle exec cucumber features/demoblaze_purchase.feature`.

Cuando falla un escenario, la suite intenta guardar una captura y el HTML de la página en `reports/`. El escenario de contacto con etiqueta `@known_defect` reproduce que Demoblaze confirma el envío de un formulario vacío.

## Estructura

- `features/*.feature` contiene los escenarios de negocio en Gherkin.
- `features/step_definitions/` implementa los pasos con Capybara.
- `features/support/` configura el navegador, el aislamiento por escenario y las cuentas de prueba.
