Eclipse Drop - Full v5
Generated: 2025-08-19

What's included:
- Main Menu (Play, Shop, Inventory, Exit)
- Shop with mock purchases (Buy gems and buy items)
- Inventory screen showing counts
- Game scene (simple top-down test arena) with player and bots
- Items implemented and enforced per-match via GameSingleton:
  - Vision Lens: 50 Gems, 3 uses per bought item per game (effect highlights enemies for 10s)
  - Eclipse Arrow: 50 Gems, 3 uses per bought item per game (deals 50% HP to nearest enemy)
  - Ghost Shield: 100 Gems, 1 use per bought item per game (grants one revive per buy)
- Persistence: gems and inventory saved to user://game_save.json
- export_presets.cfg included (Android export preset)

How to test:
1. Upload the project to GitHub and add the GitHub Actions workflow to build APK, or open in Godot 4.2+ on PC/mobile editor.
2. Run MainMenu -> Shop to add gems/items (mock). Then Play to use items in-game.
3. Use "Use Vision/Arrow/Shield" buttons in-game to activate items (uses tracked per match).

Notes:
- This is a prototype/demo for testing and QA. Replace mock purchases with Google Play Billing plugin for production.
