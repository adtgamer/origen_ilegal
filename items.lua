--* Origen Inventory or qb-core *--
['packaged_weed'] 			= {["name"] = "packaged_weed", 		["label"] = "Gram of weed",             ["weight"] = 0, 		["type"] = "item", 		["image"] = "packaged_weed.png",           ["unique"] = false, 		  ["useable"] = true, 	  ["shouldClose"] = false,   ["combinable"] = nil,   ["description"] = "Un gramo de marihuana procesada, lista para liar"},
["meth_bag"] 				= {["name"] = "meth_bag", 			["label"] = "Bag of meth", 		        ["weight"] = 100, 		["type"] = "item", 		["image"] = "meth10g.png", 			       ["unique"] = false, 		  ["useable"] = true, 	  ["shouldClose"] = true,    ["combinable"] = nil,   ["description"] = "Una bolsa con varias pastillas de metanfetamina"},
["cocaine_bag"] 			= {["name"] = "cocaine_bag", 		["label"] = "Decoration figure", 	    ["weight"] = 100, 		["type"] = "item", 		["image"] = "actionfigure.png", 		   ["unique"] = false, 		  ["useable"] = true, 	  ["shouldClose"] = true,    ["combinable"] = nil,   ["description"] = "Una simple figura de decoración"},
["graffiti"] 				= {["name"] = "graffiti", 			["label"] = "Graffiti", 		        ["weight"] = 100, 		["type"] = "item", 		["image"] = "graffiti.png", 		       ["unique"] = false, 		  ["useable"] = true, 	  ["shouldClose"] = true,    ["combinable"] = nil,   ["description"] = "Un bote de pintura en aerosol"},
["graffiti_cleaner"] 		= {["name"] = "graffiti_cleaner", 	["label"] = "Graffiti", 		        ["weight"] = 100, 		["type"] = "item", 		["image"] = "graffiti_cleaner.png", 	   ["unique"] = false, 		  ["useable"] = true, 	  ["shouldClose"] = true,    ["combinable"] = nil,   ["description"] = "Disolvente para limpiar graffitis"},
["mapterritories"] 		    = {["name"] = "mapterritories", 	["label"] = "Territory Map", 		    ["weight"] = 100, 		["type"] = "item", 		["image"] = "mapterritories.png", 		   ["unique"] = false, 		  ["useable"] = true, 	  ["shouldClose"] = true,    ["combinable"] = nil,   ["description"] = "Mapa de tus territorios"},
['instant_camera']          = {['name'] = 'instant_camera',     ['label'] = 'Instant camera',           ['weight'] = 0,         ['type'] = 'item',      ['image'] = 'polaroid.png',                ['unique'] = true,         ['useable'] = true,     ['shouldClose'] = false,   ['combinable'] = nil,   ['description'] = 'A simple camera designed to take photos at a crime scene'},
['photo']                   = {['name'] = 'photo',              ['label'] = 'Photo',                    ['weight'] = 0,         ['type'] = 'item',      ['image'] = 'polaroid.png',                ['unique'] = true,         ['useable'] = true,     ['shouldClose'] = false,   ['combinable'] = nil,   ['description'] = 'A simple camera designed to take photos at a crime scene'},
['ilegal_cad']              = {['name'] = 'ilegal_cad',         ['label'] = 'Tablet',                   ['weight'] = 100,       ['type'] = 'item',      ['image'] = 'ilegal_cad.png',              ['unique'] = true,         ['useable'] = true,     ['shouldClose'] = false,   ['combinable'] = nil,   ['description'] = 'A simple camera designed to take photos at a crime scene'},

--* ESX *--
INSERT INTO `items` (`name`, `label`, `weight`, `rare`, `can_remove`) VALUES
('packaged_weed', 'Gram of weed', 1, 0, 1),
('meth_bag', 'Bag of meth', 1, 0, 1),
('cocaine_bag', 'Decoration figure', 1, 0, 1),
('graffiti', 'Graffiti', 1, 0, 1),
('photo', 'Photo', 1, 0, 1),
('mapterritories', 'Mapa de territorios', 1, 0, 1),
('graffiti_cleaner', 'Graffiti Cleaner', 1, 0, 1);
('instant_camera', 'Instant camera', 1, 0, 1);
('ilegal_cad', 'Tablet', 1, 0, 1);

ALTER TABLE users
ADD COLUMN image LONGTEXT;

--* OX Inventory
['packaged_weed'] = {
    label = '',
    weight = 100,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.packaged_weed',
    }
},
['instant_camera'] = {
    label = 'Instant camera',
    weight = 0,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.instant_camera',
    }
},
['meth_bag'] = {
    label = 'Bag of meth',
    weight = 100,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.meth_bag',
    }
},
['cocaine_bag'] = {
    label = 'Cocaine bag',
    weight = 100,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.cocaine_bag',
    }
},
['graffiti'] = {
    label = 'Graffiti',
    weight = 100,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.graffiti',
    }
},
['graffiti_cleaner'] = {
    label = 'Graffiti cleaner',
    weight = 100,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.graffiti_cleaner',
    }
},
['mapterritories'] = {
    label = 'Territory map',
    weight = 100,
    stack = true,
    close = true,
    server = {
        export = 'origen_ilegal.mapterritories',
    }
},
['photo'] = {
    label = 'Photo',
    weight = 100,
    stack = false,
    close = true,
    server = {
        export = 'origen_ilegal.photo',
    }
},
['ilegal_cad'] = {
    label = 'Tablet',
    weight = 100,
    stack = false,
    close = true,
    server = {
        export = 'origen_ilegal.ilegal_cad',
    }
},