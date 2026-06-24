# Progreso del proyecto — Blog en Rails (Iteración 1)

> Documento de avance para retomar el trabajo en otra sesión.
> Última actualización: 2026-06-23

## Objetivo de la iteración

Construir un **blog tradicional** (no API, vistas server-side con ERB) en Ruby on Rails,
desarrollado con **TDD** (Test-Driven Development). Ver `requerimientos.md` para el detalle completo.

Funcionalidad a entregar:
1. Registro / login / logout de usuarios (autenticación **a mano**, sin Devise, con `has_secure_password`).
2. Posts (CRUD) que pertenecen a un usuario autor.
3. Comentarios que pertenecen a un post y a un usuario.
4. Autorización: cada quien solo edita/borra lo suyo.

## Stack

- Ruby **3.4.7** (gestionado con asdf)
- Rails **8.1.3**
- Base de datos: **SQLite** (`storage/*.sqlite3`)
- Testing: **Minitest** (el que trae Rails)
- Cifrado de contraseñas: **bcrypt** (vía `has_secure_password`)

## Metodología TDD (cómo trabajamos)

Ciclo **Rojo → Verde → Refactor**:
1. 🔴 Escribir el test PRIMERO y verlo fallar.
2. 🟢 Escribir el código mínimo para que pase.
3. 🔧 Refactorizar sin romper tests.
4. Commit pequeño y descriptivo en cada paso (el historial Git se evalúa).

Regla de oro de organización:
- Código de la app → `app/`
- Pruebas → `test/`
- Modelo: `app/models/xxx.rb` (clase `Xxx`) ↔ Test: `test/models/xxx_test.rb` (clase `XxxTest`)

---

## ✅ Hecho hasta ahora

### 1. Setup del proyecto
- App Rails generada, `bundle install` OK, base de datos creada.
- Commit: `bla bla bla` (setup inicial)

### 2. Modelo `User` (completo)
Archivo: `app/models/user.rb`
```ruby
class User < ApplicationRecord
  has_secure_password
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
```
- Migración: `db/migrate/20260623230916_create_users.rb` (tabla `users` con `email`, `password_digest`, timestamps). **Ya migrada.**
- Tests: `test/models/user_test.rb` — 4 tests en verde:
  - válido con email y contraseña
  - inválido sin email
  - email único
  - inválido con formato de email inválido
- Commits: `Modelo User con validaciones...`, `Validacion de formato de email...`

### 3. Registro — Página GET /signup (mostrar formulario)
- Ruta: `config/routes.rb` → `get "signup", to: "users#new"` (genera `signup_path`)
- Controlador: `app/controllers/users_controller.rb` → acción `new` (crea `@user = User.new`)
- Vista: `app/views/users/new.html.erb` → formulario con `form_with model: @user, url: signup_path` (campos email y password)
- Test: `test/integration/registration_test.rb` → "muestra el formulario de registro" (🟢)
- Commit: `Pagina de registro (GET /signup) con formulario`

---

## 👉 SIGUIENTE PASO (retomar aquí)

**Hacer que el formulario REALMENTE cree un usuario (POST /signup).** Estábamos a punto de
escribir este test 🔴 en `test/integration/registration_test.rb` (añadir antes del `end` de la clase):

```ruby
  test "registra un usuario nuevo y redirige al inicio" do
    assert_difference("User.count", 1) do
      post signup_path, params: { user: { email: "nuevo@example.com", password: "secret123" } }
    end

    assert_redirected_to root_path
  end
```

Al correrlo dará **rojo** porque faltan 3 cosas. Para pasar a verde habrá que:
1. Añadir ruta **POST** de signup: `post "signup", to: "users#create"`
2. Definir una **raíz** (`root "..."`) para que exista `root_path`.
3. Crear la acción **`create`** en `UsersController` que:
   - tome los parámetros del usuario (con *strong parameters*: `params.require(:user).permit(:email, :password)`)
   - guarde el usuario; si es válido redirige a `root_path` con flash, si no re-renderiza `new` con errores.
4. Probar también el **camino triste**: datos inválidos NO crean usuario y re-renderizan el formulario.

---

## 🗺️ Roadmap restante (orden sugerido)

1. **Registro POST** (en curso) — crear usuario, camino feliz + camino con datos inválidos.
2. **Sesiones / Login**:
   - `SessionsController` (`new`, `create`, `destroy`)
   - rutas `login` (GET/POST) y `logout` (DELETE)
   - helper `current_user` y `logged_in?` en `ApplicationController`
   - guardar `session[:user_id]` al iniciar sesión
   - (opcional) auto-login al registrarse
3. **Posts**:
   - modelo `Post` (title, content, `belongs_to :user`); validaciones de presencia
   - `User has_many :posts`
   - CRUD + vistas; lista e individual visibles para cualquiera
   - autorización: solo el autor edita/borra
4. **Comentarios**:
   - modelo `Comment` (content, `belongs_to :post`, `belongs_to :user`)
   - crear comentario (autenticado); mostrar en la página del post
   - autorización: solo el autor borra su comentario
5. **README** con instrucciones (instalar, crear BD, correr tests).
6. Revisar que toda la suite esté en verde: `bin/rails test`

## Conceptos de Rails ya vistos (para repasar)

- **Migración**: receta Ruby que crea/modifica tablas (`db/migrate/`).
- **Modelo**: clase que define datos + reglas (validaciones, asociaciones).
- **Validaciones**: `validates :campo, presence/uniqueness/format`.
- **`has_secure_password`**: cifra la contraseña (bcrypt), añade `password`, `password_confirmation`, `authenticate`.
- **Ruta** (`config/routes.rb`): conecta URL → controlador#acción. Genera helpers `xxx_path`.
- **Controlador** (`app/controllers/`): recibe la petición, decide la respuesta. Las `@variables` pasan a la vista.
- **Vista** (`app/views/`): HTML + Ruby incrustado (ERB, `<%= %>`). `form_with` para formularios.
- Tests de modelo heredan de `ActiveSupport::TestCase`; tests de integración de `ActionDispatch::IntegrationTest`.

## Comandos útiles

```bash
# Correr TODOS los tests
bin/rails test

# Correr un archivo de test específico
bin/rails test test/models/user_test.rb

# Ver las rutas definidas
bin/rails routes

# Aplicar migraciones pendientes
bin/rails db:migrate

# Levantar el servidor (ver en navegador http://localhost:3000)
bin/rails server

# Consola interactiva de Rails (probar el modelo a mano)
bin/rails console
```
