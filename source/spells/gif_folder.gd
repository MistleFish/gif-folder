extends Spell


var PossibleGifs:Array[PackedScene] = [
	preload("res://mods/gif_folder/gifs/anim_objects/souncanny.tscn"),
	preload("res://mods/gif_folder/gifs/anim_objects/yell.tscn"),
	preload("res://mods/gif_folder/gifs/anim_objects/commoninfectedaredumbandstupid.tscn"),
	preload("res://mods/gif_folder/gifs/anim_objects/freedommotief.tscn"),
	preload("res://mods/gif_folder/gifs/anim_objects/how about i kill you like this.tscn"),
	preload("res://mods/gif_folder/gifs/anim_objects/juckport.tscn")
]

var chudassfuckassPhysicalObjectios:PackedScene = preload("res://mods/gif_folder/gifs/chudasscuntass.tscn")

func _use():
	var chosenGif = randi_range(0, PossibleGifs.size()-1)
	#low low change uv souncanny
	if randf_range(0, 100) < 75 and chosenGif == 0:
		chosenGif += randi_range(1, PossibleGifs.size()-2)
	
	var randomishGif = PossibleGifs[chosenGif]
	var inastGahif:AnimatedSprite2D = randomishGif.instantiate()
	var window_size: Vector2i = Globals.get_window().size
	#inastGahif.global_position = Vector2(randf_range(0, window_size.x), randf_range(0, window_size.y))
	
	var woa:RigidBody2D = chudassfuckassPhysicalObjectios.instantiate()
	woa.add_child(inastGahif)
	woa.global_position = Vector2(-25, 0)
	woa.linear_velocity = Vector2(randf_range(150, 200), -300)
	woa.angular_velocity = randf_range(-5, 5)
	if randi_range(0, 5) > 3:
		woa.angular_velocity *= 2
	
	Globals.get_tree().root.add_child(woa)
	player.hurt(1, Globals.DamageType.DIRECT)
	_post_use()

func get_texture(spell_id: String = spell_data.get_base_id()) -> Texture2D:
	return ResourceLoader.load("res://mods/gif_folder/arte/spells/gif_folder.png")


func is_usable():
	return true
