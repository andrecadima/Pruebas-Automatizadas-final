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

Las pruebas de autenticación crean cuentas ficticias por defecto. Si defines `DEMOBLAZE_USER` y `DEMOBLAZE_PASSWORD` para una cuenta de prueba existente, la suite la usa para los escenarios de inicio y cierre de sesión. Los escenarios de compra que requieren sesión crean una cuenta propia.

## Ejecución

| Prueba | Comando | Reporte |
| --- | --- | --- |
| Smoke test | `bundle exec cucumber --profile smoke` | `reports/smoke.html` |
| Regresión completa | `bundle exec cucumber --profile regression` | `reports/regression.html` |
| Validación de pasos de Gherkin | `bundle exec cucumber --dry-run` | Consola |

El perfil `smoke` ejecuta los escenarios etiquetados con `@smoke`. Incluye inicio de sesión, filtros y paginación, carrito, compra y comprobaciones de la página de inicio. Para ejecutar un archivo por separado, usa `bundle exec cucumber features/demoblaze_checkout.feature`.

Cuando falla un escenario, la suite intenta guardar una captura y el HTML de la página en `reports/`. El escenario de contacto con etiqueta `@known_defect` reproduce que Demoblaze confirma el envío de un formulario vacío.

## Checkpoint #2

En el Checkpoint #2, la regresión en Chrome registró **57 casos y 317 pasos aprobados**, con **0 fallos**. Después del checkpoint, la suite se reorganizó en siete archivos por funcionalidad.

| Criterio | Aplicación en la suite |
| --- | --- |
| `Background` | Cada archivo abre la tienda con un `Background` común. En el carrito, la regla de persistencia añade el Samsung galaxy s6 como precondición de sus escenarios. |
| Hooks | `Around` crea y cierra una sesión de Capybara por caso. `Before('@unique_signup')` prepara un nombre de registro con el prefijo `qa_signup_` y un sufijo aleatorio. `After` guarda evidencia cuando falla un caso. |
| `Scenario Outline` y tablas | `Examples` parametriza casos como el cierre de Contact con `Close` y `X`. Las tablas de pasos describen datos de entrada y resultados esperados, como los productos y precios del carrito. |
| `Given → When → Then` | Tras el primer `Then`, los pasos restantes solo comprueban resultados. Confirmar la compra y cerrar su recibo con `OK` se prueban en escenarios separados. |
| Validaciones observables | El login compara el saludo con el usuario de prueba. El carrito relaciona nombre y precio en la misma fila. La compra verifica el importe, el cliente y un ID numérico de pedido. Al cerrar el recibo, la página muestra los encabezados `Products` y `Total`. |
| CSS y XPath | CSS acota las comprobaciones a paneles concretos. XPath ubica el enlace de bienvenida del menú y permite buscar el precio dentro de la fila del producto esperado. |

El reporte de entrega del Smoke Test del Grupo 5 se genera desde la raíz del repositorio.

```bash
bundle exec cucumber --no-profile --publish-quiet --tags "@smoke" --format progress --format html --out reports/smoke-grupo5.html
```

## Demo presencial

| Escenario | Qué mostrar en la grabación | Criterios de la rúbrica |
| --- | --- | --- |
| [Registro](features/demoblaze_account.feature) | El formulario recibe un usuario con prefijo `qa_signup_` y DemoBlaze muestra `Sign up successful.` | `Background`, hook `Before('@unique_signup')` y alerta exacta. |
| [Contact](features/demoblaze_contact.feature) | El nombre y el correo permanecen al cerrar y reabrir el formulario. | `Scenario Outline`, dos filas de `Examples` para `Close` y `X`, y tablas con los valores iniciales y esperados. |
| [Compra de dos productos](features/demoblaze_checkout.feature) | El carrito muestra Samsung galaxy s6 por 360 y Nexus 6 por 650. El recibo confirma 1010 USD, el cliente de prueba y el número de pedido. | Tablas de productos y datos de compra, XPath para verificar el precio en su fila y CSS para validar el título exacto del recibo. |

Ejecuta desde la raíz del repositorio en PowerShell. El perfil `demo` selecciona los tres escenarios y genera `reports/demo.html`. Contact ejecuta sus dos ejemplos, así que el reporte muestra cuatro casos.

```powershell
$env:HEADLESS = '0'
$env:DEMO_PAUSE_SECONDS = '2.5'
bundle exec cucumber --profile demo
```

Para grabar clips de unos 10 segundos, ejecuta un comando por grabación. En Contact, la línea 32 selecciona solo el ejemplo `Close`. En compra, conserva el tramo desde que se ven los dos productos en el carrito hasta que se muestra el recibo.

```powershell
$env:HEADLESS = '0'
$env:DEMO_PAUSE_SECONDS = '0.65'
$env:DEMO_FINAL_SECONDS = '2'

# Clip 1. Registro
bundle exec cucumber --tags '@demoblaze_signup'

# Clip 2. Contact
bundle exec cucumber features/demoblaze_contact.feature:32

# Clip 3. Compra como invitado
$env:DEMO_PAUSE_SECONDS = '0.45'
$env:DEMO_FINAL_SECONDS = '4'
bundle exec cucumber --tags '@demo_purchase'
```

`DEMO_PAUSE_SECONDS` activa y controla la pausa entre pasos. `DEMO_FINAL_SECONDS` permite ajustar cuánto se mantiene abierta la última vista. El clip de compra deja visible el carrito un segundo extra para leer las dos filas. La carga de DemoBlaze influye en la duración de cada clip.

Para clips adicionales, las mismas pausas se aplican al avance de las imágenes destacadas (`@carousel_next`) y al recálculo del carrito al eliminar Nexus 6 (`@cart_total_after_removal`). Selecciona cada escenario por su etiqueta.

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
