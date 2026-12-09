class_name Interactable
extends Area2D

@export var on_interact : Timeline

var is_highlighted : bool = false

signal area_clicked(timeline)


func _on_mouse_entered() -> void:
	is_highlighted = true


func _on_mouse_exited() -> void:
	is_highlighted = false


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			area_clicked.emit(on_interact)
