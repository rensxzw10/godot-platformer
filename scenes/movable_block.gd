extends RigidBody2D
class_name movable_block

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	angular_velocity = 0
	rotation_degrees = 0
