extends TextureButton

@export var ingredient_type: IngredientType

signal food_grabbed(ingredient_type: IngredientType)


func _ready() -> void:
	texture_normal = ingredient_type.room_texture


func _on_pressed() -> void:
	food_grabbed.emit(ingredient_type)


func _on_mouse_entered() -> void:
	material.set_shader_parameter("enabled", true)


func _on_mouse_exited() -> void:
	material.set_shader_parameter("enabled", false)
