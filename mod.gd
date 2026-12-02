extends Mod

class_name GifFolderMod

#REALLY IMPORTANT NOTES HERE:
#1: you NEED to add values to your strings for it to not crash.
#(an example for that is in the strings/spell.txt path. the formatting should be easy to understand.)

#to register spells you really SHOULD add the callback. since add_spells_to_category cannot be run beforehand....
func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(
		Callbacks.REGISTER_SPELLS.MOD,
		_register_spells,
		Callbacks.BASE_GAME_PRIORITY.FIRST
	)

#here we actually register spells.
func _register_spells() -> void:
	#register the spell. it'll check in res://mods/[mod_id]/source/spells/[id].gd for a script. 
	#this is where you do ur coding stuff.
	#registeries follow the way minecraft does it. though the first one MUST be the mod id. (...i think???)
	SpellRegistry.register(self, ["gif_folder:gif_folder"])
	#add it to the support category. its soooo supportive (wow im so supportive of you!!
	SpellRegistry.add_spells_to_category(Globals.SPELL_CATEGORY.SUPPORT, ["gif_folder:gif_folder"])
	#now add this spell to the pool of spells (number = chance i'd have to assume????)
	SpellRegistry.add_spells_to_pool({"gif_folder:gif_folder"=2.0})
	
	#usually you'll want to set up variables to make it easier to add them, here i just made them arrays
	"""
	var stupidItems: Dictionary[string, Array[string]] = {
		Globals.SPELL_CATEGORY.SUPPORT = [
			"gif_folder:gif_folder",
			"gif_folder:item_that_fucking_kills_you"
		],
		Globals.SPELL_CATEGORY.DEFENSIVE = [
			"gif_folder:my_fureaking_keyboard"
		]
	}
	#no idea what the default value is for this or what 2.0 means (maybe chance for getting???)
	var stupidItemsesPoolChange: Dictionary[string, float] = {
		"gif_folder:gif_folder" = 2.0
	}
	#THIS ISNT IN THE SLIGHTEST PROBABL Y VALID im 
	#just kinda throwing a sketch of how you may want to add more than one item.
	#what i've done before is meant to make it easier to understand it all
	"""
