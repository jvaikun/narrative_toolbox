extends ColorRect

@onready var ui_tabs = {
	"goals": {
		"path": Game.GOAL_PATH,
		"tab": $Dialog/Main/Content/Tabs/Goals,
		"list": $Dialog/Main/Content/Tabs/Goals/List,
		"image": null,
		"desc": $Dialog/Main/Content/Tabs/Goals/Info/Text
	},
	"people": {
		"path": Game.PEOPLE_PATH,
		"tab": $Dialog/Main/Content/Tabs/People,
		"list": $Dialog/Main/Content/Tabs/People/List,
		"image": $Dialog/Main/Content/Tabs/People/Info/Image,
		"desc": $Dialog/Main/Content/Tabs/People/Info/Text
	},
	"inventory": {
		"path": Game.ITEM_PATH,
		"tab": $Dialog/Main/Content/Tabs/Inventory,
		"list": $Dialog/Main/Content/Tabs/Inventory/List,
		"image": $Dialog/Main/Content/Tabs/Inventory/Info/Image,
		"desc": $Dialog/Main/Content/Tabs/Inventory/Info/Text
	},
}


func _ready() -> void:
	for key in ui_tabs.keys():
		for item_id in Game.get(key):
			var new_item = load(ui_tabs[key].path % item_id)
			if new_item != null:
				ui_tabs[key].list.add_item(new_item.name)
				ui_tabs[key].list.set_item_metadata(-1, new_item)
		ui_tabs[key].list.select(0)


func _on_list_item_selected(index: int) -> void:
	var current_tab : String = "goals"
	for key in ui_tabs.keys():
		if ui_tabs[key].tab == $Dialog/Main/Content/Tabs.get_current_tab_control():
			current_tab = key
	var this_item = ui_tabs[current_tab].list.get_item_metadata(index)
	ui_tabs[current_tab].desc.text = this_item.description
	if ui_tabs[current_tab].image != null:
		ui_tabs[current_tab].image.texture = this_item.image


func _on_btn_back_pressed() -> void:
	hide()


func _on_btn_use_pressed() -> void:
	pass # Replace with function body.
