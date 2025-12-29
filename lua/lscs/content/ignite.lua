local force = {}
force.PrintName = "Enflammer"
force.Author = "UCCROW"
force.Description = ""
force.id = "ingite" -- lowercase only
--force.Spawnable = false  -- uncomment to unlist in q-menu

--[[
-- adds a hook to Think with 0.1 second interval. Only uncomment if needed
force.OnClk =  function( ply, TIME )
	print(TIME)
end
]]

force.Equip = function( ply )
	print("i got equipped")
end

force.UnEquip = function( ply )
	print("i got unequipped :(")
end

force.StartUse = function(ply)
    if ply:lscsGetForce() < 50 then return end -- Do we have enough force points?

    local targetPlayer = FindTargetPlayerInView(ply, 200) -- We set a view range of 200 units

    if not IsValid(targetPlayer) then return end -- Exit if no valid target found


    -- Here LSCS:PlayerCanManipulate You can check whether you can manipulate the target using the function
    -- if hook.Run( "LSCS:PlayerCanManipulate", ply, targetPlayer, false ) then return end

    ply:lscsTakeForce(50) -- Force needed

    ply:EmitSound("npc/combine_gunship/ping_search.wav")

    LSCS:PlayVCDSequence(ply, "wos_jedi_forceblast", 0.7) -- 

    -- Let's call the function that performs the burning of the target
    BurnPlayer(targetPlayer)

    -- Example of using particle system for visual effect
    local effectData = EffectData()
    effectData:SetStart(ply:GetPos()) -- Set the effect's starting point to the main player's location
    effectData:SetOrigin(targetPlayer:GetPos()) -- Make the effect go to the target player's location
    effectData:SetScale(1)
    effectData:SetEntity(ply) -- Set the entity that the effect is linked to as the main player
    util.Effect("corvinus_ignite_effect", effectData)
end

-- Örnek bir fonksiyon: Belirli bir görüş mesafesindeki bir oyuncuyu bulup döndüren fonksiyon
function FindTargetPlayerInView(ply, distance)
    local trace = util.TraceLine({
        start = ply:EyePos(),
        endpos = ply:EyePos() + ply:GetAimVector() * distance,
        filter = function(ent) return ent:IsPlayer() and ent ~= ply end
    })

    return trace.Entity
end

-- Güncellenmiş fonksiyon: Bir oyuncuyu yakma işlemini gerçekleştiren fonksiyon
function BurnPlayer(player)
    if IsValid(player) then
        local igniteDuration = 5 -- Ateşin süresi
        local damagePerSecond = 2 -- Saniyede verilecek hasar miktarı

        if not player:IsOnFire() then
            player:Ignite(igniteDuration, 0) -- 0. argüman olarak efektin hemen başlamasını sağlar

            timer.Create("fireDamageTimer_" .. player:EntIndex(), 1, igniteDuration, function()
                if IsValid(player) and player:IsOnFire() then
                    player:TakeDamage(damagePerSecond, game.GetWorld(), game.GetWorld())
                else
                    timer.Remove("fireDamageTimer_" .. player:EntIndex())
                end
            end)
        end
    end
end



force.StopUse = function( ply )
	-- called when the force power key is released
end

LSCS:RegisterForce( force )