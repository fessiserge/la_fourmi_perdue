extends Node2D

func _process(delta: float) -> void:
	visible = DebugOverlay.visible
	if visible:
		queue_redraw()

func _draw() -> void:
	var lab = get_parent().get_node("Labyrinthe")

	for t in lab.get_used_cells():
		if not lab.est_sol(t):
			var centre: Vector2 = lab.map_to_local(t)
			draw_rect(Rect2(centre - Vector2(16, 16), Vector2(32, 32)), Color(1, 0, 0, 0.4), false, 1.0)

	for n in get_parent().get_children():
		if n is CharacterBody2D:
			var rayon: float = n.get_node("CollisionShape2D").shape.radius
			draw_arc(n.position, rayon, 0, TAU, 24, Color.CYAN, 2.0)
			draw_line(n.position, n.position + n.velocity * 0.5, Color.YELLOW, 2.0)
			if n.has_node("Vue"):
				var vue: RayCast2D = n.get_node("Vue")
				draw_line(n.position, n.position + vue.target_position, Color.MAGENTA, 1.0)
		elif n is Area2D:
			var forme = n.get_node("CollisionShape2D").shape
			if forme is CircleShape2D:
				draw_arc(n.position, forme.radius, 0, TAU, 24, Color.GREEN, 2.0)
