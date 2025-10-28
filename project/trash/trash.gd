class_name Trash
extends TextureButton

signal thrown_away


func _on_pressed() -> void:
	thrown_away.emit()
