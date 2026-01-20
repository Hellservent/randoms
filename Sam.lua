-------------------------------------------------------------------------------------------------------------------
-- Initialization function that defines sets and variables to be used.
-------------------------------------------------------------------------------------------------------------------
function get_sets()
    mote_include_version = 2
    include('Mote-Include.lua')
end

-------------------------------------------------------------------------------------------------------------------
-- User setup
-------------------------------------------------------------------------------------------------------------------
function user_setup()
    state.OffenseMode:options('Normal', 'acc', 'def')
end

-------------------------------------------------------------------------------------------------------------------
-- Gear sets
-------------------------------------------------------------------------------------------------------------------
function init_gear_sets()
    --------------------------------------
    -- Precast Sets
    --------------------------------------
    sets.precast.JA.Meditate = {
        head="Wakido Kabuto +3",
        hands="Sakonji Kote",
    }
    sets.precast.JA.Sekkanoki = {hands="Kasuga Kote +2" }
    sets.precast.JA.Seigan = {head="Kasuga Kabuto +2"}
    sets.precast.JA['Warding Circle'] = {head="Wakido Kabuto +3"}
    sets.precast.JA['Third Eye'] = {legs="Sakonji Haidate"}
  
    sets.precast.FC = {
        ear1="Etiolation Earring",
        ear2="Loquacious Earring",
        hands="Leyline Gloves",
        ring1="Prolix Ring",
        ring2="Weatherspoon Ring"
    }

    sets.precast.RA = {
        waist="Yemaya Belt"
    }

    sets.midcast.RA = {
    range={ name="Yoichinoyumi", augments={'Path: A',}},
    ammo="Yoichi's Arrow",
    head={ name="Nyame Helm", augments={'Path: B',}},
    body={ name="Nyame Mail", augments={'Path: B',}},
    hands="Kasuga Kote +2",
    legs="Nyame Flanchard",
    feet="Wakido Sune. +3",
    neck="Null Loop",
    waist="Null Belt",
    left_ear="Telos Earring",
    right_ear="Enervating Earring",
    left_ring="Paqichikaji Ring",
    right_ring="Regal Ring",
    back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+4','"Dbl.Atk."+10',}},
}	  

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------
    sets.precast.WS = {
        ammo="Knobkierrie",
        head="Mpaca's Cap",
        body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
        hands="Kasuga Kote +2",
        legs="Wakido Haidate +3",
        feet={ name="Valorous Greaves", augments={'Weapon skill damage +5%','DEX+7'}},
        neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear="Thrud Earring",
        right_ear={ name="Moonshade Earring", augments={'TP Bonus +250',}},
        left_ring="Epaminondas's Ring",
        right_ring="Cornelia's Ring",
        back={ name="Smertrios's Mantle", augments={'STR+20','WSD+10%'}},
    }

    sets.precast.WS['Namas Arrow'] = {
        ammo=gear.RAarrow,
        head="Mpaca's Cap",
        neck="Samurai's Nodowa +2",
        ear1="Thrud Earring",
        ear2="Ishvara Earring",
        body="Nyame Mail",
        legs="Nyame Flanchard",
        hands="Nyame Gauntlets",
        ring1="Ilabrat Ring",
        ring2="Regal Ring",
        waist="Eschan Stone",
    }

    sets.precast.WS['Apex Arrow'] = set_combine(sets.precast.WS['Namas Arrow'], {
        neck="Breeze Gorget",
        body="Nyame Mail",
        ring2="Regal Ring"
    })

    sets.precast.WS['Tachi: Fudo'] = set_combine(sets.precast.WS, {
        head="Mpaca's Cap",
        ammo="Knobkierrie",
        neck="Samurai's Nodowa +2",
        waist="Sailfi Belt +1",
    })

    sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, {
        head="Mpaca's Cap",
        neck="Samurai's Nodowa +2",
        waist="Sailfi Belt +1",
    })

    sets.precast.WS['Tachi: Jinpu'] = {
        ammo="Knobkierrie",
        head="Nyame Helm",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Sibyl Scarf",
        waist="Eschan Stone",
        left_ear="Thrud Earring",
        right_ear={ name="Moonshade Earring", augments={'TP Bonus +250',}},
        left_ring="Epaminondas's Ring",
        right_ring="Cornelia's Ring",
        back={ name="Smertrios's Mantle", augments={'STR+20','WSD+10%'}},
    }

    --------------------------------------
    -- Idle sets
    --------------------------------------
    sets.idle = {
        ammo="Staunch Tathlum +1",
        head="Wakido Kabuto +3",
        body="Kasuga Domaru +3",
        hands="Nyame Gauntlets",
        legs="Kasuga Haidate +2",
        feet="Nyame Sollerets",
        neck="Rep. Plat. Medal",
        waist="Plat. Mog. Belt",
        left_ear="Alabaster Earring",
        right_ear="Infused Earring",
        left_ring="Chirich Ring +1",
        right_ring="Chirich Ring +1",
        back={ name="Smertrios's Mantle", augments={'DEX+20','DA+10'}},
    }

    --------------------------------------
    -- Engaged sets
    --------------------------------------
    sets.engaged = {
        ammo="Aurgelmir Orb",
        head="Kasuga Kabuto +2",
        body="Kasuga Domaru +3",
        hands="Wakido Kote +4",
        legs="Kasuga Haidate +2",
        feet="Tatena. Sune. +1",
        neck="Moonbeam Nodowa",
        waist="Sailfi Belt +1",
        left_ear="Telos Earring",
        right_ear="Kasuga Earring",
        left_ring="Niqmaddu Ring",
        right_ring="Chirich Ring +1",
        back="Takaha Mantle",
    }
	
	    sets.engaged.acc = {
    ammo="Aurgelmir Orb",
    head="Kasuga Kabuto +2",
    body="Kasuga Domaru +3",
    hands="Wakido Kote +4",
    legs="Kasuga Haidate +2",
    feet="Wakido Sune. +4",
    neck="Null Loop",
    waist="Null Belt",
    left_ear="Telos Earring",
    right_ear="Digni. Earring",
    left_ring="Regal Ring",
    right_ring="Chirich Ring +1",
    back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+4','"Dbl.Atk."+10',}},
}
	
	    sets.engaged.def = {
    ammo="Aurgelmir Orb",
    head="Kasuga Kabuto +2",
    body="Kasuga Domaru +3",
    hands="Mpaca's Gloves",
    legs="Kasuga Haidate +2",
    feet="Mpaca's Boots",
    neck="Null Loop",
    waist="Null Belt",
	left_ear="Alabaster Earring",
    right_ear="Telos Earring",
    left_ring="Niqmaddu Ring",
    right_ring="Chirich Ring +1",
    back={ name="Takaha Mantle", augments={'STR+4','"Zanshin"+5','"Store TP"+2',}},
}
end

-------------------------------------------------------------------------------------------------------------------
-- Yoichinoyumi Lock Logic
-------------------------------------------------------------------------------------------------------------------
function check_bow_lock()
    if player.equipment.range == "Yoichinoyumi" then
        disable('range','ammo')
    else
        enable('range','ammo')
    end
end

function job_aftercast(spell, action, spellMap, eventArgs)
    check_bow_lock()
end

function job_buff_change(buff, gain)
    check_bow_lock()
end

function customize_idle_set(idleSet)
    check_bow_lock()
    if player.hpp < 90 and sets.idle.Regen then
        idleSet = set_combine(idleSet, sets.idle.Regen)
    end
    return idleSet
end

-------------------------------------------------------------------------------------------------------------------
-- Status change / utility
-------------------------------------------------------------------------------------------------------------------
function job_status_change(newStatus, oldStatus, eventArgs)
    if newStatus == 'Engaged' then
        if player.inventory['Eminent Arrow'] then
            gear.RAarrow.name = 'Eminent Arrow'
        elseif player.inventory['Tulfaire Arrow'] then
            gear.RAarrow.name = 'Tulfaire Arrow'
        elseif player.equipment.ammo == 'empty' then
            add_to_chat(122, 'No more Arrows!')
        end
    elseif newStatus == 'Idle' then
        determine_idle_group()
    end
    check_bow_lock()
end

function job_update(cmdParams, eventArgs)
    get_combat_form()
    update_melee_groups()
    check_bow_lock()
end

-------------------------------------------------------------------------------------------------------------------
-- Misc helpers
-------------------------------------------------------------------------------------------------------------------
function determine_idle_group()
    classes.CustomIdleGroups:clear()
end

function get_combat_form()
end

function update_melee_groups()
    classes.CustomMeleeGroups:clear()
    if player.equipment.main == 'Amanomurakumo' and state.YoichiAM and state.YoichiAM.value then
        classes.CustomMeleeGroups:clear()
    elseif player.equipment.main == 'Kogarasumaru' then
        if buffactive['Aftermath: Lv.3'] then
            classes.CustomMeleeGroups:append('AM3')
        end
    else
        if buffactive['Aftermath'] then
            classes.CustomMeleeGroups:append('AM')
        end
    end
end

function select_default_macro_book()
    if player.sub_job == 'WAR' then
        set_macro_page(1, 1)
    elseif player.sub_job == 'DNC' then
        set_macro_page(1, 2)
    else
        set_macro_page(1, 1)
    end
end
