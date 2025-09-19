extends Node

var maps = []

var families = []
var persons = []
var family_guy = []

func _process(delta: float) -> void:
	for child in $"2dworld".get_children():
		if child.is_in_group("map") and child not in maps:
			maps.append(child)
		elif child.is_in_group("person") and child not in persons:
			persons.append(child)
	
	delta = delta

func update():
	print(persons)
	
	set_families()
	for i in families.size():
		print("Família ", i+1, " tem ", families[i].size(), " pessoas.")

func set_families():
	var disponible = []
	
	for p in persons:
		if p not in family_guy:
			disponible.append(p)
	if disponible.size() == 0:
		return
	
	var shuffle = disponible.duplicate()
	shuffle.shuffle()
	
	while shuffle.size() > 0:
		var max_fam = 5
		var min_fam = 1
		var size = randi() % (max_fam - min_fam + 1) + min_fam
		
		if shuffle.size() < size:
			size = shuffle.size()
		
		var family = shuffle.slice(0, size)
		families.append(family)
		
		for f in family:
			family_guy.append(f)
		
		shuffle = shuffle.slice(size, shuffle.size())

func _on_debug_timeout() -> void:
	update()
