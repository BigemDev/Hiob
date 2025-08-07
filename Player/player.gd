extends CharacterBody2D

@export var speed: int = 120
@onready var animations = $AnimationPlayer

func HandleInput():
	var moveDir = Input.get_vector("left","right","up","down")
	velocity = moveDir*speed
	
func UpdateAnimation():
	## tu będzie mniej więcej jakbym widział animacje tylko je trzeba dodać
	## a jestem zbyt leniwy żeby je zrobić
	##var direction = "Down"
	##if velocity.x < 0: direction = "Left"
	##if velocity.x > 0: direction = "Right"
	##if velocity.y < 0: direction = "Up"
	##animations.play("walking" + direction)
	animations.play("Idle")

func _physics_process(delta: float) -> void:
	HandleInput()
	move_and_slide()
	UpdateAnimation()
