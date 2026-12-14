extends CharacterBody2D
@onready var hurt = load("res://hurt_crab.png")
@onready var flowing = load("res://crab_flowing.png")
@onready var normal = load("res://crab.png")
@onready var lvl_1 = load("res://scenes/lvl_1.tscn")
@export var movement_speed = 30
@export var grav = 980
@export var jump_force = 20
@export var air_jumps = 1
@export var air_origin_jumps = 1
var recharged_jump = false
var health = 3
var slammed = false
var stronk = false
var dived = false
var grabbing = false
var input_dir
var back_to_normal = true
enum states{
	FLOW_STT,
	NORMAL_STT
	}
var current_state = states.NORMAL_STT
func _ready() -> void:
	health = 3
	current_state = states.NORMAL_STT
func _process(_delta: float) -> void:
	match current_state:
		states.FLOW_STT:
			stronk = true
		states.NORMAL_STT:
			stronk = false
	if health < 2 and current_state != states.FLOW_STT:
		$Sprite2D.texture = hurt
	if current_state == states.FLOW_STT:
		$Sprite2D.texture = flowing
		$Timer.start()
	if current_state == states.NORMAL_STT:
		$Sprite2D.texture = normal
	if health <= 0:
		get_tree().change_scene_to_file("res://scenes/lvl_1.tscn")
	if is_on_floor():
		if air_jumps != air_origin_jumps and recharged_jump == false:
			if stronk:
				air_jumps = 2
			air_jumps = air_origin_jumps
			recharged_jump = true
		rotation = 0
		slammed = false
		dived = false
	if self:
		if Input.is_action_just_pressed("paied_flow"):
			current_state = states.FLOW_STT

func _physics_process(delta):
	input_dir = Input.get_axis("left","right")
	velocity.x = input_dir * movement_speed
	if not is_on_floor():
		velocity.y += grav * delta
	else:
		velocity.y = 0

	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = -jump_force * 20
		elif not(is_on_floor()):
			if air_jumps != 0:
				velocity.y -= jump_force * 22
				air_jumps -= 1
				recharged_jump = false
	if Input.is_action_just_pressed("dive") and velocity.x != 0 and not is_on_floor():
		if stronk:
			dived = true
			velocity.y += jump_force * 40
			velocity.x += movement_speed * input_dir
			rotation = -20 * input_dir
	if Input.is_action_pressed("slide") and is_on_floor():
		if stronk:
			velocity.x = velocity.x * 5
			$hitboxes/punch_left/punch_left_rang.disabled = false
			$hitboxes/punch_rang/punch_rang_hitbox.disabled = false
	if Input.is_action_just_pressed("slam") and not(is_on_floor()):
		velocity.y += jump_force * 30
		slammed = true
	if Input.is_action_just_pressed("punch"):
		$hitboxes/punch_rang/punch_rang_hitbox.disabled = false
		$hitboxes/punch_left/punch_left_rang.disabled = false
	else:
		$hitboxes/punch_rang/punch_rang_hitbox.disabled = true
		$hitboxes/punch_left/punch_left_rang.disabled = true

	move_and_slide()
	


func _on_punch_rang_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		if stronk:
			body.take_dmg(body.health)
		if body.hit == false:
			body.hit = true
			body.take_dmg(10)


func _on_fall_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
			if slammed:
				velocity.y -= jump_force * 30
				body.take_dmg(body.health)
			if dived:
				velocity.y -= jump_force * 40
				body.take_dmg(body.health)

func _on_lvl_boundry_flowing() -> void:
	current_state = states.FLOW_STT


func _on_punch_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		if stronk:
			body.take_dmg(body.health)
		if body.hit == false:
			body.hit = true
			body.take_dmg(10)


func _on_timer_timeout() -> void:
	current_state = states.NORMAL_STT
