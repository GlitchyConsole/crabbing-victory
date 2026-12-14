extends CharacterBody2D
var speed = 200
var health = 50
var dmg = 7.5
var dir = 1
var grav = 980
var hit = false
@onready var wall_cast = $wall_cast
@onready var void_cast = $void_cast
@onready var sprite = $Sprite2D
func _process(_delta: float) -> void:
	if health <= 0:
		queue_free()
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += grav * delta
	else:
		velocity.y = 0
	velocity.x = speed * dir
	if wall_cast.is_colliding() or not void_cast.is_colliding():
		dir = dir * -1
		wall_cast.target_position = wall_cast.target_position * -1
		void_cast.position.x = void_cast.position.x * -1
#	if dir == 1:
#		sprite.flip_h = false
#	elif dir == -1:
#		sprite.flip_h = true
	move_and_slide()
func take_dmg(ammount):
	health -= ammount
	hit = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.health -=1
		return
