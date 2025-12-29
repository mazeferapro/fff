
wOS.DynaBase:RegisterSource({
    Name = "Storm LSCS Extension",
    Type =  WOS_DYNABASE.EXTENSION,
    Shared = "models/player/wiltos/anim_storm_lscs.mdl",
})

hook.Add( "PreLoadAnimations", "wOS.DynaBase.StormLSCS", function( gender )
    if gender != WOS_DYNABASE.SHARED then return end
    IncludeModel( "models/player/wiltos/anim_storm_lscs.mdl" )
end )