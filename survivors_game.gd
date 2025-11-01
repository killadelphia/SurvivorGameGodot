extends Node2D

const MAX_MOBS = 50

var mob_count = 0

func spawn_mob():
	if mob_count >= MAX_MOBS:
		return
	
	var new_mob = preload("uid://y38gte5o0xf8").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob)
	mob_count += 1
	%MobCountLabel.text = "Mob Count: " + str(mob_count)
	new_mob.tree_exited.connect(_on_mob_tree_exited)

func _on_timer_timeout() -> void:
	spawn_mob() # Replace with function body.


func _on_player_health_depleted() -> void:
	%GameOver.visible = true
	get_tree().paused = true

func _on_mob_tree_exited():
	mob_count -= 1
	%MobCountLabel.text = "Mob Count: " + str(mob_count)
