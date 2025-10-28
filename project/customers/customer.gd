class_name Customer
extends TextureRect

signal left



enum _state {
	WAITING_FOR_GREETING,
	WAITING_FOR_FOOD
}

func _leave():
	queue_free()


func _request_food():
	$Label.show()


func _on_texture_button_pressed() -> void:
	_request_food()
