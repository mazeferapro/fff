 local hilt = {}
hilt.PrintName = "Annabelle"
hilt.Author = "Ibeany"
hilt.id = "annabelle"
hilt.mdl = "models/lscs/weapons/w_annabelle.mdl"
hilt.info = {
    ParentData = {
        ["RH"] = {
            bone = "ValveBiped.Bip01_R_Hand",
            pos = Vector(15, 0, 0),
            ang = Angle(180, 0, 0),
        },
        ["LH"] = {
            bone = "ValveBiped.Bip01_L_Hand",
            pos = Vector(15, -2, 0),
            ang = Angle(-180, 0, 180),
        },
    },
    GetBladePos = function( ent ) 
        local blades = {
            [1] = {
                pos = ent:LocalToWorld( Vector(3.75,-0.6,2.5) ),
                dir = ent:LocalToWorldAngles( Angle(95,180,0) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )

local hilt = {}
hilt.PrintName = "Stunbaton"
hilt.Author = "Ibeany"
hilt.id = "stunbaton"
hilt.mdl = "models/lscs/weapons/w_stunbaton.mdl"
hilt.info = {
    ParentData = {
        ["RH"] = {
            bone = "ValveBiped.Bip01_R_Hand",
            pos = Vector(3.75, -1.5, -6.5),
            ang = Angle(-90, -90, -90),
        },
        ["LH"] = {
            bone = "ValveBiped.Bip01_L_Hand",
            pos = Vector(3.75, -1.5, 6.5),
            ang = Angle(90, 90, 90),
        },
    },
    GetBladePos = function( ent ) 
        local blades = {
            [1] = {
                pos = ent:LocalToWorld( Vector(-10,1,1) ),
                dir = ent:LocalToWorldAngles( Angle(90,180,0) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )

local hilt = {}
hilt.PrintName = "Inconspicuous Briefcase"
hilt.Author = "Ibeany"
hilt.id = "case"
hilt.mdl = "models/lscs/weapons/gman_briefcase.mdl"
hilt.info = {
    ParentData = {
        ["RH"] = {
            bone = "ValveBiped.Bip01_R_Hand",
            pos = Vector(18, -1, 0),
            ang = Angle(-90, 90, -90),
        },
        ["LH"] = {
            bone = "ValveBiped.Bip01_L_Hand",
            pos = Vector(18, -1, 0),
            ang = Angle(90, -90, 90),
        },
    },
    GetBladePos = function( ent ) 
         local blades = {
                 [1] = {
                pos = ent:LocalToWorld( Vector(0,0,10) ),
                dir = ent:LocalToWorldAngles( Angle(90,180,.1) ):Up(),
            },
       [2] = {
                pos = ent:LocalToWorld( Vector(0,0,5) ),
                dir = ent:LocalToWorldAngles( Angle(90,180,.1) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )

local hilt = {}
hilt.PrintName = "Pistol"
hilt.Author = "Ibeany"
hilt.id = "pistol"
hilt.mdl = "models/lscs/weapons/w_pistol.mdl"
hilt.info = {
    ParentData = {
        ["RH"] = {
            bone = "ValveBiped.Bip01_R_Hand",
            pos = Vector(5.5, -2, -3),
            ang = Angle(180, 0, 0),
        },
        ["LH"] = {
            bone = "ValveBiped.Bip01_L_Hand",
            pos = Vector(5.5, -1, 3),
            ang = Angle(-180, 0, 180),
        },
    },
    GetBladePos = function( ent ) 
        local blades = {
            [1] = {
                pos = ent:LocalToWorld( Vector(2,0,0) ),
                dir = ent:LocalToWorldAngles( Angle(90,180,0) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )

local hilt = {}
hilt.PrintName = "Crowbar"
hilt.Author = "Uptxred"
hilt.id = "crowbar"
hilt.mdl = "models/lscs/weapons/w_crowbar.mdl"
hilt.info = {
    ParentData = {
        ["RH"] = {
            bone = "ValveBiped.Bip01_R_Hand",
            pos = Vector(3.75, -2.5, -7.8),
            ang = Angle(-90, -90, -140),
        },
        ["LH"] = {
            bone = "ValveBiped.Bip01_L_Hand",
            pos = Vector(3.75, -1, 0),
            ang = Angle(90, 90, 90),
        },
    },
    GetBladePos = function( ent ) 
        local blades = {
            [1] = {
                pos = ent:LocalToWorld( Vector(5,0,0) ),
                dir = ent:LocalToWorldAngles( Angle(90,180,0) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )

local hilt = {}
hilt.PrintName = "Crossbow"
hilt.Author = "Uptxred"
hilt.id = "Crossbow"
hilt.mdl = "models/lscs/weapons/w_crossbow.mdl"
hilt.info = {
    ParentData = {
        ["RH"] = {
            bone = "ValveBiped.Bip01_R_Hand",
            pos = Vector(3.75, -1.5, 0),
            ang = Angle(90,0,0),
        },
        ["LH"] = {
            bone = "ValveBiped.Bip01_L_Hand",
            pos = Vector(3.75, -1.5, 0),
            ang = Angle(90,0,0),
        },
    },
    GetBladePos = function( ent ) 
               local blades = {
            [1] = {
                pos = ent:LocalToWorld( Vector(-3,0,0) ),
                dir = ent:LocalToWorldAngles( Angle(90,180,0) ):Up(),
            },
        }

        return blades
    end,
}
LSCS:RegisterHilt( hilt )
