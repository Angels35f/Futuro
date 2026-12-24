class_name Clickeable
extends Area2D
## Base de todo lo que se puede tocar en un cuarto.
## Necesita un hijo CollisionShape2D que marque la zona de clic.

@warning_ignore("unused_signal") # La emiten las clases que heredan de esta.
signal mensaje_pedido(texto: String)


func _input_event(viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	var clic := event as InputEventMouseButton
	if clic and clic.pressed and clic.button_index == MOUSE_BUTTON_LEFT:
		viewport.set_input_as_handled()
		al_hacer_clic()


## Cada tipo de objeto define acá qué pasa al tocarlo.
func al_hacer_clic() -> void:
	pass


func _mouse_enter() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)


func _mouse_exit() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)


func _exit_tree() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
