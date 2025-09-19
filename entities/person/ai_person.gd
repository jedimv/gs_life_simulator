extends CharacterBody2D

@export var person_class = ''
@export var person_work = ''
@export var person_name = ''
@export var peson_age = 0
@export var person_wallet = 0

@export var terrain_map : TileMapLayer
@export var building_map : TileMapLayer
@export var matter_map : TileMapLayer

var speed = 7.44

var heal = 100 # health
var nutr = 100 # nutrition
var hydr = 100 # hydration

func routine():
	pass

func _physics_process(delta: float) -> void:
	move_and_slide()
	
	var player_pos_global: Vector2 = global_position
	var pos_local: Vector2 = building_map.to_local(player_pos_global)
	
	terrain_detect(pos_local)
	building_detect(pos_local)
	matter_detect(pos_local)

func terrain_detect(pos_local): # utilizado para definir os terrenos onde o person andar, como vai andar e os efeitos
	var tile_coords: Vector2i = terrain_map.local_to_map(pos_local)
	var tile_data: TileData = terrain_map.get_cell_tile_data(tile_coords)
	
	if tile_data:
		var arr = tile_data.get_custom_data('data')
		if arr:
			pass
			#print("Tile sob player:", tile_coords, " | custom data:", arr)

func building_detect(pos_local): # utilizado para interações entre o person e os buildings
	var tile_coords: Vector2i = building_map.local_to_map(pos_local)
	var tile_data: TileData = building_map.get_cell_tile_data(tile_coords)
	
	if tile_data:
		var arr = tile_data.get_custom_data('data')
		if arr:
			pass
			#print("Tile sob player:", tile_coords, " | custom data:", arr)

func matter_detect(pos_local): # utilizado para interações entre o person e os matters
	var tile_coords: Vector2i = matter_map.local_to_map(pos_local)
	var tile_data: TileData = matter_map.get_cell_tile_data(tile_coords)
	
	if tile_data:
		var arr = tile_data.get_custom_data('data')
		if arr:
			pass
			#print("Tile sob player:", tile_coords, " | custom data:", arr)

func _on_detection_area_entered(area: Area2D) -> void:
	pass # Replace with function body.

func _on_detection_area_exited(area: Area2D) -> void:
	pass # Replace with function body.
