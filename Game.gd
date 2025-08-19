extends Node2D

@onready var players = $YSort/Players
@onready var bots = $YSort/Bots
@onready var alive_lbl = $UI/Topbar/AliveLabel
@onready var gems_lbl = $UI/Topbar/GemsLabel
@onready var use_vision = $UI/Topbar/UseVision
@onready var use_arrow = $UI/Topbar/UseArrow
@onready var use_shield = $UI/Topbar/UseShield
@onready var back_btn = $UI/Topbar/BackButton

var rng = RandomNumberGenerator.new()

func _ready():
    rng.randomize()
    # ensure singleton exists
    if not get_tree().has_node("/root/GameSingleton"):
        var gs = load("res://scripts/GameSingleton.gd").instantiate()
        get_tree().get_root().add_child(gs)
        gs.name = "GameSingleton"
    var gs = get_node("/root/GameSingleton")
    gs.reset_match()
    gs.connect("gems_changed", Callable(self, "_on_gems_changed"))
    gs.connect("inventory_changed", Callable(self, "_on_inv_changed"))
    # spawn player + bots
    spawn_player()
    for i in 6:
        spawn_bot()
    _update_topbar()
    use_vision.pressed.connect(_on_use_vision)
    use_arrow.pressed.connect(_on_use_arrow)
    use_shield.pressed.connect(_on_use_shield)
    back_btn.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/MainMenu.tscn"))

func spawn_player():
    var p = load("res://scenes/Player.tscn").instantiate()
    p.position = Vector2(0,0)
    players.add_child(p)

func spawn_bot():
    var b = load("res://scenes/Bot.tscn").instantiate()
    b.position = Vector2(rng.randi_range(-500,500), rng.randi_range(-300,300))
    bots.add_child(b)

func _on_gems_changed(v):
    _update_topbar()

func _on_inv_changed(kind, amount):
    _update_topbar()

func _update_topbar():
    var gs = get_node("/root/GameSingleton")
    alive_lbl.text = "Alive: %d" % (players.get_child_count() + bots.get_child_count())
    gems_lbl.text = "Gems: %d" % gs.gems
    use_vision.text = "Use Vision (%d)" % gs.get_uses_left("vision")
    use_arrow.text = "Use Arrow (%d)" % gs.get_uses_left("arrow")
    use_shield.text = "Use Shield (%d)" % gs.get_uses_left("shield")
    use_vision.visible = gs.get_uses_left("vision") > 0
    use_arrow.visible = gs.get_uses_left("arrow") > 0
    use_shield.visible = gs.get_uses_left("shield") > 0

func _on_use_vision():
    var gs = get_node("/root/GameSingleton")
    if gs.consume_use("vision"):
        # highlight enemies and player for 10s
        for p in players.get_children():
            if p.has_node("Sprite"): p.get_node("Sprite").modulate = Color(0.6,1,0.6)
        for b in bots.get_children():
            if b.has_node("Sprite"): b.get_node("Sprite").modulate = Color(1,0.6,0.6)
        await get_tree().create_timer(10.0).timeout
        for p in players.get_children():
            if p.has_node("Sprite"): p.get_node("Sprite").modulate = Color(1,1,1)
        for b in bots.get_children():
            if b.has_node("Sprite"): b.get_node("Sprite").modulate = Color(1,1,1)
        _update_topbar()

func _on_use_arrow():
    var gs = get_node("/root/GameSingleton")
    if gs.consume_use("arrow"):
        # deal 50% HP to nearest bot
        var player = players.get_child(0) if players.get_child_count()>0 else null
        if not player: return
        var nearest = null; var best = 1e9
        for b in bots.get_children():
            var d = b.position.distance_to(player.position)
            if d < best: best = d; nearest = b
        if nearest and nearest.has_method("apply_damage"):
            nearest.apply_damage(nearest.max_hp * 0.5)
        _update_topbar()

func _on_use_shield():
    var gs = get_node("/root/GameSingleton")
    if gs.consume_use("shield"):
        var player = players.get_child(0) if players.get_child_count()>0 else null
        if player:
            player.grant_ghost_shield()
        _update_topbar()
