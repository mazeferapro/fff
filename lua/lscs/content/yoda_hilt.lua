
--[[
	v v v Hilt v v v
]]
local hilt = {}
hilt.PrintName = "Yoda"
hilt.Author = "Ink"
hilt.id = "yoda1"
hilt.mdl = "models/plo/cwa/sabers/grand_master_yoda.mdl"
hilt.info = {
	ParentData = {
		["RH"] = {
			bone = "ValveBiped.Bip01_R_Hand",
			pos = Vector(3, -1, -6),
			ang = Angle(-90, 7, 10),
		},
		["LH"] = {
			bone = "ValveBiped.Bip01_L_Hand",
			pos = Vector(3, -1, 6),
			ang = Angle(90, 0, -10),
		},
	},
GetBladePos = function( ent ) 
        local blades = {
            [1] = {
                pos = ent:LocalToWorld( Vector(2, -0.7, -0.2) ),
                dir = ent:LocalToWorldAngles( Angle(-90, -7, 10) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )