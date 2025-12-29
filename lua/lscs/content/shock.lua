local force = {}
force.PrintName = "Choc"
force.Author = "UCCROW"
force.Description = ""
force.id = "corvinusschock" -- lowercase only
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
    if ply:lscsGetForce() < 10 then return end -- Yeterli miktarda force puanımız var mı?

    ply:lscsTakeForce(50) -- Force'u harcayalım

    -- Etrafına alev efekti ekleyen fonksiyonu çağıralım
    EmitFireEffect(ply)

    -- Görüşünde olan tek oyuncuya ve NPC'ye hasar veren fonksiyonu çağıralım
    DealDamageToTargetInSight(ply)

    LSCS:PlayVCDSequence(ply, "wos_jedi_forceblast", 0.7) -- Animasyonu oynayalım


    -- Mermi atılmasını sağlayan fonksiyonu çağıralım
    FireBullet(ply)
end

-- Örnek bir fonksiyon: Etrafına alev efekti ekleyen fonksiyon
function EmitFireEffect(ply)
    local effectData = EffectData()
    effectData:SetEntity(ply)
    util.Effect("force_judgementii", effectData)
end

-- Örnek bir fonksiyon: Görüşünde olan tek oyuncuya ve NPC'ye hasar veren fonksiyon
function DealDamageToTargetInSight(ply)
    local damageAmount = 100 -- Hasar miktarını isteğinize göre değiştirebilirsiniz
    local trace = ply:GetEyeTrace()

    if IsValid(trace.Entity) and (trace.Entity:IsPlayer() or trace.Entity:IsNPC()) then
        local damageInfo = DamageInfo()
        damageInfo:SetDamage(damageAmount)
        damageInfo:SetAttacker(ply)
        damageInfo:SetInflictor(ply)
        damageInfo:SetDamageType(DMG_BULLET)

        trace.Entity:TakeDamageInfo(damageInfo)
    end
end

-- Örnek bir fonksiyon: Mermi atılmasını sağlayan fonksiyon
function FireBullet(ply)
    local bullet = {}
    bullet.Num = 1
    bullet.Src = ply:GetShootPos()
    bullet.Dir = ply:GetAimVector()
    bullet.Spread = Vector(0, 0, 0)
    bullet.Tracer = 1
    bullet.TracerName = "AirboatGunHeavyTracer"
    bullet.Force = 5
    bullet.Damage = 10

    ply:FireBullets(bullet)
end


force.StopUse = function(ply)
    -- called when the force power key is released
end

LSCS:RegisterForce(force)