# Proyecto Blog en Ruby on Rails — Iteración 1

## Objetivo

Construir un **blog tradicional** con Ruby on Rails siguiendo **TDD** (Test-Driven Development). Es un proyecto que vamos a desarrollar en varias iteraciones; esta es la primera.

Al terminar esta iteración, la aplicación debe permitir que:

1. Una persona se **registre e inicie sesión** (autenticación).
2. Un usuario autenticado **publique posts**.
3. Cualquier usuario autenticado **comente** en los posts.

No es una API. Es una aplicación web tradicional con vistas en el servidor (HTML renderizado por Rails). Nada de SPA, nada de React.

---

## Stack y reglas técnicas

- **Ruby on Rails** (última versión estable). Pueden usar la base de datos que prefieran; recomiendo **PostgreSQL**, pero SQLite también sirve para esta iteración.
- **Vistas server-side**: ERB + Rails. Pueden usar Hotwire/Turbo si quieren, pero no es obligatorio.
- **Testing**: usen el framework que prefieran (**RSpec** o **Minitest**). Lo importante es que escriban los tests **primero**.
- Estilo libre. El CSS no se evalúa en esta iteración; concéntrense en que funcione y esté bien probado.
- Versionado con **Git** desde el primer commit. Quiero ver el historial.

---

## Requisitos funcionales

### 1. Autenticación

- Una persona puede **registrarse** con, como mínimo, email y contraseña.
- El email debe ser **único** y tener un formato válido.
- La contraseña se guarda **cifrada** (usen `has_secure_password` de Rails, no contraseñas en texto plano).
- Una persona registrada puede **iniciar sesión** y **cerrar sesión**.
- La sesión se mantiene entre páginas (usen sesiones de Rails).
- Pueden implementar la autenticación a mano o con el generador de autenticación de Rails. **No usen Devise** en esta iteración — quiero que entiendan el mecanismo por dentro.

### 2. Posts

- Un usuario **autenticado** puede **crear** un post con **título** y **contenido**.
- El título y el contenido son **obligatorios** (validaciones).
- Un post **pertenece a** (`belongs_to`) el usuario que lo creó (el autor).
- Cualquier visitante (con o sin sesión) puede **ver la lista de posts** y **ver un post individual**.
- Solo el **autor** del post puede **editarlo** y **eliminarlo**. Un usuario no puede editar ni borrar los posts de otro.
- La lista de posts muestra el título, el autor y la fecha.

### 3. Comentarios

- Un usuario **autenticado** puede **comentar** en cualquier post.
- Un comentario tiene **contenido** (obligatorio), **pertenece a** un post y **pertenece a** un usuario (el autor del comentario).
- Los comentarios se muestran en la página del post, con el autor y la fecha.
- Solo el **autor** del comentario puede **eliminarlo**. (La edición de comentarios queda fuera de esta iteración.)

---

## Reglas de autorización (resumen)

| Acción | ¿Quién puede? |
|---|---|
| Ver lista de posts / ver un post | Cualquiera |
| Crear post | Usuario autenticado |
| Editar / eliminar post | Solo el autor del post |
| Crear comentario | Usuario autenticado |
| Eliminar comentario | Solo el autor del comentario |

Si alguien intenta una acción que no le corresponde (por ejemplo, editar un post ajeno o crear sin sesión), la app debe **rechazarla** y redirigir con un mensaje claro. **Esto también se prueba con tests.**

---

## TDD — cómo quiero que trabajen

Esto no es opcional. La nota depende de que se vea el proceso:

1. **Escriban el test primero**, véanlo fallar (rojo).
2. Escriban el código mínimo para que pase (verde).
3. Refactoricen sin romper los tests.
4. Repitan.

Quiero ver en el historial de Git que los tests llegaron **antes o junto** con la implementación, no todos al final.

Cobertura mínima esperada:

- **Tests de modelo**: validaciones (campos obligatorios, email único) y asociaciones (`User has_many :posts`, `Post has_many :comments`, etc.).
- **Tests de request/controlador o de sistema**: registrarse, iniciar sesión, crear un post, comentar, y los casos de autorización (un usuario **no** puede editar el post de otro, un visitante sin sesión **no** puede crear).
- Prueben tanto el **camino feliz** como los **casos de error** (datos inválidos, sin permiso, sin sesión).

---

## Uso de IA

**Sí pueden usar IA** (ChatGPT, Claude, Copilot, lo que usen). Es una herramienta real y la van a usar en el trabajo.

Pero con dos condiciones:

1. **Tienen que entender cada línea que entregan.** Voy a preguntar. Si copian algo que no saben explicar, cuenta como no hecho.
2. **La IA no escribe los tests por ustedes sin que los lean.** El objetivo de esta iteración es que ustedes aprendan a pensar en TDD. Usen la IA para acelerar, no para saltarse el aprendizaje.

---

## Entregables

- Repositorio Git con historial de commits que refleje el proceso de TDD.
- README con: cómo instalar dependencias, cómo crear la base de datos y cómo correr los tests.
- La suite de tests **en verde** (`bin/rails test` o `bundle exec rspec`, según corresponda).

---

## Criterios de evaluación

| Criterio | Peso |
|---|---|
| Funciona lo pedido (auth, posts, comentarios) | 30% |
| Tests escritos primero y con buena cobertura | 30% |
| Autorización correcta (cada quien solo toca lo suyo) | 20% |
| Calidad del código (nombres, organización, convenciones de Rails) | 10% |
| Historial de Git limpio y entendible | 10% |

---

## Fuera de alcance (próximas iteraciones)

Para que sepan hacia dónde vamos — **no lo hagan todavía**:

- Edición de comentarios.
- Likes / categorías / etiquetas.
- Roles (admin).
- Paginación y búsqueda.
- Subida de imágenes.
- Diseño / estilos serios.

Concéntrense en hacer **bien y bien probado** lo de esta iteración.
