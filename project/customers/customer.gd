class_name Customer
extends TextureRect

signal left

enum customer_states {
	WAITING_FOR_GREETING,
	WAITING_FOR_FOOD
}

const WAITING_FOR_GREETING_TEXTURE = preload("res://customers/customer_waiting_for_greeting.png")
const WAITING_FOR_FOOD_TEXTURE = preload("res://customers/customer_waiting_for_food.png")

var food_inside_food_detector: Array[Ingredient]

var customer_state:
	set(state):
		if state == customer_states.WAITING_FOR_GREETING:
			texture = WAITING_FOR_GREETING_TEXTURE
			$Label.hide()
		if state == customer_states.WAITING_FOR_FOOD:
			texture = WAITING_FOR_FOOD_TEXTURE
		
		customer_state = state

func _ready() -> void:
	customer_state = customer_states.WAITING_FOR_GREETING


func _leave():
	emit_signal("left")
	queue_free()


func _request_food():
	$Label.show()
	customer_state = customer_states.WAITING_FOR_FOOD


func _on_texture_button_pressed() -> void:
	if customer_state == customer_states.WAITING_FOR_FOOD:
		if food_inside_food_detector.is_empty() == false:
			_leave()
	if customer_state == customer_states.WAITING_FOR_GREETING:
		_request_food()




#func _on_food_detector_body_entered(body) -> void:
	#if body is Ingredient:
		#food_inside_food_detector.append(body)
		#print(food_inside_food_detector)
#
#
#func _on_food_detector_body_exited(body) -> void:
	#if body is Ingredient:
		#food_inside_food_detector.erase(body)
		#print(food_inside_food_detector)


func _on_food_detector_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_food_detector_area_exited(area: Area2D) -> void:
	pass # Replace with function body.
