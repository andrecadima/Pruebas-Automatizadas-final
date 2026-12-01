# Pruebas-Automatizadas-final
Proyecto de Gestión de Calidad de Sistemas de la UCB. Automatización de pruebas BDD para Demoblaze con Ruby, Cucumber y Capybara.

## Acerca del proyecto

Demoblaze es un sitio web de comercio electrónico de ejemplo usado para pruebas, con una tienda demo de productos que incluye teléfonos, laptops y monitores, alojado en demoblaze.com.
Sitio demo accesible al público diseñado para practicar automatización de interfaz de usuario, pruebas de rendimiento y flujos de trabajo de QA. Ofrece una tienda sencilla con listados de productos, descripciones, funcionalidad de carrito y navegación básica.

## Objetivo

El objetivo de este proyecto es demostrar la aplicación de técnicas de automatización de pruebas funcionales, BDD, diseño de escenarios de prueba y aseguramiento de calidad de software, permitiendo la ejecución repetible y verificable de pruebas sobre una aplicación web de comercio electrónico.

## Equipo del sprint

- Andre Cadima
- Alejandra Salinas Vega
- Camila CARVALJAL

## Procedencia

La suite reutiliza el trabajo del equipo del semestre anterior. Los commits de importación identifican los flujos reutilizados. La autoría original está registrada en el [historial del proyecto de origen](https://github.com/andrecadima/Pruebas-automatizadas-/commits/cf97f79d5809eec14ab29ec93cc91afb14296bfb/).

## Instalación

Se requiere Ruby 3.0 o superior y Google Chrome. Ejecuta los comandos desde la raíz del repositorio.

Ruby	    3.0+
Cucumber	Última compatible
Capybara	Última compatible
Selenium WebDriver	Última compatible
Google Chrome	Requerido
Bundler	2.5.23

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
