class_name Puerta
extends Clickeable
## Puerta que lleva a otro cuarto.

signal cuarto_pedido(ruta_cuarto: String)

## Escena del cuarto al que lleva. Se elige desde el Inspector.
@export_file("*.tscn") var cuarto_destino: String = ""
## Clave del mensaje en textos.json.
@export var clave_mensaje: String = ""


func al_hacer_clic() -> void:
	mensaje_pedido.emit(Contenido.texto(clave_mensaje))
	cuarto_pedido.emit(cuarto_destino)
