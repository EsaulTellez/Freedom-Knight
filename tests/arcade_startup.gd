extends SceneTree
## CI copies this script into the project after importing the game.
## Click the actual controls so missing signals or overlapping panels fail this test.
const MENU := "res://Scenes/UI/MainMenu.tscn"
const ARCADE := "res://Scenes/UI/Escenas/ArcadeMenu.tscn"
const ARENA := "res://Scenes/UI/Escenas/escenario_pruebas.tscn"

func _initialize() -> void:
	call_deferred("run_checks")

func wait_for_scene(path: String) -> bool:
	for frame in range(240):
		await process_frame
		if current_scene != null and current_scene.scene_file_path == path:
			await process_frame
			return true
	push_error("Scene did not open: " + path)
	return false

func click(button: BaseButton) -> void:
	var center := button.get_global_rect().get_center()
	for down in [true, false]:
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = down
		event.position = center
		event.global_position = center
		root.push_input(event, true)
		await process_frame

func verify_veteran_roster(arena: Node) -> bool:
	var player: Node2D = arena.player
	if not is_instance_valid(player):
		push_error("Missing local player in arena")
		return false

	# 1. Caballero Malo: animaciones veteranas (attack2, guard) y bloqueo ante ataque
	var cab_scene := load("res://Scenes/UI/Personajes/Villanos/CaballeroMalo/caballero_malo.tscn") as PackedScene
	var cab := cab_scene.instantiate()
	arena.add_child(cab)
	cab.global_position = player.global_position + Vector2(120, 0)
	if not cab.sprite.sprite_frames.has_animation("attack2") or not cab.sprite.sprite_frames.has_animation("guard"):
		push_error("CaballeroMalo missing veteran animations in Hard mode")
		return false
	cab.recibir_dano(999)

	# 2. Arquero: salva doble en abanico
	var arq_scene := load("res://Scenes/UI/Personajes/Villanos/Arquero/Arquero.tscn") as PackedScene
	var arq := arq_scene.instantiate()
	arena.add_child(arq)
	arq.global_position = player.global_position + Vector2(260, 0)
	arq.player = player
	arq._disparar_rafaga_veterana()
	var flechas := 0
	for child in arena.get_children():
		if child.get_script() and str(child.get_script().resource_path).ends_with("flecha.gd"):
			flechas += 1
			child.queue_free()
	if flechas < 2:
		push_error("Veteran archer did not fire twin volley")
		return false
	arq.recibir_dano(999)

	# 3. Vikingo: furia berserker al bajar de mitad de vida
	var vik_scene := load("res://Scenes/UI/Personajes/Villanos/Vikingo/vikingo.tscn") as PackedScene
	var vik := vik_scene.instantiate()
	arena.add_child(vik)
	vik.global_position = player.global_position + Vector2(190, 0)
	vik.is_spawning = false
	vik.recibir_dano(12)
	if not vik._en_furia:
		push_error("Veteran viking did not enter berserker rage")
		return false
	vik.recibir_dano(999)

	# 4. Jefes en modo difícil: Lord Caballero, Guardián de las Sombras y Dragón
	for path in [
		"res://Scenes/UI/Personajes/Villanos/jefe/jefe_piso.tscn",
		"res://Scenes/UI/Personajes/Villanos/guardian_sombras/guardian_sombras.tscn",
		"res://Scenes/UI/Personajes/Villanos/dragon/dragon.tscn",
	]:
		var boss := (load(path) as PackedScene).instantiate()
		arena.add_child(boss)
		boss.global_position = player.global_position + Vector2(230, 0)
		if not boss._es_veterano:
			push_error("Boss did not activate veteran mode: " + path)
			return false
		await create_timer(0.35).timeout
		boss.recibir_dano(int(boss.vida_maxima * 0.6))
		await process_frame
		boss.queue_free()

	await process_frame
	return true

func run_checks() -> void:
	for hard in [false, true]:
		change_scene_to_file(MENU)
		if not await wait_for_scene(MENU):
			quit(1)
			return
		await click(current_scene.get_node("Prueba/TextureButton"))
		if not await wait_for_scene(ARCADE):
			quit(1)
			return
		await click(current_scene._btn_solo)
		if not current_scene._panel_solitario.is_visible_in_tree():
			push_error("The solo difficulty picker did not open")
			quit(1)
			return
		var button: Button = current_scene._normal
		if hard:
			button = button.get_parent().get_node("Hard")
		await click(button)
		if not await wait_for_scene(ARENA):
			quit(1)
			return
		await create_timer(2.5).timeout
		var lancer := current_scene.find_child("Lancero_*", false, false)
		if lancer == null or lancer.get_script().resource_path.ends_with("lancero_veterano.gd") != hard:
			push_error("Missing or incorrect opening lancer")
			quit(1)
			return
		if hard and not lancer.sprite.sprite_frames.has_animation("gesto"):
			push_error("Veteran lancer missing gesture animation")
			quit(1)
			return
		lancer.recibir_dano(1000)
		await create_timer(3.0).timeout
		if current_scene.lanceros_derrotados != 1 or current_scene.caballeros_vivos < 1:
			push_error("Arcade did not resume regular waves")
			quit(1)
			return
		if hard and not await verify_veteran_roster(current_scene):
			quit(1)
			return
		print("ARCADE_OK ", "Hard" if hard else "Normal")
	if current_scene != null:
		current_scene.free()
	await process_frame
	quit(0)
