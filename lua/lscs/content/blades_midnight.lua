	
--[[
	v v v Blade v v v
]]
local blade = {}
blade.PrintName = "Demantoid"
blade.Author = "Midnight"
blade.id = "demantoid"
blade.color_blur = Color(6,97,76)
blade.color_core = Color(193,230,101)
blade.length = 45
blade.width = 0.9
blade.widthWiggle = 0.6
blade.material_core_tip = Material( "lscs/effects/solid/lightsaber_tip" )
blade.material_core = Material( "lscs/effects/solid/lightsaber_core" )
blade.material_glow = Material( "lscs/effects/solid/lightsaber_glow" )
blade.material_trail = Material( "lscs/effects/solid/lightsaber_trail" )
blade.dynamic_light = true
blade.no_trail = false
blade.sounds = {
	Attack = "saber_hup",
	Attack1 = "saber_spin1",
	Attack2 = "saber_spin2",
	Attack3 = "saber_spin3",
	Activate = "saber_turnon",
	Disable = "saber_turnoff",
	Idle =  "saber_idle4",
}
LSCS:RegisterBlade( blade )

-- modify previous blade, only change what we need to change
blade.PrintName = "Amethyst"
blade.id = "amethyst"
blade.color_blur = Color(129,0,191)
blade.color_core = Color(80,45,133)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Cherry Quartz"
blade.id = "cherryquartz"
blade.color_blur = Color(224,84,79)
blade.color_core = Color(163,0,18)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Chert"
blade.id = "chert"
blade.color_blur = Color(60,28,5)
blade.color_core = Color(116,60,27)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Deep Blue"
blade.id = "deepblue"
blade.color_blur = Color(4,2,115)
blade.color_core = Color(4,2,115)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Grey"
blade.id = "grey"
blade.color_blur = Color(135,135,135)
blade.color_core = Color(50,50,50)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Hot Pink"
blade.id = "hotpink"
blade.color_blur = Color(254,104,179)
blade.color_core = Color(237,24,90)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle5"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Metallic Green"
blade.id = "metallicgreen"
blade.color_blur = Color(0,72,61)
blade.color_core = Color(97,243,195)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Midnight Blue"
blade.id = "midnightblue"
blade.color_blur = Color(25,25,112)
blade.color_core = Color(25,25,112)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle2"
LSCS:RegisterBlade( blade ) -- then register new blade table

-- repeat ^^
blade.PrintName = "Old Rose"
blade.id = "oldrose"
blade.color_blur = Color(156,88,99)
blade.color_core = Color(176,146,151)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Padparadscha"
blade.id = "padparadscha"
blade.color_blur = Color(253,73,74)
blade.color_core = Color(253,158,76)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Pastel Green"
blade.id = "pastelgreen"
blade.color_blur = Color(119,221,119)
blade.color_core = Color(255,255,255)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Peridot"
blade.id = "bluelotus"
blade.color_blur = Color(101,139,2)
blade.color_core = Color(238,241,76)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Rhodonite"
blade.id = "rhodonite"
blade.color_blur = Color(191,111,121)
blade.color_core = Color(197,30,48)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Rose Gold"
blade.id = "rosegold"
blade.color_blur = Color(174,114,112)
blade.color_core = Color(254,249,237)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Rose Quartz"
blade.id = "rosequartz"
blade.color_blur = Color(216,117,148)
blade.color_core = Color(234,207,214)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Ruby"
blade.id = "ruby"
blade.color_blur = Color(50,1,5)
blade.color_core = Color(136,0,34)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Serpentine"
blade.id = "serpentine"
blade.color_blur = Color(41,48,32)
blade.color_core = Color(169,181,98)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Spinel"
blade.id = "spinel"
blade.color_blur = Color(138,2,42)
blade.color_core = Color(255,87,135)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Sugilite"
blade.id = "sugilite"
blade.color_blur = Color(146,42,135)
blade.color_core = Color(10,0,37)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Topaz"
blade.id = "topaz"
blade.color_blur = Color(211,78,14)
blade.color_core = Color(246,230,60)
blade.width = 0.9
blade.widthWiggle = 0.6
blade.sounds.Idle = "saber_idle1"
LSCS:RegisterBlade( blade )

-- repeat ^^
blade.PrintName = "Icon" -- This is a figment of your imagination, you're crazy you're insane.
blade.id = "icon"
blade.Spawnable = false
blade.color_blur = Color(0,0,0)
blade.color_core = Color(255,255,255)
blade.width = 0.9
blade.widthWiggle = 0
blade.sounds.Idle = "saber_idle1"
blade.material_core_tip = Material( "lscs/effects/white/lightsaber_tip" )
blade.material_core = Material( "lscs/effects/white/lightsaber_core" )
LSCS:RegisterBlade( blade )