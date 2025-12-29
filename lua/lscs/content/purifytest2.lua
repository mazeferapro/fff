local force = {}

force.PrintName = "Guérison partagée"
force.Author = "I forgor"
force.Description = "Guérissez-vous et la personne en face de vous."
force.id = "sharedhealing" -- lowercase only

-- Uncomment the following line to change base entity if needed
-- force.EntityBase = "lscs_force_base"

-- Uncomment to hide from spawn menu and make admin-only
-- force.Spawnable = false
-- force.AdminOnly = true

-- Uncomment and specify a custom icon path if desired
-- force.IconOverride = "lscs/ui/noicon.png"

force.Equip = function(ply)
    print("Equipped Shared Healing")
end

force.UnEquip = function(ply)
    print("Unequipped Shared Healing")
end

-- Function to heal a player
local function HealPlayer(player, amount)
    local currentHealth = player:Health()
    local maxHealth = player:GetMaxHealth()
    local newHealth = math.min(currentHealth + amount, maxHealth)
    player:SetHealth(newHealth)
end

force.StartUse = function(ply)
    if ply:lscsGetForce() < 10 then
        return  -- Minimum force requirement not met
    end

    ply:lscsTakeForce(10)  -- Consume force points

    local aimPos = ply:GetEyeTrace().HitPos  -- Get the position where the player is aiming
    local targets = ents.FindInSphere(aimPos, 200)  -- Find entities within a 200 unit radius

    for _, target in ipairs(targets) do
        if target:IsPlayer() and target:Alive() then
            HealPlayer(target, 25)  -- Heal the player by 25 health points (adjust as needed)
            -- Emit healing visual effect (you may need to implement this)
            local effectdata = EffectData()
            effectdata:SetOrigin(target:GetPos())
            effectdata:SetEntity(target)
            util.Effect("force_heal", effectdata, true, true)
        end
    end

    -- Emit sound effect for the lightning
    ply:EmitSound("ambient/energy/zap7.wav")

    -- Play animation or gesture
    LSCS:PlayVCDSequence(ply, "gesture_signal_halt", 0)
end

force.StopUse = function(ply)
    -- Called when the force power key is released
end

LSCS:RegisterForce(force)
