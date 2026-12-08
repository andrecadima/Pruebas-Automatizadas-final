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
- Camila Carvajal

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

El perfil `smoke` ejecuta los escenarios etiquetados con `@smoke`. Incluye inicio de sesión, filtros y paginación, carrito, compra y comprobaciones de la página de inicio. Para ejecutar un archivo por separado, usa `bundle exec cucumber features/demoblaze_checkout.feature`.

Cuando falla un escenario, la suite intenta guardar una captura y el HTML de la página en `reports/`. El escenario de contacto con etiqueta `@known_defect` reproduce que Demoblaze confirma el envío de un formulario vacío.

## Checkpoint #2

La regresión en Chrome cubrió los **17 archivos de funcionalidad**. Cucumber registró **57 casos y 317 pasos aprobados**, con **0 fallos**. Los 57 casos corresponden a 36 escenarios individuales y 21 filas de ejemplo en 8 esquemas de escenario. De esos casos, 19 tienen la etiqueta `@smoke`.

| Criterio | Aplicación en la suite |
| --- | --- |
| `Background` | Los 17 archivos declaran precondiciones compartidas. En persistencia del carrito, el `Background` abre la tienda y añade el Samsung galaxy s6. |
| Hooks | `Around` crea y cierra una sesión de Capybara por caso. `Before('@unique_signup')` genera un sufijo único para el usuario de registro. `After` guarda evidencia cuando falla un caso. |
| `Scenario Outline` y tablas | `Examples` parametriza casos como el cierre de Contact con `Close` y `X`. La suite incluye 21 tablas de pasos para datos de entrada y resultados esperados como los productos y precios del carrito. |
| `Given → When → Then` | Tras el primer `Then`, los pasos restantes solo comprueban resultados. Confirmar la compra y cerrar su recibo con `OK` se prueban en escenarios separados. |
| Validaciones observables | El login compara el saludo con el usuario de prueba. El carrito relaciona nombre y precio en la misma fila. La compra verifica el importe, el cliente y un ID numérico de pedido. Al cerrar el recibo, la página muestra los encabezados `Products` y `Total`. |
| CSS y XPath | CSS acota las comprobaciones a paneles concretos. XPath ubica el enlace de bienvenida del menú y permite buscar el precio dentro de la fila del producto esperado. |

El reporte de entrega del grupo 5 se genera desde la raíz del repositorio con este comando. Incluye toda la regresión.

```bash
bundle exec cucumber --no-profile --publish-quiet --format progress --format html --out reports/smoke_report-grupo5.html
```

## Estructura

Los archivos `.feature` se organizan por funcionalidad. Las reglas agrupan comportamientos relacionados dentro del mismo archivo.

| Funcionalidad | Archivo |
| --- | --- |
| Cuenta | [demoblaze_account.feature](features/demoblaze_account.feature) |
| Navegación de la tienda | [demoblaze_store_navigation.feature](features/demoblaze_store_navigation.feature) |
| Catálogo | [demoblaze_catalog.feature](features/demoblaze_catalog.feature) |
| Carrito | [demoblaze_cart.feature](features/demoblaze_cart.feature) |
| Compra | [demoblaze_checkout.feature](features/demoblaze_checkout.feature) |
| Contacto | [demoblaze_contact.feature](features/demoblaze_contact.feature) |
| About us | [demoblaze_about_us.feature](features/demoblaze_about_us.feature) |

- `features/step_definitions/` implementa los pasos con Capybara.
- `features/support/` configura el navegador, el aislamiento por escenario y las cuentas de prueba.
