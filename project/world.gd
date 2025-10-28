extends Control

var _customer: Customer
var _ingredient: Ingredient

var _thing_in_hand

var _customers_in_queue: int = 0
var _max_customers_in_queue: int = 1


func _process(delta: float) -> void:
	if _ingredient:
		_ingredient.global_position = get_global_mouse_position()


func _determine_if_create_new_customer() -> void:
	if _customers_in_queue < _max_customers_in_queue:
		_create_new_customer()


func _create_new_customer() -> void:
	_customer = preload("res://customers/customer.tscn").instantiate()
	call_deferred("add_child", _customer)
	_customer.global_position = $SpawnMarker.global_position
	_customer.left.connect(_subtract_customer)
	_customers_in_queue += 1


func _subtract_customer() -> void:
	_customers_in_queue -= 1


func _on_timer_timeout() -> void:
	_determine_if_create_new_customer()


func _on_ingredient_giver_food_grabbed(ingredient_type) -> void:
	if !_ingredient:
		_create_new_ingredient(ingredient_type)


func _create_new_ingredient(ingredient_type) -> void:
	_ingredient = preload("res://ingredient/ingredient.tscn").instantiate()
	$InteractCanvas.call_deferred("add_child", _ingredient)
	_ingredient.global_position = $Positon1Marker.global_position
	_ingredient.set_texture(ingredient_type.hand_texture)


func _on_trash_thrown_away() -> void:
	if _ingredient:
		_ingredient.queue_free()
		_ingredient = null
