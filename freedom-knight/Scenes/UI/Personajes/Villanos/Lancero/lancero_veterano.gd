extends "res://Scenes/UI/Personajes/Villanos/Lancero/lancero.gd"

enum Fase { PERSEGUIR, AVISAR, CARGAR, RECUPERAR }
const ALCANCE := 260.0
const RADIO_GOLPE := 30.0
const AVISO := 0.75
const VELOCIDAD_CARGA := 630.0
const RECUPERACION := 1.15

var fase := Fase.PERSEGUIR
var direccion := Vector2.RIGHT
var restante := 0.0

func _physics_process(delta: float) -> void:
	if is_dead or is_spawning:
		return
	player = _obtener_jugador_mas_cercano()
	if not is_instance_valid(player):
		fase = Fase.PERSEGUIR
		queue_redraw()
		return

	match fase:
		Fase.PERSEGUIR:
			direccion = global_position.direction_to(player.global_position)
			if direccion.is_zero_approx():
				direccion = Vector2.LEFT if sprite.flip_h else Vector2.RIGHT
			if global_position.distance_to(player.global_position) <= ALCANCE:
				fase = Fase.AVISAR
				restante = AVISO
				_update_visuals(direccion, "idle")
				queue_redraw()
			else:
				velocity = direccion * speed * 1.5
				_update_visuals(direccion, "move")
				move_and_slide()
		Fase.AVISAR:
			restante -= delta
			if restante <= 0:
				fase = Fase.CARGAR
				restante = ALCANCE
				_update_visuals(direccion, "attack")
				queue_redraw()
		Fase.CARGAR:
			var paso := minf(restante, VELOCIDAD_CARGA * delta)
			var inicio := global_position
			var choque := move_and_collide(direccion * paso)
			restante -= paso
			var cercano := inicio
			if inicio.distance_squared_to(global_position) > 0.0001:
				cercano = Geometry2D.get_closest_point_to_segment(player.global_position, inicio, global_position)
			var impacto := cercano.distance_to(player.global_position) <= RADIO_GOLPE
			if impacto:
				player.recibir_dano(maxi(2, poder_ataque))
			if impacto or choque != null or restante <= 0:
				fase = Fase.RECUPERAR
				restante = RECUPERACION
				_update_visuals(direccion, "idle")
		Fase.RECUPERAR:
			restante -= delta
			if restante <= 0:
				fase = Fase.PERSEGUIR

func _draw() -> void:
	if fase != Fase.AVISAR or is_dead:
		return
	var fin := direccion * ALCANCE
	draw_line(Vector2.ZERO, fin, Color(1, 0.42, 0.10, 0.32), RADIO_GOLPE * 2)
	draw_line(Vector2.ZERO, fin, Color(1, 0.82, 0.32), 3.0)
	var lado := direccion.orthogonal() * 10.0
	draw_colored_polygon(PackedVector2Array([fin, fin - direccion * 20 + lado, fin - direccion * 20 - lado]), Color.GOLD)

func _morir() -> void:
	queue_redraw()
	super._morir()
