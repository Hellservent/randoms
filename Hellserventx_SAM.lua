

return {
  ["postcombat"] = {},
  ["engage_distance"] = 8,
  ["trusts"] = {},
  ["precombat"] = {},

  ["combat"] = {
    -- 1) Opener: Fudo @ ≥3000 TP to activate Aftermath: Lv.3
	

    -- 2) Spam Fudo once AM3 is active
    [1] = {
      ['prefix'] = '/weaponskill',
      ['name'] = 'Impulse Drive',
      ['target'] = 't',
      ['conditions'] = {
        {['condition'] = 'tpgt', ['value'] = 2000},
      },
    },

    -- 3) Meditate for TP regen
    [2] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Meditate',
      ['target'] = 'me',
      ['conditions'] = {
        {['condition'] = 'ready'},
        {['condition'] = 'tplt', ['value'] = 2000},
      },
    },

    -- 4) Hasso upkeep
    [3] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Hasso',
      ['target'] = 'me',
      ['conditions'] = {
        {['condition'] = 'ready'},
        {['condition'] = 'absent', ['value'] = 'Hasso'},
      },
    },

    -- 5) Jump for TP
    [4] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Jump',
      ['target'] = 't',
      ['conditions'] = {
        {['condition'] = 'ready'},
      },
    },

    -- 6) High Jump for TP
    [5] = {
      ['prefix'] = '/jobability',
      ['name'] = 'High Jump',
      ['target'] = 't',
      ['conditions'] = {
        {['condition'] = 'ready'},
      },
    },

    -- 7) Sekkanoki for free WS
    [6] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Sekkanoki',
      ['target'] = 'me',
      ['conditions'] = {
        {['condition'] = 'ready'},
      },
    },

    -- 8) Sengikori for WS boost
    [7] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Sengikori',
      ['target'] = 'me',
      ['conditions'] = {
        {['condition'] = 'ready'},
      },
    },

    -- 9) Hagakure to lower Fudo TP cost
    [8] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Hagakure',
      ['target'] = 'me',
      ['conditions'] = {
        {['condition'] = 'ready'},
        {['condition'] = 'tpgt', ['value'] = 1500},
      },
    },
  },

  ["noncombat"] = {
    [1] = {
      ['prefix'] = '/jobability',
      ['name'] = 'Hasso',
      ['target'] = 'me',
      ['conditions'] = {
        {['condition'] = 'absent', ['value'] = 'Hasso'},
      },
    },
  },
}