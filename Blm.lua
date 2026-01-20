-------------------------------------------------------------------------------------------------------------------
-- Initialization function that runs when you load or reload your GearSwap file
-------------------------------------------------------------------------------------------------------------------
function get_sets()
    init_gear_sets()
end

-------------------------------------------------------------------------------------------------------------------
-- Define all your gear sets here
-------------------------------------------------------------------------------------------------------------------
function init_gear_sets()
    ------------------------------------------------------------------------------------------------
    -- Job Ability precast sets
    ------------------------------------------------------------------------------------------------
    sets.precast = {}
    sets.precast.JA = {}
    sets.precast.JA['Mana Wall'] = {
        feet="Wicce Sabots +2",
    }
    sets.precast.JA.Manafont = { body="Arch. Coat +1" }

    ------------------------------------------------------------------------------------------------
    -- Fast Cast precast sets (generic + specific)
    ------------------------------------------------------------------------------------------------
    sets.precast.FC = {
        main={ name="Marin Staff +1", augments={'Path: A',}},
        sub="Khonsu",
        ammo="Staunch Tathlum +1",
        head="Wicce Petasos +2",
        body="Agwu's Robe",
        hands="Agwu's Gages",
        legs="Agwu's Slops",
        feet={ name="Merlinic Crackows", augments={'"Mag.Atk.Bns."+19','"Fast Cast"+5','Mag. Acc.+11',}},
        neck={ name="Src. Stole +2", augments={'Path: A',}},
        waist="Witful Belt",
        left_ear="Enchntr. Earring +1",
        right_ear="Malignance Earring",
        left_ring="Prolix Ring",
        right_ring="Kishar Ring",
        back={ name="Taranus's Cape", augments={'"Fast Cast"+10','Spell interruption rate down-10%',}},
    }
    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {
        waist="Siegel Sash",
        back="Perimede Cape",
    })
    sets.precast.FC.Cure = set_combine(sets.precast.FC, {
        ear1="Mendi. Earring",   -- +5 FC
        ring1="Lebeche Ring",    -- +2 FC
    })
    sets.precast.FC.Curaga = sets.precast.FC.Cure
    sets.precast.FC.Impact = set_combine(sets.precast.FC, {
        head=empty,
        body="Twilight Cloak",
        waist="Shinjutsu-no-Obi +1",
    })
    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {
        main="Daybreak",
        sub="Ammurapi Shield",
        waist="Shinjutsu-no-Obi +1",
    })
    sets.precast.Storm = set_combine(sets.precast.FC, {
        ring2={ name="Stikini Ring +1" },
    })

    ------------------------------------------------------------------------------------------------
    -- Death Mode Fast Cast
    ------------------------------------------------------------------------------------------------
    sets.precast.FC.DeathMode = {
        ammo="Ghastly Tathlum +1",
        head="Amalric Coif +1",    -- +11 FC
        body="Amalric Doublet +1",
        hands="Merlinic Dastanas", -- +6 FC
        legs="Volte Brais",        -- +8 FC
        feet="Volte Gaiters",      -- +6 FC
        neck="Orunmila's Torque",  -- +5 FC
        ear1="Etiolation Earring", -- +1 FC
        ear2="Loquacious Earring", -- +2 FC
        ring1="Mephitas's Ring +1",
        ring2="Weather. Ring +1",  -- +5 FC
        back="Bane Cape",          -- +4 FC
        waist="Embla Sash",
    }
    sets.precast.FC.Impact.DeathMode = set_combine(
        sets.precast.FC.DeathMode,
        { head=empty, body="Twilight Cloak", waist="Shinjutsu-no-Obi +1" }
    )

    ------------------------------------------------------------------------------------------------
    -- Weapon Skill sets
    ------------------------------------------------------------------------------------------------
    sets.precast.WS = {
    ammo="Oshasha's Treatise",
    head="Nyame Helm",
    body="Nyame Mail",
    hands="Jhakri Cuffs +2",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets",
    neck="Null Loop",
    waist="Fotia Belt",
    left_ear="Moonshade Earring",
    right_ear="Telos Earring",
    left_ring="Epaminondas's Ring",
    right_ring="Cornelia's Ring",
    back="Null Shawl",
}
    sets.precast.WS['Myrkr'] = {
        ammo="Ghastly Tathlum +1",
        head="Pixie Hairpin +1",
        body="Amalric Doublet +1",
        legs="Amalric Slops +1",
        feet="Medium's Sabots",
        neck="Orunmila's Torque",
        ear1="Etiolation Earring",
        ear2="Loquacious Earring",
        ring1="Mephitas's Ring +1",
        ring2="Mephitas's Ring",
        back="Bane Cape",
        waist="Shinjutsu-no-Obi +1",
    }

    ------------------------------------------------------------------------------------------------
    -- Midcast sets
    ------------------------------------------------------------------------------------------------
    sets.midcast = {}
    sets.midcast.FastRecast = sets.precast.FC
    sets.midcast.Cure = {
        main="Raetic Rod",
        sub="Sors Shield",
        ammo="Staunch Tathlum +1",
        head={ name="Vanya Hood", augments={'Healing magic skill +20','\"Cure\" spellcasting time -7%','Magic dmg. taken -3',}},
        body="Agwu's Robe",
        hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
        legs={ name="Lengo Pants", augments={'INT+7','Mag. Acc.+7','\"Mag.Atk.Bns.\"+3','\"Refresh\"+1',}},
        feet={ name="Vanya Clogs", augments={'\"Cure\" potency +5%','\"Cure\" spellcasting time -15%','\"Conserve MP\"+6',}},
        neck={ name="Src. Stole +2", augments={'Path: A',}},
        waist="Witful Belt",
        left_ear="Enchntr. Earring +1",
        right_ear="Malignance Earring",
        left_ring="Stikini Ring +1",
        right_ring="Stikini Ring +1",
        back="Solemnity Cape",
    }

-- Continue this in your GearSwap file after the first part of init_gear_sets()

    sets.midcast.Curaga = set_combine(sets.midcast.Cure, {
        neck="Nuna Gorget +1",
        ring1={name="Stikini Ring +1", bag="wardrobe3"},
        ring2="Metamor. Ring +1",
        waist="Luminary Sash",
    })

    sets.midcast.Cursna = set_combine(sets.midcast.Cure, {
        head="Vanya Hood",
        body="Vanya Robe",
        hands="Hieros Mittens",
        feet="Vanya Clogs",
        neck="Debilis Medallion",
        ear1="Beatific Earring",
        ear2="Meili Earring",
        ring1="Menelaus's Ring",
        ring2="Haoma's Ring",
    })

    sets.midcast['Enhancing Magic'] = {
        main={ name="Grioavolr", augments={'Enh. Mag. eff. dur. +8','MND+9','Mag. Acc.+13',}},
        sub="Khonsu",
        ammo="Staunch Tathlum +1",
        head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +9',}},
        body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
        hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
        legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +9',}},
        feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +9',}},
        neck="Melic Torque",
        waist="Othila Sash",
        left_ear="Malignance Earring",
        right_ear="Enchntr. Earring +1",
        left_ring="Stikini Ring +1",
        right_ring="Stikini Ring +1",
        back={ name="Taranus's Cape", augments={'"Fast Cast"+10','Spell interruption rate down-10%',}},
    }

    sets.midcast.EnhancingDuration = sets.midcast['Enhancing Magic']

    sets.midcast.Regen = set_combine(sets.midcast.EnhancingDuration, {})
    sets.midcast.Refresh = set_combine(sets.midcast.EnhancingDuration, {
        head="Amalric Coif +1",
        waist="Gishdubar Sash",
        back="Grapevine Cape",
    })
    sets.midcast.Stoneskin = set_combine(sets.midcast.EnhancingDuration, {
        neck="Nodens Gorget",
        waist="Siegel Sash",
    })
    sets.midcast.Aquaveil = set_combine(sets.midcast.EnhancingDuration, {
        main="Vadose Rod",
        sub="Ammurapi Shield",
        ammo="Staunch Tathlum +1",
        head="Amalric Coif +1",
        hands="Regal Cuffs",
        ear1="Halasz Earring",
        ring1="Freke Ring",
        ring2="Evanescence Ring",
        waist="Emphatikos Rope",
    })
    sets.midcast.Protect = set_combine(sets.midcast.EnhancingDuration, {ring1="Sheltered Ring"})
    sets.midcast.Protectra = sets.midcast.Protect
    sets.midcast.Shell = sets.midcast.Protect
    sets.midcast.Shellra = sets.midcast.Protect

    sets.midcast.MndEnfeebles = {
        main="Daybreak",
        sub="Ammurapi Shield",
        ammo="Pemphredo Tathlum",
        body="Cohort Cloak +1",
        hands="Regal Cuffs",
        legs="Ea Slops +1",
        feet="Skaoi Boots",
        neck="Erra Pendant",
        ear1="Malignance Earring",
        ear2="Vor Earring",
        ring1={name="Stikini Ring +1"},
        ring2={name="Stikini Ring +1"},
        back="Aurist's Cape +1",
        waist="Luminary Sash",
    }

    sets.midcast.IntEnfeebles = sets.midcast.MndEnfeebles
    sets.midcast.Dispelga = set_combine(sets.midcast.IntEnfeebles, {
        main="Daybreak", 
        sub="Ammurapi Shield", 
        waist="Shinjutsu-no-Obi +1"
    })

    sets.midcast['Dark Magic'] = {
        main={ name="Marin Staff +1", augments={'Path: A',}},
        sub="Khonsu",
        ammo="Ombre Tathlum +1",
        head="Wicce Petasos +2",
        body="Shango Robe",
        hands="Wicce Gloves +2",
        legs="Wicce Chausses +2",
        feet="Wicce Sabots +2",
        neck="Erra Pendant",
        waist="Fucho-no-Obi",
        left_ear="Malignance Earring",
        right_ear={ name="Wicce Earring", augments={'System: 1 ID: 1676 Val: 0','Mag. Acc.+7',}},
        left_ring="Kishar Ring",
        right_ring="Evanescence Ring",
        back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Mag.Atk.Bns."+10','Damage taken-2%',}},
    }

    sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {
        head="Pixie Hairpin +1",
        feet="Merlinic Crackows",
        ear1="Hirudinea Earring",
        ring1="Evanescence Ring",
        ring2="Archon Ring",
        waist="Fucho-no-Obi",
    })
    sets.midcast.Aspir = sets.midcast.Drain
    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {
        feet="Volte Gaiters",
    })

    sets.midcast.Death = {
        sub="Enki Strap",
        ammo="Ghastly Tathlum +1",
        head="Pixie Hairpin +1",
        hands="Amalric Gages",
        legs="Amalric Slops +1",
        feet="Merlinic Crackows",
        neck="Mizu. Kubikazari",
        ear1="Malignance Earring",
        ear2="Regal Earring",
        ring1="Mephitas's Ring +1",
        ring2="Metamor. Ring +1",
        waist="Sacro Cord",
    }

    sets.midcast['Elemental Magic'] = {
        main={ name="Marin Staff +1", augments={'Path: A',}},
        sub="Niobid Strap",
        ammo="Ombre Tathlum +1",
        head="Wicce Petasos +2",
        body="Wicce Coat +2",
        hands="Wicce Gloves +2",
        legs="Wicce Chausses +2",
        feet="Wicce Sabots +2",
        neck={ name="Src. Stole +2", augments={'Path: A',}},
        waist="Othila Sash",
        left_ear="Barkaro. Earring",
        right_ear="Friomisi Earring",
        left_ring="Resonance Ring",
        right_ring="Jhakri Ring",
        back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Mag.Atk.Bns."+10','Damage taken-2%',}},
    }

    sets.resting = {
        main="Chatoyant Staff",
        waist="Shinjutsu-no-Obi +1",
    }

    sets.idle = {
        main={ name="Archmage's Staff", augments={'Path: C',}},
        sub="Khonsu",
        ammo="Staunch Tathlum +1",
        head="Wicce Petasos +2",
        body="Wicce Coat +2",
        hands="Wicce Gloves +2",
        legs="Assid. Pants +1",
        feet="Wicce Sabots +2",
        neck={ name="Src. Stole +2", augments={'Path: A',}},
        waist="Fucho-no-Obi",
        left_ear="Malignance Earring",
        right_ear="Infused Earring",
        left_ring="Stikini Ring +1",
        right_ring="Stikini Ring +1",
        back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Mag.Atk.Bns."+10','Damage taken-2%',}},
    }

    sets.magic_burst = {
        head="Ea Hat +1",
        body="Ea Houppe. +1",
        hands="Amalric Gages +1",
        legs="Ea Slops +1",
        feet="Ea Pigaches +1",
        neck="Mizu. Kubikazari",
        ring2="Mujin Band",
    }

    sets.engaged = {
    ammo="Staunch Tathlum +1",
    head="Nyame Helm",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets",
    neck="Null Loop",
    waist="Null Belt",
    left_ear="Telos Earring",
    right_ear="Cessance Earring",
    left_ring="Chirich Ring +1",
    right_ring="Chirich Ring +1",
    back="Null Shawl",
}

    sets.buff = {}
    sets.buff.Doom = {
        neck="Nicander's Necklace", --20
        ring1={name="Eshmun's Ring", bag="wardrobe3"}, --20
        ring2={name="Eshmun's Ring", bag="wardrobe4"}, --20
        waist="Gishdubar Sash", --10
    }

    sets.DarkAffinity = {
        head="Pixie Hairpin +1",
        ring2="Archon Ring"
    }

    sets.Obi = {
        waist="Hachirin-no-Obi"
    }
end

-------------------------------------------------------------------------------------------------------------------
-- Precast: Before a spell or ability starts
-------------------------------------------------------------------------------------------------------------------
function precast(spell)
    add_to_chat(123, "Precast: " .. spell.name)

    -- Job Abilities
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])

    -- Weapon Skills
    elseif spell.type == "WeaponSkill" and sets.precast.WS[spell.name] then
        equip(sets.precast.WS[spell.name])
    elseif spell.type == "WeaponSkill" then
        equip(sets.precast.WS)

    -- Magic
    elseif spell.action_type == "Magic" then
        if spell.name == "Impact" and sets.precast.FC.Impact then
            equip(sets.precast.FC.Impact)
        elseif spell.name == "Dispelga" and sets.precast.FC.Dispelga then
            equip(sets.precast.FC.Dispelga)
        elseif spell.name == "Death" and sets.precast.FC.DeathMode then
            equip(sets.precast.FC.DeathMode)
        elseif spell.skill == "Enhancing Magic" and sets.precast.FC["Enhancing Magic"] then
            equip(sets.precast.FC["Enhancing Magic"])
        elseif spell.name:startswith("Curaga") and sets.precast.FC.Curaga then
            equip(sets.precast.FC.Curaga)
        elseif spell.name:startswith("Cure") and sets.precast.FC.Cure then
            equip(sets.precast.FC.Cure)
        else
            equip(sets.precast.FC)
        end
    end
end

-------------------------------------------------------------------------------------------------------------------
-- Midcast: While a spell is being cast
-------------------------------------------------------------------------------------------------------------------
function midcast(spell)
    add_to_chat(122, "Midcast: " .. spell.name .. " [" .. spell.skill .. "]")

    if spell.skill == "Healing Magic" then
        if spell.name == "Cursna" then
            equip(sets.midcast.Cursna)
        elseif spell.name:startswith("Curaga") then
            equip(sets.midcast.Curaga)
        elseif spell.name:startswith("Cure") then
            equip(sets.midcast.Cure)
        end

    elseif spell.skill == "Enhancing Magic" then
        if spell.name:startswith("Regen") then
            equip(sets.midcast.Regen)
        elseif spell.name:startswith("Refresh") then
            equip(sets.midcast.Refresh)
        elseif spell.name:startswith("Aquaveil") then
            equip(sets.midcast.Aquaveil)
        elseif spell.name:startswith("Stoneskin") then
            equip(sets.midcast.Stoneskin)
        elseif spell.name:startswith("Protect") or spell.name:startswith("Shell") then
            equip(sets.midcast.Protect)
        else
            equip(sets.midcast['Enhancing Magic'])
        end

    elseif spell.skill == "Elemental Magic" then
        if buffactive['Magic Burst'] and sets.magic_burst then
            equip(set_combine(sets.midcast['Elemental Magic'], sets.magic_burst))
        else
            equip(sets.midcast['Elemental Magic'])
        end

    elseif spell.skill == "Dark Magic" then
        if spell.name == "Stun" then
            equip(sets.midcast.Stun)
        elseif spell.name == "Drain" or spell.name == "Aspir" then
            equip(sets.midcast.Drain)
        elseif spell.name == "Death" then
            equip(sets.midcast.Death)
        else
            equip(sets.midcast['Dark Magic'])
        end

    elseif spell.skill == "Enfeebling Magic" then
        if spell.name == "Dispelga" then
            equip(sets.midcast.Dispelga)
        elseif spell.name:match("Dia") or spell.name:match("Bio") then
            equip(sets.midcast.IntEnfeebles)
        else
            equip(sets.midcast.MndEnfeebles)
        end
    end
end

-------------------------------------------------------------------------------------------------------------------
-- Aftercast: After a spell or ability completes
-------------------------------------------------------------------------------------------------------------------
function aftercast(spell)
    if buffactive['Doom'] and sets.buff.Doom then
        equip(sets.buff.Doom)
    else
        equip(sets.idle)
    end
end

-------------------------------------------------------------------------------------------------------------------
-- Status Change: For when going idle, engaged, resting etc.
-------------------------------------------------------------------------------------------------------------------
function status_change(new, old)
    if new == "Idle" then
        equip(sets.idle)
    elseif new == "Engaged" then
        equip(sets.engaged)
    elseif new == "Resting" then
        equip(sets.resting)
    end
end
