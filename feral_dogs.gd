extends RichTextLabel

func _ready() -> void:
	
	get_tree().get_nodes_in_group("FeralDogs").size()
	get_tree().node_added.connect(feral_dog_added)


func feral_dog_added(node:Node3D) -> void:
	node.is_in_group("FeralDogs")
	text = "[wave]Feral Dogs: "+ str(get_tree().get_nodes_in_group("FeralDogs").size())
