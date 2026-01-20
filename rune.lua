function get_sets()
    mote_include_version = 2
    include('Mote-Include.lua')
end

function user_setup()
    state.OffenseMode = M{['description']='Offense Mode', 'Normal', 'DD', 'hybrid'}
    select_default_macro_book()
end

function init_gear_sets()
    ------------------------
    -- Idle
    ------------------------
    sets.idle = {    
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Staunch Tathlum +1",
    head={ name="Nyame Helm", augments={'Path: B',}},
    body="Runeist Coat +3",
    hands="Erilaz Gauntlets +2",
    legs="Eri. Leg Guards +3",
    feet="Erilaz Greaves +2",
    neck="Warder's Charm +1",
    waist="Plat. Mog. Belt",
    left_ear="Infused Earring",
    right_ear="Alabaster Earring",
    left_ring="Moonlight Ring",
    right_ring="Moonbeam Ring",
    back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Store TP"+10','Parrying rate+4%',}},
}

    ------------------------
    -- Engaged
    ------------------------
    sets.engaged.Normal = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Yamarang",
    head="Erilaz Galea +3",
    body="Runeist Coat +3",
    hands="Erilaz Gauntlets +2",
    legs="Eri. Leg Guards +3",
    feet="Erilaz Greaves +2",
    neck={ name="Futhark Torque +1", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear="Tuisto Earring",
    right_ear="Alabaster Earring",
    left_ring="Moonlight Ring",
    right_ring="Moonbeam Ring",
    back={ name="Ogma's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+9','Enmity+10','Mag. Evasion+6',}},
}

    sets.engaged.DD = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Yamarang",
    head="Aya. Zucchetto +2",
    body={ name="Herculean Vest", augments={'Accuracy+9 Attack+9','"Triple Atk."+4','AGI+7','Accuracy+10',}},
    hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    legs="Meg. Chausses +2",
    feet="Erilaz Greaves +2",
    neck="Null Loop",
    waist="Windbuffet Belt +1",
    left_ear="Telos Earring",
    right_ear="Sherida Earring",
    left_ring="Chirich Ring +1",
    right_ring="Niqmaddu Ring",
    back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Store TP"+10','Parrying rate+4%',}},
}
    sets.engaged.hybrid = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Yamarang",
    head="Aya. Zucchetto +2",
    body={ name="Herculean Vest", augments={'Accuracy+9 Attack+9','"Triple Atk."+4','AGI+7','Accuracy+10',}},
    hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    legs="Meg. Chausses +2",
    feet="Erilaz Greaves +2",
    neck="Null Loop",
    waist="Windbuffet Belt +1",
    left_ear="Telos Earring",
    right_ear="Alabaster Earring",
    left_ring="Moonlight Ring",
    right_ring="Moonbeam Ring",
    back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Store TP"+10','Parrying rate+4%',}},
}

    ------------------------
    -- Weapon Skill
    ------------------------
    sets.ws = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Knobkierrie",
    head={ name="Nyame Helm", augments={'Path: B',}},
    body={ name="Nyame Mail", augments={'Path: B',}},
    hands="Meg. Gloves +2",
    legs="Meg. Chausses +2",
    feet="Nyame Sollerets",
    neck="Null Loop",
    waist="Ioskeha Belt +1",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Sherida Earring",
    left_ring="Cornelia's Ring",
    right_ring="Niqmaddu Ring",
    back={ name="Ogma's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%',}},
}

    ------------------------
    -- Enmity
    ------------------------
    sets.enmity = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Staunch Tathlum +1",
    head="Erilaz Galea +3",
    body="Erilaz Surcoat +2",
    hands="Erilaz Gauntlets +2",
    legs="Eri. Leg Guards +3",
    feet="Erilaz Greaves +2",
    neck={ name="Futhark Torque +1", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear="Friomisi Earring",
    right_ear="Alabaster Earring",
    left_ring="Moonlight Ring",
    right_ring="Begrudging Ring",
    back={ name="Ogma's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+9','Enmity+10','Mag. Evasion+6',}},
}

    ------------------------
    -- Fast Cast
    ------------------------
    sets.precast.FC = {
        main="Epeolatry", sub="Utu Grip", ammo="Staunch Tathlum +1",
        head="Rune. Bandeau +3", body="Erilaz Surcoat +2",
        hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
        legs="Agwu's Slops", feet="Agwu's Pigaches",
        neck="Null Loop", waist="Plat. Mog. Belt",
        left_ear="Enchntr. Earring +1", right_ear="Loquac. Earring",
        left_ring="Kishar Ring", right_ring="Weather. Ring",
        back="Solemnity Cape",
    }

    ------------------------
    -- Job Abilities
    ------------------------
    sets.precast.JA = set_combine(sets.enmity, {})
    sets.precast.JA['Vallation'] = set_combine(sets.enmity, {body="Runeist coat +3", legs="Futhark trousers +3"})
    sets.precast.JA['Valiance'] = sets.precast.JA['Vallation']
    sets.precast.JA['Pflug'] = set_combine(sets.enmity, {feet="Runeist bottes"})
    sets.precast.JA['Battuta'] = set_combine(sets.enmity, {head="Futhark Bandeau +1"})
    sets.precast.JA['Liement'] = set_combine(sets.enmity, {body="Futhark Coat +3"})
    sets.precast.JA['Lunge'] = {main="Epeolatry", sub="Utu Grip", head="Agwu's Cap", body="Agwu's Robe", hands="Agwu's Gages", legs="Agwu's Slops", feet="Agwu's Pigaches", neck="Null Loop", waist="Plat. Mog. Belt", left_ear="Friomisi Earring", right_ear="Hecate's Earring", left_ring="Kishar Ring", right_ring="Weather. Ring", back="Argocham. Mantle"}
    sets.precast.JA['Swipe'] = sets.precast.JA['Lunge']
    sets.precast.JA['Gambit'] = set_combine(sets.enmity, {hands="Runeist Mitons +2"})
    sets.precast.JA['Rayke'] = set_combine(sets.enmity, {feet="Futhark Bottes +3"})
    sets.precast.JA['Elemental Sforzo'] = set_combine(sets.enmity, {body="Futhark Coat +3"})
    sets.precast.JA['Swordplay'] = set_combine(sets.enmity, {hands="Futhark Mitons"})
    sets.precast.JA['Vivacious Pulse'] = set_combine(sets.enmity, {head="Erilaz Galea +3"})
    sets.precast.JA['One For All'] = sets.enmity

    ------------------------
    -- WS precast
    ------------------------
    sets.precast.WS = sets.ws

    ------------------------
    -- Midcast
    ------------------------
    sets.midcast = {}
    sets.midcast.Cursna = sets.cursnareceived
    sets.midcast['Enhancing Magic'] = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Staunch Tathlum +1",
    head="Erilaz Galea +3",
    body={ name="Futhark Coat +3", augments={'Enhances "Elemental Sforzo" effect',}},
    hands="Runeist Mitons +2",
    legs={ name="Futhark Trousers +3", augments={'Enhances "Inspire" effect',}},
    feet="Erilaz Greaves +2",
    neck={ name="Futhark Torque +1", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear="Enchntr. Earring +1",
    right_ear="Alabaster Earring",
    left_ring="Stikini Ring +1",
    right_ring="Murky Ring",
    back={ name="Ogma's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+9','Enmity+10','Mag. Evasion+6',}},
}
    sets.midcast.Phalanx = set_combine(sets.midcast['Enhancing Magic'], {head="Futhark Bandeau +1"})
    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {left_ear="Earthcry Earring"})

    sets.midcast.Regen = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Ombre Tathlum +1",
    head="Rune. Bandeau +3",
    body={ name="Futhark Coat +3", augments={'Enhances "Elemental Sforzo" effect',}},
    hands="Runeist Mitons +2",
    legs={ name="Futhark Trousers +3", augments={'Enhances "Inspire" effect',}},
    feet="Erilaz Greaves +2",
    neck="Sacro Gorget",
    waist="Sroda Belt",
    left_ear="Alabaster Earring",
    right_ear={ name="Erilaz Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
    left_ring="Moonlight Ring",
    right_ring="Stikini Ring +1",
    back={ name="Ogma's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+9','Enmity+10','Mag. Evasion+6',}},
}

    sets.midcast.Cure =  {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Ombre Tathlum +1",
    head="Erilaz Galea +3",
    body={ name="Futhark Coat +3", augments={'Enhances "Elemental Sforzo" effect',}},
    hands="Agwu's Gages",
    legs="Eri. Leg Guards +3",
    feet="Erilaz Greaves +2",
    neck="Sacro Gorget",
    waist="Sroda Belt",
    left_ear="Mendi. Earring",
    right_ear="Alabaster Earring",
    left_ring="Moonlight Ring",
    right_ring="Naji's Loop",
    back="Solemnity Cape",
}

    sets.midcast.ElementalMagic = {
    main="Epeolatry",
    sub="Utu Grip",
    ammo="Ombre Tathlum +1",
    body={ name="Cohort Cloak +1", augments={'Path: A',}},
    hands={ name="Carmine Fin. Ga. +1", augments={'Rng.Atk.+20','"Mag.Atk.Bns."+12','"Store TP"+6',}},
    legs="Agwu's Slops",
    feet={ name="Herculean Boots", augments={'"Mag.Atk.Bns."+24','DEX+8','Accuracy+16 Attack+16','Mag. Acc.+16 "Mag.Atk.Bns."+16',}},
    neck="Sibyl Scarf",
    waist="Null Belt",
    left_ear="Friomisi Earring",
    right_ear="Enchntr. Earring +1",
    left_ring="Weather. Ring",
    right_ring="Stikini Ring +1",
    back={ name="Ogma's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+9','Enmity+10','Mag. Evasion+6',}},
}

    ------------------------
    -- Buff sets
    ------------------------
    sets.buff = {}
    sets.buff.Battuta = {hands="Turms Mittens +1"}
    sets.WakeSleep = {head="Frenzy Sallet"}
    sets.ProtectBuff = {ring1="Sheltered Ring"}
end

------------------------
------------------------
-- Precast
------------------------
function job_precast(spell, action, spellMap, eventArgs)
    if spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif sets.precast.JA[spell.english] then
        equip(sets.precast.JA[spell.english])
    elseif spell.type == 'WeaponSkill' then
        equip(sets.precast.WS)
    end
end

------------------------
-- Midcast
------------------------
function job_midcast(spell, action, spellMap, eventArgs)
    if spell.action_type == 'Magic' then
        if spell.english:startswith('Regen') then
            equip(sets.midcast.Regen)
        elseif spell.skill == 'Enhancing Magic' then
            if spell.english == 'Phalanx' then
                equip(sets.midcast.Phalanx)
            elseif spell.english == 'Stoneskin' then
                equip(sets.midcast.Stoneskin)
            else
                equip(sets.midcast['Enhancing Magic'])
            end
        elseif spell.skill == 'Elemental Magic' then
            equip(sets.midcast.ElementalMagic)
        elseif spell.english == 'Flash' or spell.english == 'Foil' or spell.english == 'Stun' or spell.english == 'Jettatura' then
            equip(sets.enmity)
        else
            equip(sets.enmity)
        end
    end
end

------------------------
-- Aftercast
------------------------
function job_aftercast(spell)
    handle_equipping_gear(player.status)
end

function status_change(new, old)
    handle_equipping_gear(new)
end

------------------------
-- Buff handling
------------------------
function job_buff_change(buff, gain)
    if gain then
        if buff:lower() == "sleep" then
            equip(sets.WakeSleep)
        elseif buff == "Battuta" then
            -- Lock Battuta hands
            disable("hands")
            equip(sets.buff.Battuta)

            -- Equip Futhark Boots +3 and Turms Hands +1 if in hybrid mode
            if state.OffenseMode.value == 'hybrid' then
                equip({feet="Futhark Boots +3", hands="Turms Hands +1"})
            elseif state.OffenseMode.value == 'DD' then
                equip({feet="Futhark Boots +3"})
            end
        end
    else
        if buff == "Battuta" then
            enable("hands")
            handle_equipping_gear(player.status)
        end
    end
end

------------------------
-- Customize idle set
------------------------
function customize_idle_set(idleSet)
    -- Equip Battuta set if buff active
    if buffactive['Battuta'] then
        idleSet = set_combine(idleSet, sets.buff.Battuta)

        -- Equip Futhark Boots +3 and Turms Hands +1 if hybrid
        if state.OffenseMode.value == 'hybrid' then
            idleSet = set_combine(idleSet, {feet="Futhark Boots +3", hands="Turms Hands +1"})
        elseif state.OffenseMode.value == 'DD' then
            idleSet = set_combine(idleSet, {feet="Futhark Boots +3"})
        end
    end

    -- Body swapping based on HP/MP if not DD mode
    if state.OffenseMode.value ~= 'DD' then
        local mpPercent = (player.mp / player.max_mp) * 100
        local hpPercent = (player.hp / player.max_hp) * 100

        if mpPercent < 80 then
            idleSet = set_combine(idleSet, {body="Runeist Coat +3"})
        elseif hpPercent < 80 then
            idleSet = set_combine(idleSet, {body="Futhark Coat +3"})
        else
            idleSet = set_combine(idleSet, {body="Erilaz Surcoat +2"})
        end
    end

    return idleSet
end

------------------------
-- Customize melee set
------------------------
function customize_melee_set(meleeSet)
    -- Equip Battuta set if buff active
    if buffactive['Battuta'] then
        meleeSet = set_combine(meleeSet, sets.buff.Battuta)

        -- Equip Futhark Boots +3 and Turms Hands +1 in hybrid mode
        if state.OffenseMode.value == 'hybrid' then
            meleeSet = set_combine(meleeSet, {feet="Futhark Boots +3", hands="Turms Hands +1"})
        elseif state.OffenseMode.value == 'DD' then
            meleeSet = set_combine(meleeSet, {feet="Futhark Boots +3"})
        end
    end

    -- Body swapping based on HP/MP if not DD mode
    if state.OffenseMode.value ~= 'DD' then
        local mpPercent = (player.mp / player.max_mp) * 100
        local hpPercent = (player.hp / player.max_hp) * 100

        if mpPercent < 80 then
            meleeSet = set_combine(meleeSet, {body="Runeist Coat +3"})
        elseif hpPercent < 80 then
            meleeSet = set_combine(meleeSet, {body="Futhark Coat +3"})
        else
            meleeSet = set_combine(meleeSet, {body="Erilaz Surcoat +2"})
        end
    end

    return meleeSet
end


------------------------
-- Default macro
------------------------
function select_default_macro_book()
    set_macro_page(3, 3)  -- Book 3, Set 1
end
