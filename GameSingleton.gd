extends Node

signal gems_changed(amount)
signal inventory_changed(kind,amount)
signal match_reset()

var gems := 0
var inventory := {"vision":0, "arrow":0, "shield":0}
# Each inventory item gives N uses when bought; per-match uses tracked
var per_match_limits := {"vision":3, "arrow":3, "shield":1}
var used_counts := {"vision":0, "arrow":0, "shield":0}

# persist file path
func _ready():
    _load()

func add_gems(n):
    gems += n
    emit_signal("gems_changed", gems)
    _save()

func add_item(kind, grant_uses):
    if kind in inventory:
        inventory[kind] += 1
        # when player buys, we record total uses left by increasing counts;
        # but for simplicity each item counts as one consumable in inventory,
        # and per-match uses are enforced with used_counts/limits
        emit_signal("inventory_changed", kind, inventory[kind])
    _save()

func consume_use(kind):
    # Check remaining uses this match based on inventory and used_counts and per-match limits
    if not (kind in inventory): return false
    # compute remaining uses allowed this match: min(inventory[kind]*per_match_limits[kind] - used_counts[kind], per_match_limits[kind] - used_counts[kind])
    var allowed_total = inventory[kind] * per_match_limits[kind]
    if used_counts[kind] >= allowed_total: return false
    used_counts[kind] += 1
    emit_signal("inventory_changed", kind, inventory[kind])
    return true

func get_uses_left(kind):
    if not (kind in inventory): return 0
    var allowed_total = inventory[kind] * per_match_limits[kind]
    return max(0, allowed_total - used_counts[kind])

func reset_match():
    used_counts = {"vision":0, "arrow":0, "shield":0}
    emit_signal("match_reset")

# Simple persistence to user://game_save.json
func _save():
    var data = {"gems":gems, "inventory":inventory}
    var f = File.new()
    if f.open("user://game_save.json", File.WRITE) == OK:
        f.store_string(to_json(data))
        f.close()

func _load():
    var f = File.new()
    if f.file_exists("user://game_save.json"):
        if f.open("user://game_save.json", File.READ) == OK:
            var txt = f.get_as_text()
            var data = parse_json(txt)
            if typeof(data) == TYPE_DICTIONARY:
                gems = int(data.get("gems", 0))
                inventory = data.get("inventory", inventory)
            f.close()
