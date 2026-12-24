class_name Interfaz
extends CanvasLayer
## Texto de lo que pasó y barra de inventario.

@onready var _mensaje: Label = $PanelMensaje/Mensaje
@onready var _objetos: HBoxContainer = $BarraInventario/Fila/Objetos


func _ready() -> void:
	EstadoJuego.inventario_cambiado.connect(_actualizar_inventario)
	_actualizar_inventario()


func mostrar_mensaje(texto: String) -> void:
	_mensaje.text = texto


func _actualizar_inventario() -> void:
	for hijo in _objetos.get_children():
		_objetos.remove_child(hijo)
		hijo.queue_free()

	if EstadoJuego.inventario.is_empty():
		_agregar_casilla("(vacío)")
		return

	for nombre in EstadoJuego.inventario.values():
		_agregar_casilla("[ %s ]" % nombre)


func _agregar_casilla(texto: String) -> void:
	var etiqueta := Label.new()
	etiqueta.text = texto
	etiqueta.add_theme_font_size_override("font_size", 22)
	_objetos.add_child(etiqueta)
