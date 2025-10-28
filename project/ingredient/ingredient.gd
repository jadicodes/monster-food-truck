class_name Ingredient
extends StaticBody2D

var _name: String


func set_new_name(new_name):
	_name = new_name


func set_texture(tex):
	$Sprite.texture = tex
