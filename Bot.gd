extends CharacterBody2D

var max_hp := 80.0
var hp := 80.0
var rng = RandomNumberGenerator.new()

func _ready():
    rng.randomize()

func _physics_process(delta):
    # simple wander AI
    var v = Vector2(rng.randf_range(-1,1), rng.randf_range(-1,1)).normalized() * 80
    velocity = v
    move_and_slide()

func apply_damage(amount):
    hp -= amount
    if hp <= 0:
        queue_free()
