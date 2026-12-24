class_name Puerta
extends Clickeable
## Puerta que lleva a otro cuarto.

signal cuarto_pedido(ruta_cuarto: String)

## Escena del cuarto al que lleva. Se elige desde el Inspector.
@export_file("*.tscn") var cuarto_destino: String = ""
@export var mensaje_al_cruzar: String = "Cruzaste la puerta."


func al_hacer_clic() -> void:
	mensaje_pedido.emit(mensaje_al_cruzar)
	cuarto_pedido.emit(cuarto_destino)
