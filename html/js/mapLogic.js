const center_x = 117.3;
const center_y = 172.8;
const scale_x = 0.02072;
const scale_y = 0.0205;

CUSTOM_CRS = L.extend({}, L.CRS.Simple, {
	projection: L.Projection.LonLat,
	scale: function (zoom) {
		return Math.pow(2, zoom);
	},
	zoom: function (sc) {
		return Math.log(sc) / 0.6931471805599453;
	},
	distance: function (pos1, pos2) {
		var x_difference = pos2.lng - pos1.lng;
		var y_difference = pos2.lat - pos1.lat;
		return Math.sqrt(x_difference * x_difference + y_difference * y_difference);
	},
	transformation: new L.Transformation(scale_x, center_x, -scale_y, center_y),
	infinite: true
});

var mapStatic2 = L.tileLayer('img/mapStyles/{z}/{x}/{y}.jpg', {
	minZoom: 0,
	maxZoom: 5,
	noWrap: true,
	id: 'styleAtlas map 2'
});

var mapStatic3 = L.tileLayer('img/mapStyles/{z}/{x}/{y}.jpg', {
	minZoom: 0,
	maxZoom: 5,
	noWrap: true,
	id: 'styleAtlas map 3'
});

var TerritoriesGroup = L.layerGroup();
var TerritoriesItemGroup = L.layerGroup();

let territorios = [];
let territoriosItem = [];

let Blips = {};
let BlipsItem = {};

let Circles = {};
let CirclesItem = {};

var Icons = {
	Territories: TerritoriesGroup
};

var IconsItem = {
	Territories: TerritoriesItemGroup
};

var mapTerritorios;
var mapTerritorios2;

let pendingblips = {};

function cargarMapaTerritorios() {
	// mapTerritorios = null;

	if (!mapTerritorios) {
		mapTerritorios = L.map('mapTerritorios', {
			crs: CUSTOM_CRS,
			minZoom: 1.5,
			maxZoom: 5,
			boxZoom: false,
			maxNativeZoom: 5,
			preferCanvas: true,
			layers: [mapStatic2, Icons['Territories']],
			center: [1500, 300],
			zoom: 1.5,
			zoomControl: false,
			maxBoundsViscosity: 1.0,
			tms: false,
			noWrap: true
		});
	} else {
		clearTerritories();
	}

	setTimeout(() => {
		mapTerritorios.invalidateSize();
		var southWest = mapTerritorios.unproject([0, 8192], mapTerritorios.getMaxZoom());
		var northEast = mapTerritorios.unproject([8192, 0], mapTerritorios.getMaxZoom());
		var bounds = L.latLngBounds(southWest, northEast);
		mapTerritorios.setMaxBounds(bounds);
	}, 501);
}

function cargarMapaTerritoriosItem() {
	if (!mapTerritorios2) {
		mapTerritorios2 = L.map('mapTerritoriosItem', {
			crs: CUSTOM_CRS,
			minZoom: 1.5,
			maxZoom: 5,
			boxZoom: false,
			maxNativeZoom: 5,
			preferCanvas: true,
			layers: [mapStatic3, IconsItem['Territories']],
			center: [1500, 300],
			zoom: 1.5,
			zoomControl: false,
			maxBoundsViscosity: 1.0,
			tms: false,
			noWrap: true
		});
	}

	setTimeout(() => {
		mapTerritorios2.invalidateSize();
		var southWest = mapTerritorios2.unproject(
			[0, 8192],
			mapTerritorios2.getMaxZoom()
		);
		var northEast = mapTerritorios2.unproject(
			[8192, 0],
			mapTerritorios2.getMaxZoom()
		);
		var bounds = L.latLngBounds(southWest, northEast);
		mapTerritorios2.setMaxBounds(bounds);
		// addTerritorio(1500,300, 350, "Territorio test", 150, "#ff0000")
	}, 501);

	if (territoriosItem.length > 0) {
		clearTerritoriesItems();
	}
}

function addTerritorio(lat, lng, radius, name, percent, color) {
	territorios.push([
		lat,
		lng,
		radius,
		new L.circle([lat, lng], {
			radius: radius,
			opacity: 0.9,
			color: 'transparent',
			fillColor: color || '#000000',
			fillOpacity: 0.5
		})
			.addTo(Icons['Territories'])
			.on('click', function () {
				$('.gangs .info-mapa').html(`<h3>${name}</h3>`).toggleClass('show');
			})
	]);
}

function addTerritorioItem(lat, lng, radius, name, percent, color) {
	territoriosItem.push([
		lat,
		lng,
		radius,
		new L.circle([lat, lng], {
			radius: radius,
			opacity: 0.9,
			color: 'transparent',
			fillColor: color || '#000000',
			fillOpacity: 0.5
		})
			.addTo(IconsItem['Territories'])
			.on('click', function () {
				$('.info-mapa').html(`<h3>${name}</h3>`).toggleClass('show');
			})
	]);
}

function clearTerritories() {
	for (let v of territorios) mapTerritorios.removeLayer(v[3]);

	territorios = [];
}

function clearTerritoriesItems() {
	for (let v of territoriosItem) mapTerritorios2.removeLayer(v[3]);

	territoriosItem = [];
}

function CreateBlip(map, blipid, coords, blip, name) {
	if (map) {
		//COMRPUEBA SI EL BLIP EXISTE Y SI EXISTE, LLAMA A LA FUNCIÓN PARA ACTUALIZARLO
		if (Blips[blipid]) {
			mapFunctions.updateBlip(blipid, coords, blip, name);
			return;
		}

		icondata = L.icon({
			iconUrl: blip,
			iconSize: [20, 20], // size of the icon
			iconAnchor: [0, 20], // point of the icon which will correspond to marker's location
			popupAnchor: [9, -16] // point from which the popup should open relative to the iconAnchor
		});

		Blips[blipid] = L.marker([coords.y, coords.x], { icon: icondata })
			.addTo(map)
			.bindPopup('<b>' + name + '</b>');
	}
}

function CreateBlipItem(map, blipid, coords, blip, name) {
	if (map) {
		//COMRPUEBA SI EL BLIP EXISTE Y SI EXISTE, LLAMA A LA FUNCIÓN PARA ACTUALIZARLO
		if (BlipsItem[blipid]) {
			mapFunctions.updateBlipItem(blipid, coords, blip, name);
			return;
		}

		icondata = L.icon({
			iconUrl: blip,
			iconSize: [20, 20], // size of the icon
			iconAnchor: [0, 20], // point of the icon which will correspond to marker's location
			popupAnchor: [9, -16] // point from which the popup should open relative to the iconAnchor
		});

		BlipsItem[blipid] = L.marker([coords.y, coords.x], { icon: icondata })
			.addTo(map)
			.bindPopup('<b>' + name + '</b>');
	}
}

const mapFunctions = {
	setTerritorioFocus: (alertid, name) => {
		mapTerritorios.setView(
			{ lat: territorios[alertid][0], lng: territorios[alertid][1] },
			5
		);
		if ($('.gangs .info-mapa').hasClass('show')) {
			$('.gangs .info-mapa').removeClass('show');
			setTimeout(() => {
				$('.gangs .info-mapa').html(`<h3>${name}</h3>`).addClass('show');
			}, 500);
		} else {
			$('.gangs .info-mapa').html(`<h3>${name}</h3>`).toggleClass('show');
		}
	},

	updateBlip: (blipid, coords, blip, name) => {
		if (Blips[blipid]) {
			Blips[blipid].setLatLng([coords.y, coords.x]);
			Blips[blipid].setIcon(
				L.icon({
					iconUrl: blip,
					iconSize: [20, 20], // size of the icon
					iconAnchor: [0, 20], // point of the icon which will correspond to marker's location
					popupAnchor: [9, -16] // point from which the popup should open relative to the iconAnchor
				})
			);
			Blips[blipid].bindPopup('<b>' + name + '</b>');
		}
	},

	updateBlipItem: (blipid, coords, blip, name) => {
		if (BlipsItem[blipid]) {
			BlipsItem[blipid].setLatLng([coords.y, coords.x]);
			BlipsItem[blipid].setIcon(
				L.icon({
					iconUrl: blip,
					iconSize: [20, 20], // size of the icon
					iconAnchor: [0, 20], // point of the icon which will correspond to marker's location
					popupAnchor: [9, -16] // point from which the popup should open relative to the iconAnchor
				})
			);
			BlipsItem[blipid].bindPopup('<b>' + name + '</b>');
		}
	}
};
