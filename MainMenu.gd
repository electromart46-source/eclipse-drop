extends Control
func _ready():
    $VBox/PlayButton.pressed.connect(_on_play)
    $VBox/ShopButton.pressed.connect(_on_shop)
    $VBox/InventoryButton.pressed.connect(_on_inv)
    $VBox/ExitButton.pressed.connect(_on_exit)

func _on_play():
    get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_shop():
    get_tree().change_scene_to_file("res://scenes/Shop.tscn")

func _on_inv():
    get_tree().change_scene_to_file("res://scenes/Inventory.tscn")

func _on_exit():
    get_tree().quit()
