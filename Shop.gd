extends Control

func _ready():
    $VBox/Buy100.pressed.connect(func(): _buy_gems(100))
    $VBox/Buy500.pressed.connect(func(): _buy_gems(500))
    $VBox/Buy1200.pressed.connect(func(): _buy_gems(1200))
    $VBox/VisionBtn.pressed.connect(func(): _buy_item("vision",50,3))
    $VBox/ArrowBtn.pressed.connect(func(): _buy_item("arrow",50,3))
    $VBox/ShieldBtn.pressed.connect(func(): _buy_item("shield",100,1))
    $VBox/Back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/MainMenu.tscn"))

func _get_singleton():
    return get_node("/root/GameSingleton") if get_tree().has_node("/root/GameSingleton") else null

func _buy_gems(n):
    var gs = _get_singleton()
    if gs:
        gs.add_gems(n)
        gs.save() # persist
        print("Added %d gems" % n)

func _buy_item(kind, cost, grant_uses):
    var gs = _get_singleton()
    if gs:
        if gs.gems >= cost:
            gs.gems -= cost
            gs.add_item(kind, grant_uses)
            gs.save()
            print("Purchased %s" % kind)
        else:
            print("Not enough gems")
