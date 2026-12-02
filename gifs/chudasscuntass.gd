extends RigidBody2D

#seconds.
const timeShouldExistForSeconds = 7
var timeExisted:float = 0
func _process(delta: float) -> void:
	timeExisted += delta
	if timeExisted >= timeShouldExistForSeconds:
		queue_free()
