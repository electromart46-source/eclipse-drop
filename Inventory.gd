extends Control

func _ready():
    $VBox/Back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/MainMenu.tscn"))
    _update()

func _update():
    var gs = get_node("/root/GameSingleton")
    $VBox/GemsLabel.text = "Gems: %d" % gs.gems
    $VBox/VisionLabel.text = "Vision Lenses: %d (3 uses/game each)" % gs.inventory.get("vision",0)
    $VBox/ArrowLabel.text = "Eclipse Arrows: %d (3 uses/game each)" % gs.inventory.get("arrow",0)
    $VBox/ShieldLabel.text = "Ghost Shields: %d (1 use/game each)" % gs.inventory.get("shield",0)
