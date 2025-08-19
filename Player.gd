extends CharacterBody2D

var max_hp := 100.0
var hp := 100.0
var ghost_shield := false
var ghost_used := false

func apply_damage(amount):
    if ghost_shield and not ghost_used:
        # consume shield once, restore to 50 HP and mark used
        ghost_used = true
        hp = 50.0
        ghost_shield = false
        return
    hp -= amount
    if hp <= 0:
        queue_free()

func grant_ghost_shield():
    ghost_shield = true
    ghost_used = false
