# Guía de Implementación del Patrón Page Object Model (POM)

> **Stack Tecnológico:**
> - **Lenguaje:** Ruby
> - **Framework BDD:** Cucumber (Gherkin)
> - **DSL de Interacción:** Capybara (Selenium WebDriver)
> - **Sitio bajo prueba:** [DemoBlaze](https://www.demoblaze.com/index.html)

---

## 1. Fundamentos del POM en este Stack

### ¿Qué es el Page Object Model (POM)?
Tal como lo define **Martin Fowler** y la documentación oficial de **Selenium**:
> *"Un Page Object abstrae una página web (o componente/modal) específica detrás de una interfaz orientada al negocio, encapsulando los detalles técnicos del DOM (localizadores HTML, clics, inputs) y exponiendo únicamente métodos de servicio que representan las acciones y consultas que un usuario puede realizar."*

**¿Por qué es vital para el mantenimiento?**
1. **Principio de Responsabilidad Única (SRP):** Si el ID de un botón cambia en DemoBlaze (`#login2` a `#btn-login`), solo se actualiza una línea en el Page Object correspondiente, no en múltiples pasos de prueba dispersos.
2. **Desacoplamiento semántico:** La prueba expresa **qué** hace el usuario (`login_as(user, pass)`), mientras que el Page Object resuelve **cómo** se interactúa con el navegador.
3. **DRY (Don't Repeat Yourself):** Reutilización de flujos y aserciones de estado a lo largo de toda la suite de pruebas.

### Capybara + POM: Diferencia y Sinergia
Capybara ya es un DSL de alto nivel (`click_on`, `fill_in`, `have_css`). Muchos cometen el error de pensar: *"Si Capybara ya es legible, ¿para qué necesito POM?"*.

* **El problema de no usar POM con Capybara:** Los *Step Definitions* de Cucumber terminan plagados de `fill_in 'loginusername', with: ...`, `click_button 'Log in'` y `find('#nameofuser')`. Esto mezcla la lógica de orquestación del escenario con selectores concretos del DOM.
* **La sinergia correcta:** En Ruby/Capybara, un Page Object **incluye `Capybara::DSL`** (o delega en la sesión de Capybara). El Page Object utiliza el poder expresivo de Capybara internamente, pero expone métodos de dominio al resto del framework:
  ```ruby
  # En el Step:
  login_page.login_with(username, password)
  
  # Dentro del Page Object:
  def login_with(username, password)
    open_modal
    fill_username(username)
    fill_password(password)
    submit
  end
  ```

---

## 2. Arquitectura y Estructura de Directorios

Estructura modular, estandarizada y escalable para Cucumber + Capybara en Ruby:

```text
Pruebas-Automatizadas-final/
├── Gemfile
├── Gemfile.lock
├── cucumber.yml                   # Perfiles de ejecución (default, headless, regression)
└── features/
    ├── specifications/            # Archivos .feature (Gherkin puro)
    │   ├── authentication/
    │   │   └── login.feature
    │   └── catalog/
    ├── step_definitions/          # "Dumb Steps" (orquestación sin selectores)
    │   ├── authentication_steps.rb
    │   └── common_steps.rb
    ├── support/
    │   ├── env.rb                 # Configuración de Capybara, drivers y browsers
    │   ├── hooks.rb               # Before, After, captura de screenshots en fallo
    │   └── pages/                 # CAPA POM (Page Objects y Componentes)
    │       ├── base_page.rb       # Clase base con utilidades transversales
    │       ├── components/        # Componentes reutilizables en múltiples vistas
    │       │   └── navbar_component.rb
    │       ├── home_page.rb       # Catálogo / Dashboard principal
    │       └── login_modal.rb     # En DemoBlaze el Login es un modal
```

> **Nota técnica sobre DemoBlaze:** En DemoBlaze, el Login no es una URL separada, sino un **Bootstrap Modal** (`#logInModal`) accionado desde la barra de navegación superior. Por tanto, arquitectónicamente se modela una `BasePage`, un `NavbarComponent` (o métodos de navegación), un `LoginModal` y un `HomePage/DashboardPage`.

---

## 3. Implementación Paso a Paso (Flujo de Login en DemoBlaze)

### a) Archivo Gherkin: `features/specifications/authentication/login.feature`
```gherkin
# language: es
@authentication
Característica: Autenticación de usuarios en DemoBlaze
  Como un cliente registrado de DemoBlaze
  Quiero iniciar sesión con mis credenciales
  Para acceder a mi cuenta y realizar compras

  @smoke @login_exitoso
  Escenario: Inicio de sesión exitoso con credenciales válidas
    Dado que me encuentro en la página principal de DemoBlaze
    Cuando inicio sesión con el usuario "standard_user" y la contraseña "secret_password"
    Entonces debería visualizar la bienvenida con el usuario "standard_user"
```

---

### b) Step Definitions: `features/step_definitions/authentication_steps.rb`
Los steps deben ser **"tontos" (skinny steps)**: delegan el flujo a los objetos de página y no contienen selectores CSS ni esperas manuales.

```ruby
# frozen_string_literal: true

Dado('que me encuentro en la página principal de DemoBlaze') do
  @home_page = HomePage.new
  @home_page.load
end

Cuando('inicio sesión con el usuario {string} y la contraseña {string}') do |username, password|
  @login_modal = @home_page.open_login_modal
  @login_modal.login_as(username, password)
end

Entonces('debería visualizar la bienvenida con el usuario {string}') do |username|
  expect(@home_page).to have_welcome_message_for(username)
end
```

---

### c) Clase Base: `features/support/pages/base_page.rb`
Encapsula el DSL de Capybara, aserciones de RSpec Matchers y primitivas reutilizables.

```ruby
# frozen_string_literal: true

require 'capybara/dsl'
require 'rspec/matchers'

class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  # URL base de la página (sobreescrita por hijas si aplica)
  def self.url_path
    '/'
  end

  # Navegación hacia la ruta de la página
  def load
    visit(self.class.url_path)
    wait_for_page_ready
    self
  end

  # Espera explícita a que el estado del DOM esté completamente listo
  def wait_for_page_ready(timeout = Capybara.default_max_wait_time)
    page.document.synchronize(timeout) do
      ready_state = page.evaluate_script('document.readyState')
      raise Capybara::ExpectationNotMet, 'Page is still loading' unless ready_state == 'complete'
    end
  end

  # Utilidad para esperar visibilidad de un selector
  def wait_until_visible(selector, timeout: Capybara.default_max_wait_time)
    has_css?(selector, visible: true, wait: timeout)
  end
end
```

---

### d) Page Object de Login (Modal): `features/support/pages/login_modal.rb`
En DemoBlaze, el login reside dentro de un modal emergente (`#logInModal`).

```ruby
# frozen_string_literal: true

require_relative 'base_page'

class LoginModal < BasePage
  # =========================================================================
  # CONSTANTES DE SELECTORES (Centralizados y semánticos)
  # =========================================================================
  MODAL_CONTAINER = '#logInModal'
  USERNAME_FIELD  = '#loginusername'
  PASSWORD_FIELD  = '#loginpassword'
  SUBMIT_BUTTON   = 'button[onclick="logIn()"]'
  CLOSE_BUTTON    = '#logInModal .btn-secondary'

  # =========================================================================
  # MÉTODOS DE CONSULTA / ESTADO
  # =========================================================================
  def open?
    has_css?(MODAL_CONTAINER, visible: true, wait: 5)
  end

  def closed?
    has_no_css?(MODAL_CONTAINER, visible: true)
  end

  # =========================================================================
  # MÉTODOS DE ACCIÓN / SERVICIO
  # =========================================================================
  def fill_username(username)
    find(USERNAME_FIELD, visible: true).set(username)
  end

  def fill_password(password)
    find(PASSWORD_FIELD, visible: true).set(password)
  end

  def submit
    find(SUBMIT_BUTTON, visible: true).click
  end

  # Método de alto nivel de negocio
  def login_as(username, password)
    raise "El modal de login no está visible" unless open?

    fill_username(username)
    fill_password(password)
    submit
  end
end
```

---

### e) Page Object de Dashboard / Home: `features/support/pages/home_page.rb`
Representa la página de inicio/catálogo y la barra de navegación superior.

```ruby
# frozen_string_literal: true

require_relative 'base_page'
require_relative 'login_modal'

class HomePage < BasePage
  # =========================================================================
  # CONSTANTES DE SELECTORES
  # =========================================================================
  NAV_LOGIN_LINK      = '#login2'
  NAV_USER_GREETING   = '#nameofuser'
  NAV_LOGOUT_LINK     = '#logout2'
  PRODUCT_CARD        = '.card'

  def self.url_path
    'https://www.demoblaze.com/index.html'
  end

  # =========================================================================
  # ACCIONES DE NAVEGACIÓN
  # =========================================================================
  def open_login_modal
    find(NAV_LOGIN_LINK, visible: true).click
    modal = LoginModal.new
    raise "No se pudo desplegar el modal de login" unless modal.open?
    modal
  end

  def logout
    find(NAV_LOGOUT_LINK, visible: true).click
  end

  # =========================================================================
  # ASERCIONES Y CONSULTAS (Cumple convención predicate de RSpec have_*)
  # =========================================================================
  # Permite usar en RSpec: expect(home_page).to have_welcome_message_for('usuario')
  def has_welcome_message_for?(username)
    expected_text = "Welcome #{username}"
    # Capybara espera automáticamente usando su wait interno
    has_css?(NAV_USER_GREETING, text: expected_text, visible: true)
  end

  def logged_in?
    has_css?(NAV_LOGOUT_LINK, visible: true)
  end
end
```

---

## 4. Manejo de Waits y Selectores

### Manejo de Esperas (Waits) en Capybara
Uno de los mayores errores en automatización con Ruby es introducir `sleep(N)`. **Capybara fue diseñado para no necesitar `sleep`.**

1. **Sincronización Automática:**
   Capybara incluye un mecanismo de reintento activo (*polling*) configurable en `Capybara.default_max_wait_time` (ej. 5 segundos).
   - Cuando usas `find('#nameofuser')`, Capybara reintenta buscar el elemento hasta que aparezca o se cumpla el timeout.
   - Cuando usas métodos predicados como `has_css?('#nameofuser', text: 'Welcome')`, Capybara reintentará evaluar la aserción hasta que el texto coincida o venza el timeout.
2. **Esperas Dinámicas y Negativas:**
   - Para esperar a que un loader o modal desaparezca:
     ```ruby
     # Correcto (Capybara reintenta hasta que desaparece):
     has_no_css?('#logInModal', visible: true)
     
     # Evitar:
     # sleep 3
     # expect(page).not_to have_css(...)
     ```
3. **Manejo de Alertas de JavaScript (específico de DemoBlaze):**
   DemoBlaze suele responder a credenciales erróneas mediante un `window.alert()`. Con Capybara/Selenium esto se gestiona limpiamente sin sleeps:
   ```ruby
   alert_text = page.accept_alert(wait: 3) do
     login_modal.submit
   end
   ```

### Gestión de Selectores (Estrategia y Mantenimiento)
1. **Regla de Prioridad de Selectores:**
   * Prioridad 1: Atributos dedicados para test (`data-testid`, `data-cy`).
   * Prioridad 2: IDs únicos y semánticos (`#loginusername`).
   * Prioridad 3: Selectores CSS combinados estables (`button[onclick="logIn()"]`).
   * Prioridad 4 (Último recurso): XPath absolutos o complejos. *Nunca usar XPaths tipo `/html/body/div[2]/div/div/form/button`.*
2. **Encapsulamiento total en Constantes:**
   * Declara siempre los selectores como constantes congeladas (`FROZEN_CONSTANTS = '#id'`) en la parte superior del Page Object.
   * **Nunca expongas selectores en los Steps de Cucumber.**

---

## 5. Mejores Prácticas y Anti-Patrones a Evitar

### 3 Anti-Patrones Clásicos en Cucumber + Capybara

| Anti-Patrón | Descripción del Error | Solución Arquitectónica |
| :--- | :--- | :--- |
| **1. "Fat Steps" (Pasos con aserciones directas del DOM)** | Escribir `find('#user').text.should == 'pepe'` directamente en el archivo `_steps.rb`. | Los Steps solo deben orquestar. El Step le pregunta al Page: `expect(dashboard).to have_welcome_message(...)`. |
| **2. Exponer elementos Capybara hacia afuera** | Que un método del Page Object retorne el elemento nativo: `def user_button; find('#user'); end` y el step haga `.click`. | Exponer **acciones** (`login_as`) o **estados** (`logged_in?`), no nodos del DOM (`Capybara::Node::Element`). |
| **3. Lógica condicional compleja en el Page Object** | Llenar el Page Object de `if/else` dependientes de datos o bifurcaciones de negocio complejas. | Cada método del Page Object debe representar una acción o consulta atómica. Las decisiones de flujo pertenecen al escenario de prueba o estrategia de datos. |

### Manejo de Estado y Datos de Prueba (Test Data)
Para mantener los Page Objects desacoplados de los datos de prueba:
1. **Modelos de Dominio / Structs:** En lugar de pasar múltiples parámetros sueltos, agrupa datos en Value Objects o Structs:
   ```ruby
   User = Struct.new(:username, :password)
   valid_user = User.new('test_user', 'pass123')
   login_modal.login_with_user(valid_user)
   ```
2. **Factories o Fixtures:** Utiliza herramientas como `FactoryBot` para generar datos dinámicos si las pruebas interactúan con APIs o bases de datos de apoyo.
3. **World Context:** En Cucumber, comparte el estado entre pasos mediante variables de instancia asignadas en el contexto de Cucumber (`@home_page`, `@current_user`), inicializadas en hooks (`Before`) o en los propios pasos dados.

---

## Referencias Bibliográficas
- Fowler, Martin: [Page Object](https://martinfowler.com/bliki/PageObject.html)
- Selenium Documentation: [Page Object Models](https://www.selenium.dev/documentation/test_practices/encouraged/page_object_models/)
