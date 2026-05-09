extends Area2D
signal hit 

@export var speed = 520
var screen_size

@onready var move_sound = $MoveSound

func _ready():
	screen_size = get_viewport_rect().size

func _process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("k_right"):
		velocity.x += 1
	if Input.is_action_pressed("k_left"):
		velocity.x -= 1
	if Input.is_action_pressed("k_up"):
		velocity.y -= 1
	if Input.is_action_pressed("k_down"):
		velocity.y += 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed

	position += velocity * delta 
	position = position.clamp(Vector2.ZERO, screen_size)
	

	if velocity.length() < 1:
		$AnimatedSprite2D.play("idle")
	elif velocity.y > 0:
		$AnimatedSprite2D.play("run_down")
	elif velocity.y < 0:
		$AnimatedSprite2D.play("run_up")
	elif velocity.x > 0:
		$AnimatedSprite2D.play("run_right")
	elif velocity.x < 0:
		$AnimatedSprite2D.play("run_left")
	
	
func _input(event):
	if event.is_action_pressed("k_right") \
	or event.is_action_pressed("k_left") \
	or event.is_action_pressed("k_up") \
	or event.is_action_pressed("k_down"):
		move_sound.stop()
		move_sound.play()


func _on_body_entered(body: Node2D):
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)
	
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
