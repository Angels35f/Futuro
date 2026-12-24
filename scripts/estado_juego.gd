extends Node
## Autoload "EstadoJuego": lo que el juego recuerda al cambiar de cuarto.

signal inventario_cambiado

## id del objeto -> nombre que se muestra en la barra.
var inventario: Dictionary[String, String] = {}
## nombre del flag -> verdadero o falso.
var flags: Dictionary[String, bool] = {}


func agregar_objeto(id: String, nombre: String) -> void:
	inventario[id] = nombre
	inventario_cambiado.emit()


func tiene_objeto(id: String) -> bool:
	return inventario.has(id)


func activar_flag(nombre: String, valor: bool = true) -> void:
	flags[nombre] = valor


func obtener_flag(nombre: String) -> bool:
	return flags.get(nombre, false)
