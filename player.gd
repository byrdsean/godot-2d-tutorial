#https://docs.godotengine.org/en/stable/getting_started/first_2d_game/03.coding_the_player.html
extends Area2D

signal hit

@export var speed: int = 400 # How fast the player will move (pixels/sec)
var screen_size: Vector2 # Size of the game window


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	#hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity: Vector2 = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		#print("move_right")
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		#print("move_left")
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		#print("move_up")
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		#print("move_down")
		velocity.y += 1
	
	#var animated_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D") as AnimatedSprite2D
	var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
	
	if(velocity.length() > 0):
		velocity = velocity.normalized() * speed
		#print(velocity)
		animated_sprite.play()
	else:
		animated_sprite.stop()
		
	#print(delta)
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	if (velocity.x != 0):
		animated_sprite.animation = "walk"
		animated_sprite.flip_h = velocity.x < 0
	if (velocity.y != 0):
		animated_sprite.animation = "up"
		animated_sprite.flip_v = velocity.y > 0


func start(pos) -> void:
	position = pos
	show()
	$CollisionShape2D.set_deferred("disabled", false)


func _on_body_entered(body: Node2D) -> void:
	print("_on_body_entered")
	hide()
	hit.emit()
	# Must be deferred as we can't change physics properties on a physics callback.
	$CollisionShape2D.set_deferred("disabled", true)
