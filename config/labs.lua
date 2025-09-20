Config.EnableWeedDestruction = false -- If activated, the weed will be destroyed if it has not been collected within a certain time.

Config.DeleteOldLabInZone = false -- If activated, the old lab will be deleted when you buy a new one in the same zone.

Config.Labs = {
    ["weed"] = {
        coords = vector4(1066.2063, -3183.4253, -39.1635, 92.9268),
        laptop = vector4(1044.5106, -3194.8826, -38.1580, 268.2953),
        final_item = "packaged_weed", -- Item to be collected when the lab is finished
        Prices = {
            lab = 10000,
            plant = 10000,
            dry = 15000,
            cams = 20000,
            ultraviolet = 20000,
            ventilation = 25000,
            security = 30000,
            replant = 500
        },
        Plants_time = {
            ["small"] = 5, -- Segundos / 2 hora (Durante la primera no podrás cortarla)
            ["medium"] = 5, -- Segundos / 2 horas
            ["full"] = 5 -- Segundos / 1 dia
        },
        DefaultIPL = {
            plants = {}
        },
        DefaultExistences = {
            ["cutted"] = {
                amount = 0,
                max = 500
            },
            ["dryed"] = {
                amount = 0,
                max = 500
            },
            ["packaged_weed"] = {
                amount = 0,
                max = 500,
                final = true
            }
        },
        Cameras = {
            {
                coords = vector3(1059.51, -3180.5, -35.74),
                rotation = vector3(-45.0, 0.0, 228.0),
            },
            {
                coords = vector3(1064.53, -3203.36, -37.03),
                rotation = vector3(-20.0, 0.0, 73.0),
            },
            {
                coords = vector3(1045.57, -3206.87, -35.60),
                rotation = vector3(-30.0, 0.0, 62.0),
            },
            {
                coords = vector3(1045.17, -3197.49, -35.22),
                rotation = vector3(-40.0, 0.0, 124.0),
            },
            {
                coords = vector3(1045.08, -3193.49, -35.22),
                rotation = vector3(-40.0, 0.0, 135.92),
            },
            {
                coords = vector3(1038.85, -3197.48, -35.22),
                rotation = vector3(-40.0, 0.0, 272.0),
            },
        },
        Amounts = {
            Cut = { 
                ["small"] = 5, -- Unidades
                ["medium"] = 7, -- Unidades
                ["full"] = 10 -- Unidades
            },
            Upgrades = {
                Ventilation = 10, -- %
                Ultraviolet = 10, -- %
            }
        },
        Cooldowns = {
            ["dry"] = 5, -- Segundos / 2 horas
            ["package"] = 5, -- Segundos / 3 horas
        },
        Guards = {
            vector4(1064.9169, -3189.0989, -40.1605, 106.2007),
            vector4(1062.3600, -3190.9810, -39.1614, 6.3856),
            vector4(1047.9236, -3202.2930, -39.0112, 269.2859),
            vector4(1048.1027, -3206.9885, -39.0530, 269.3907)
        }
    },
    ["meth"] = {
        coords = vector4(996.9835, -3200.7805, -36.3937, 289.5898),
        laptop = vector4(1002.0104, -3194.8918, -38.9931, 356.9845),
        final_item = "meth_bag", -- Item to be collected when the lab is finished
        Prices = {
            lab = 10000,
            worker = 10000,
            cams = 20000,
            security = 30000,
            basic = 5000,
            upgrade = 10000,
            renew = 500
        },
        Workers_time = {
            ["working"] = 5, -- Segundos / 4 horas
            ["collectable"] = 5 -- Segundos / 1 dia
        },
        DefaultIPL = {
            workers = {},
        },
        DefaultExistences = {
            ["chemicals"] = {
                amount = 0,
                max = 500
            },
            ["meth"] = {
                amount = 0,
                max = 500
            },
            ["meth_bag"] = {
                amount = 0,
                max = 500,
                final = true
            }
        },
        Cameras = {
            {
                coords = vector3(998.23, -3194.66, -35.23),
                rotation = vector3(-30.0, 0.0, 180.0),
            },
            {
                coords = vector3(1017.59, -3193.82, -34.85),
                rotation = vector3(-45.0, 0.0, 132.0),
            },
            {
                coords = vector3(1018.7, -3200.73, -34.95),
                rotation = vector3(-35.0, 0.0, 90.0),
            },
            {
                coords = vector3(996.56, -3195.15, -34.81),
                rotation = vector3(-25.0, 0.0, 256.0),
            }
        },
        Amounts = {
            ["Collect"] = 10, -- Unidades
            ["Upgrade"] = 50, -- %
        },
        Cooldowns = {
            ["cook"] = 5, -- Segundos / 2 horas
            ["package"] = 5, -- Segundos / 3 horas
        },
        Guards = {
            vector4(998.4254, -3200.3564, -38.9931, 291.9341),
            vector4(1017.0676, -3195.5256, -38.9931, 116.6297),
            vector4(1016.5683, -3201.3574, -38.9932, 63.1275)
        },
        Workers = {
            {
                coords = vector4(1005.7641, -3200.3062, -38.5193, 180.2015),
                anim = {
                    type = "scene",
                    offset = vector3(-4.88, -1.95, 0.4),
                    dict = "anim@amb@business@meth@meth_monitoring_cooking@cooking@",
                    anim = "chemical_pour_short_cooker",
                    props = {
                        "bkr_prop_meth_ammonia",
                        "bkr_prop_fakeid_clipboard_01a",
                        "bkr_prop_fakeid_penclipboard",
                        "bkr_prop_meth_sacid",
                    },
                    propsanims = {
                        "chemical_pour_short_ammonia",
                        "chemical_pour_short_clipboard",
                        "chemical_pour_short_pencil",
                        "chemical_pour_short_sacid",
                    },
                }
            },
            {
                coords = vector4(1010.4789, -3200.0154, -38.9932, 1.4351),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                }
            },
            {
                coords = vector4(1011.4965, -3194.8867, -38.9931, 355.0668),
                anim = {
                    type = "scene",
                    offset = vector3(4.48, 1.7, 1.0),
                    dict = "anim@amb@business@meth@meth_smash_weight_check@",
                    anim = "break_weigh_v3_char01",
                    props = {
                        "bkr_prop_meth_bigbag_04a",
                        "bkr_prop_meth_bigbag_03a",
                        "bkr_prop_fakeid_clipboard_01a",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_fakeid_penclipboard",
                        "bkr_prop_coke_scale_01",
                        "bkr_prop_meth_scoop_01a",
                    },
                    propsanims = {
                        "break_weigh_v3_box01",
                        "break_weigh_v3_box01^1",
                        "break_weigh_v3_clipboard",
                        "break_weigh_v3_methbag01",
                        "break_weigh_v3_methbag01^1",
                        "break_weigh_v3_methbag01^2",
                        "break_weigh_v3_methbag01^3",
                        "break_weigh_v3_methbag01^4",
                        "break_weigh_v3_methbag01^5",
                        "break_weigh_v3_methbag01^6",
                        "break_weigh_v3_pen",
                        "break_weigh_v3_scale",
                        "break_weigh_v3_scoop", 
                    },
                }
            },
            {
                coords = vector4(1002.8833, -3199.8708, -38.9931, 127.2259),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                }
            },
            {
                coords = vector4(1013.9440, -3194.8628, -38.9931, 0.7088),
                anim = {
                    type = "scene",
                    offset = vector3(4.48, 1.7, 1.0),
                    dict = "anim@amb@business@meth@meth_smash_weight_check@",
                    anim = "break_weigh_v3_char01",
                    props = {
                        "bkr_prop_meth_bigbag_04a",
                        "bkr_prop_meth_bigbag_03a",
                        "bkr_prop_fakeid_clipboard_01a",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_fakeid_penclipboard",
                        "bkr_prop_coke_scale_01",
                        "bkr_prop_meth_scoop_01a",
                    },
                    propsanims = {
                        "break_weigh_v3_box01",
                        "break_weigh_v3_box01^1",
                        "break_weigh_v3_clipboard",
                        "break_weigh_v3_methbag01",
                        "break_weigh_v3_methbag01^1",
                        "break_weigh_v3_methbag01^2",
                        "break_weigh_v3_methbag01^3",
                        "break_weigh_v3_methbag01^4",
                        "break_weigh_v3_methbag01^5",
                        "break_weigh_v3_methbag01^6",
                        "break_weigh_v3_pen",
                        "break_weigh_v3_scale",
                        "break_weigh_v3_scoop", 
                    },
                }
            },
            {
                coords = vector4(1006.0049, -3197.6848, -38.9931, 266.7216),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                }
            },
            {
                coords = vector4(1011.1752, -3196.3889, -38.9931, 176.1136),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                }
            },
            {
                coords = vector4(1015.9426, -3194.9548, -38.9931, 1.1779),
                anim = {
                    type = "scene",
                    offset = vector3(4.48, 1.7, 1.0),
                    dict = "anim@amb@business@meth@meth_smash_weight_check@",
                    anim = "break_weigh_v3_char01",
                    props = {
                        "bkr_prop_meth_bigbag_04a",
                        "bkr_prop_meth_bigbag_03a",
                        "bkr_prop_fakeid_clipboard_01a",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_meth_openbag_02",
                        "bkr_prop_fakeid_penclipboard",
                        "bkr_prop_coke_scale_01",
                        "bkr_prop_meth_scoop_01a",
                    },
                    propsanims = {
                        "break_weigh_v3_box01",
                        "break_weigh_v3_box01^1",
                        "break_weigh_v3_clipboard",
                        "break_weigh_v3_methbag01",
                        "break_weigh_v3_methbag01^1",
                        "break_weigh_v3_methbag01^2",
                        "break_weigh_v3_methbag01^3",
                        "break_weigh_v3_methbag01^4",
                        "break_weigh_v3_methbag01^5",
                        "break_weigh_v3_methbag01^6",
                        "break_weigh_v3_pen",
                        "break_weigh_v3_scale",
                        "break_weigh_v3_scoop", 
                    },
                }
            }
        }
    },
    ["coke"] = {
        coords = vector4(1088.6075, -3187.6018, -38.9934, 174.4182),
        laptop = vector4(1087.0756, -3194.2019, -38.9934, 94.9825),
        final_item = "cocaine_bag", -- Item to be collected when the lab is finished
        Prices = {
            lab = 10000,
            worker = 10000,
            cams = 20000,
            security = 30000,
            upgrade = 10000,
            renew = 500
        },
        Workers_time = {
            ["working"] = 5, -- Segundos / 4 horas
            ["collectable"] = 5 -- Segundos / 1 dia
        },
        DefaultIPL = {
            workers = {},
        },
        DefaultExistences = {
            ["cocaine_uncut"] = {
                amount = 0,
                max = 500
            },
            ["cocaine"] = {
                amount = 0,
                max = 500
            },
            ["cocaine_bag"] = {
                amount = 0,
                max = 500,
                final = true
            }
        },
        Cameras = {
            {
                coords = vector3(1090.84, -3191.41, -37.20),
                rotation = vector3(-35.0, 0.0, 40.0),
            },
            {
                coords = vector3(1086.3690, -3199.7483, -37.20),
                rotation = vector3(-25.0, 0.0, 311.10),
            },
            {
                coords = vector3(1097.6462, -3192.7954, -37.20),
                rotation = vector3(-25.0, 0.0, 140.10),
            },
            {
                coords = vector3(1102.25, -3195.12, -37.20),
                rotation = vector3(-30.0, 0.0, 150.10),
            },
            {
                coords = vector3(1098.94, -3199.26, -37.20),
                rotation = vector3(-30.0, 0.0, 330.10),
            }
        },
        Amounts = {
            ["Collect"] = 10, -- Unidades
            ["Upgrade"] = 50, -- %
        },
        Cooldowns = {
            ["cook"] = 5, -- Segundos / 2 horas
            ["package"] = 5, -- Segundos / 3 horas
        },
        Guards = {
            vector4(1087.4246, -3199.1692, -38.9935, 327.5649),
            vector4(1097.1201, -3199.3770, -38.9934, 37.6884),
            vector4(1097.3964, -3193.1243, -38.9934, 126.1585),
            vector4(1103.4698, -3195.8191, -38.9934, 90.3977),
        },
        Workers = {
            {
                coords = vector4(1090.4222, -3194.9236, -38.9935, 183.3487),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1101.2123, -3198.7847, -38.9935, 179.6659),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_packing_hi@",
                    anim = "full_cycle_v3_pressoperator",
                    offset = vector3(7.663, -2.222, 1.0),
                    props = {
                        'bkr_prop_coke_fullscoop_01a',
                        'bkr_prop_coke_doll',
                        'bkr_prop_coke_boxedDoll',
                        'bkr_prop_coke_dollCast',
                        'bkr_prop_coke_dollCast',
                        'bkr_prop_coke_dollCast',
                        'bkr_prop_coke_dollCast',
                        'bkr_prop_coke_dollmould',
                        'bkr_prop_coke_fullmetalbowl_02',
                        'bkr_prop_coke_press_01b',      
                        'bkr_prop_coke_dollboxfolded',
                    },
                    propsanims = {
                        'full_cycle_v3_scoop',
                        'full_cycle_v3_cocdoll',
                        'full_cycle_v3_boxedDoll',  
                        'full_cycle_v3_dollcast',
                        'full_cycle_v3_dollCast^1',
                        'full_cycle_v3_dollCast^2',
                        'full_cycle_v3_dollCast^3',
                        'full_cycle_v3_dollmould',
                        'full_cycle_v3_cocbowl',
                        'full_cycle_v3_cokePress',
                        'full_cycle_v3_FoldedBox',
                    },
                }
            },
            {
                coords = vector4(1090.3982, -3196.6477, -38.9935, 0.3730),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1093.0302, -3196.5857, -38.9935, 5.3324),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1093.0072, -3194.9233, -38.9935, 180.2331),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1095.4297, -3194.8225, -38.9935, 180.6467),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1095.4099, -3196.6360, -38.9935, 357.3761),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1099.6014, -3194.1465, -38.9935, 91.7789),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            },
            {
                coords = vector4(1101.8702, -3193.7192, -38.9935, 359.1841),
                anim = {
                    type = "scene",
                    dict = "anim@amb@business@coc@coc_unpack_cut_left@",
                    anim = "coke_cut_v5_coccutter",
                    offset = vector3(1.85, 0.57, -0.64),
                    rotation = 172.74,
                    props = {
                        'bkr_prop_coke_bakingsoda_o',
                        'prop_cs_credit_card',
                        'prop_cs_credit_card'
                    },
                    propsanims = {
                        'coke_cut_v5_bakingsoda',
                        'coke_cut_v5_creditcard',
                        'coke_cut_v5_creditcard^1',
                    },
                }
            }
        }
    },
    ["bunker"] = {
        coords = vector4(892.2524, -3245.8599, -98.2660, 85.2783),
        laptop = vector4(908.6752, -3207.3086, -97.1880, 178.7403),
        Prices = {
            lab = 10000,
            worker = 30000,
            cams = 20000,
            security = 30000,
            isolation = 30000,
            upgrade = 50000,
            renew = 4000
        },
        Workers_time = {
            ["working"] = 5, -- Segundos / 6 horas
            ["collectable"] = 5 -- Segundos / 1 dia
        },
        DefaultIPL = {
            workers = {},
        },
        DefaultExistences = {
            ["materials"] = {
                amount = 0,
                max = 500
            },
            ["parts"] = {
                amount = 0,
                max = 1500
            }
        },
        Cameras = {
            {
                coords = vector3(864.36, -3244.67, -94.24),
                rotation = vector3(-25.0, 0.0, 270.0),
            },
            {
                coords = vector3(918.01, -3237.41, -96.5),
                rotation = vector3(-15.0, 0.0, 84.0),
            },
            {
                coords = vector3(915.84, -3226.96, -96.5),
                rotation = vector3(-15.0, 0.0, 71.0),
            },
            {
                coords = vector3(917.5, -3212.51, -96.61),
                rotation = vector3(-15.0, 0.0, 103.11)
            },
            {
                coords = vector3(907.56, -3202.76, -95.32),
                rotation = vector3(-25.0, 0.0, 150.0),
            },
            {
                coords = vector3(885.08, -3204.5, -95.99),
                rotation = vector3(-25.0, 0.0, 220.57),
            },
            {
                coords = vector3(894.88, -3196.97, -96.2),
                rotation = vector3(-15.0, 0.0, 160.57),
            },
            {
                coords = vector3(886.18, -3197.97, -96.2),
                rotation = vector3(-15.0, 0.0, 145.57),
            },
            {
                coords = vector3(905.19, -3212.95, -95.4),
                rotation = vector3(-25.0, 0.0, 225.57),
            },
            {
                coords = vector3(889.63, -3222.51, -96.37),
                rotation = vector3(-25.0, 0.0, 259.57),
            }
        },
        Amounts = {
            ["Collect"] = 10, -- Unidades
            ["Upgrade"] = 50, -- %
            ["Isolation"] = 10, -- %
        },
        Cooldowns = {
            ["build"] = 5, -- Segundos / 2 horas
            ["package"] = 5, -- Segundos / 3 horas
        },
        Guards = {
            vector4(898.2515, -3239.6311, -98.3782, 100.8144),
            vector4(900.3499, -3235.6831, -98.2943, 131.5154),
            vector4(875.7585, -3205.7578, -97.1404, 89.0470),
            vector4(876.1085, -3202.7942, -96.9587, 87.7286),
            vector4(889.8890, -3191.2097, -97.0326, 94.5863),
            vector4(898.5068, -3201.1592, -98.1962, 87.8426),
            vector4(905.3091, -3211.5869, -98.2215, 201.1397),
            vector4(911.3450, -3211.3813, -98.2227, 85.2066),
            vector4(914.2646, -3215.2124, -98.2531, 274.7991),
            vector4(916.2272, -3235.6733, -98.2944, 91.3192),
            vector4(916.2464, -3239.4595, -98.2944, 84.5615),
        },
        Workers = {
            {
                coords = vector4(884.0244, -3206.7080, -98.1962, 82.9387),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                }
            },
            {
                coords = vector4(899.1664, -3223.7305, -98.2634, 25.6884),
                anim = {
                    type = "normal",
                    dict = "mini@repair",
                    anim = "fixing_a_ped"
                }
            },
            {
                coords = vector4(892.0477, -3211.5896, -98.2015, 212.5604),
                anim = {
                    type = "normal",
                    dict = "anim@heists@prison_heiststation@cop_reactions",
                    anim = "cop_b_idle"
                }
            },
            {
                coords = vector4(890.4282, -3202.4246, -98.1962, 93.2635),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                } 
            },
            {
                coords = vector4(885.1172, -3200.1943, -98.1962, 48.1198),
                anim = {
                    type = "normal",
                    dict = "mini@repair",
                    anim = "fixing_a_ped"
                }
            },
            {
                coords = vector4(896.7772, -3217.5349, -98.2267, 63.0173),
                anim = {
                    type = "normal",
                    dict = "mini@repair",
                    anim = "fixing_a_ped"
                }
            },
            {
                coords = vector4(905.8801, -3230.5339, -98.2944, 182.7405),
                anim = {
                    type = "normal",
                    dict = "mini@repair",
                    anim = "fixing_a_ped"
                }
            },
            {
                coords = vector4(910.0258, -3222.2839, -98.2660, 285.9070),
                anim = {
                    type = "normal",
                    dict = "mini@repair",
                    anim = "fixing_a_ped"
                }
            },
            {
                coords = vector4(891.0698, -3197.3503, -98.1962, 33.9649),
                anim = {
                    type = "scenario",
                    anim = "WORLD_HUMAN_CLIPBOARD"
                }
            },
            {
                coords = vector4(888.6465, -3212.9001, -98.1966, 209.7225),
                anim = {
                    type = "normal",
                    dict = "anim@heists@prison_heiststation@cop_reactions",
                    anim = "cop_b_idle"
                }
            },
        }
    }
}

Config.BunkerWeapons = { -- A tener en cuenta el nivel MÁXIMO es el 30 y el mínimo el 0
    {
        weapon = "weapon_snspistol",
        parts = 30,
        level = 0,
        experience = 12,
        needtime = 60 -- Segundos
    },
    {
        weapon = "weapon_vintagepistol",
        parts = 50,
        level = 0,
        experience = 18,
        needtime = 120 -- Segundos
    },
    {
        weapon = "weapon_pistol",
        parts = 60,
        level = 0,
        experience = 24,
        needtime = 180 -- Segundos
    },
    {
        weapon = "weapon_pistol50",
        parts = 80,
        level = 3,
        experience = 30,
        needtime = 240 -- Segundos
    },
    {
        weapon = "weapon_heavypistol",
        parts = 80,
        level = 3,
        experience = 30,
        needtime = 300 -- Segundos
    },
    {
        weapon = "weapon_appistol",
        parts = 130,
        level = 4,
        experience = 35,
        needtime = 360 -- Segundos
    },
    {
        weapon = "weapon_microsmg",
        parts = 70,
        level = 4,
        experience = 38,
        needtime = 360 -- Segundos
    },
    {
        weapon = "weapon_minismg",
        parts = 70,
        level = 4,
        experience = 38,
        needtime = 360 -- Segundos
    },
    {
        weapon = "weapon_assaultrifle",
        parts = 150,
        level = 5,
        experience = 43,
        needtime = 420 -- Segundos
    },
    {
        weapon = "weapon_gusenberg",
        parts = 170,
        level = 6,
        experience = 47,
        needtime = 480 -- Segundos
    },
    {
        weapon = "weapon_sawnoffshotgun",
        parts = 80,
        level = 4,
        experience = 51,
        needtime = 420 -- Segundos
    },
    {
        weapon = "weapon_mg",
        parts = 230,
        level = 6,
        experience = 57,
        needtime = 540 -- Segundos
    },
    {
        weapon = "weapon_stickybomb",
        parts = 500,
        level = 7,
        experience = 100,
        needtime = 900 -- Segundos
    },
    {
        weapon = "weapon_rpg",
        parts = 1500,
        level = 7,
        experience = 100,
        needtime = 900 -- Segundos
    },
}

table.sort(Config.BunkerWeapons, function(a, b)
    return a.level < b.level
end)

Citizen.CreateThread(function()
    for i = 1, #Config.BunkerWeapons do
        local item = Internal.GetItemData(Config.BunkerWeapons[i].weapon:lower())
    
        if item then
            Config.BunkerWeapons[i].image = item.image or item.name .. ".png"
            Config.BunkerWeapons[i].label = item.label
            if Config.BunkerWeapons[i].level == 0 then
                Config.BunkerWeapons[i].level_label = Config.Gangs.Activity["weapons"].levels[1]
            else
                Config.BunkerWeapons[i].level_label = Config.Gangs.Activity["weapons"].levels[Config.BunkerWeapons[i].level]
            end
        end
    end
end)
