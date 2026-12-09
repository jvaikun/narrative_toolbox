extends ColorRect


func open_door():
	show()
	%Anim.play("door_open")
	await %Anim.animation_finished
	hide()
