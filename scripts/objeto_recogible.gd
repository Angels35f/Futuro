class_name ObjetoRecogible
extends Clickeable
## Objeto que va al inventario y desaparece del cuarto.

## Identificador interno. Tiene que ser distinto para cada objeto del juego.
@export var id_objeto: String = ""
## Clave del nombre en textos.json.
@export var clave_nombre: String = ""


func _ready() -> void:
	# Si ya se recogió antes, no vuelve a aparecer al reentrar al cuarto.
	if EstadoJuego.obtener_flag(_flag_recogido()):
		queue_free()


func al_hacer_clic() -> void:
	input_pickable = false
	EstadoJuego.activar_flag(_flag_recogido())
	var nombre := Contenido.texto(clave_nombre)
	EstadoJuego.agregar_objeto(id_objeto, nombre)
	mensaje_pedido.emit(Contenido.texto("recogiste").replace("{objeto}", nombre))
	queue_free()


func _flag_recogido() -> String:
	return "recogido_" + id_objeto
