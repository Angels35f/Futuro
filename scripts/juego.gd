extends Node
## Escena principal: carga el cuarto actual y lo conecta con la interfaz.

@export_file("*.tscn") var cuarto_inicial: String = "res://scenes/cuartos/cuarto_inicial.tscn"

@onready var _contenedor: Node = $CuartoActual
@onready var _interfaz: Interfaz = $Interfaz


func _ready() -> void:
	_cargar_cuarto(cuarto_inicial)
	_interfaz.mostrar_mensaje("Hacé clic en las cosas del cuarto.")


func _cargar_cuarto(ruta: String) -> void:
	var escena := load(ruta) as PackedScene
	if escena == null:
		push_error("No se pudo cargar el cuarto: '%s'" % ruta)
		return

	for anterior in _contenedor.get_children():
		_contenedor.remove_child(anterior)
		anterior.queue_free()

	var cuarto := escena.instantiate()
	_contenedor.add_child(cuarto)

	for nodo in cuarto.find_children("*", "Area2D", true, false):
		if nodo is Clickeable:
			nodo.mensaje_pedido.connect(_interfaz.mostrar_mensaje)
		if nodo is Puerta:
			# Diferido: el cuarto se cambia cuando Godot termina de procesar el clic.
			nodo.cuarto_pedido.connect(_cargar_cuarto, CONNECT_DEFERRED)
