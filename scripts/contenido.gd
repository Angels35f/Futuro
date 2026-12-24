extends Node
## Autoload "Contenido": textos, imágenes y audio del juego.
## Primero busca en contenido/privado/ (no va a git).
## Lo que no esté ahí sale de contenido/ejemplo/.

const PRIVADO := "res://contenido/privado/"
const EJEMPLO := "res://contenido/ejemplo/"

var _textos: Dictionary = {}


func _ready() -> void:
	_sumar_textos(EJEMPLO + "textos.json")
	_sumar_textos(PRIVADO + "textos.json")


func texto(clave: String) -> String:
	if not _textos.has(clave):
		push_warning("Falta el texto '%s'" % clave)
		return "[%s]" % clave
	return _textos[clave]


## Para imágenes y audio. Ejemplo: load(Contenido.ruta("imagenes/foto.png"))
func ruta(relativa: String) -> String:
	var propia := PRIVADO + relativa
	if ResourceLoader.exists(propia):
		return propia
	return EJEMPLO + relativa


func _sumar_textos(archivo: String) -> void:
	if not FileAccess.file_exists(archivo):
		return
	var datos: Variant = JSON.parse_string(FileAccess.get_file_as_string(archivo))
	if datos is Dictionary:
		_textos.merge(datos, true)
	else:
		push_error("Hay un error de formato en " + archivo)
