extends Resource
class_name ItemSource

export var Name : String
export var Id : String
# Weapon, HeadArmor, BodyArmor, ArmArmor, LegArmor, 
# FootArmor, Usable
export var Type: String
export var Quality : int
export var Stackable : bool
export var MaxStack : int = 99
export var Weight: int
export var Damage: int
export var Unique : bool
export var Questable : bool
export var OneHand : bool = true

export var Enchantment : Dictionary

export var texture : Texture
export var icon: Texture
export var hit_frame : int
