# Futuro

Point and click 2D en Godot 4.8 (GDScript, sin .NET), para una sola jugadora.
Se trabaja en español.

## Privacidad (el repositorio puede ser visible para otros)

- Textos, fotos y audio personales van solo en `contenido/privado/`, que git ignora.
- `contenido/ejemplo/` tiene versiones genéricas con los mismos nombres y claves.
- Las escenas y scripts guardan claves o nombres de archivo, nunca textos de la historia.
  Se leen con `Contenido.texto()` y `Contenido.ruta()`.
- Ni commits ni comentarios cuentan detalles personales.
- Antes de cada commit, revisar `git status`. No usar `git add -f`.
- El juego exportado (`build/`) incluye lo privado: no se sube.

## Git

- Un commit por cambio que funcione, con mensaje corto en español, y push a `origin/main`.

## Hacia dónde va (no implementar hasta que se pida)

Varios cuartos, historia, inventario con usos, interacciones variadas, moverse
(no solo tocar), zoom, ambientación y sonido, guardado. Tiene que poder crecer.

Decisión pendiente: qué significa "moverse" (un personaje que camina, o una cámara
que se desplaza por el cuarto). Definirlo antes de sumar más cuartos.
