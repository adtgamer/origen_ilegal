const s_unlock = new Audio('https://origennetwork.com/music/v7/unlock.mp3');
const s_swipe = new Audio('https://origennetwork.com/music/v7/transition.ogg');
const s_swipe2 = new Audio('https://origennetwork.com/music/v7/transition2.wav');
const s_click = new Audio('https://origennetwork.com/music/v7/click.mp3?2');
const s_hover = new Audio('https://origennetwork.com/music/v7/over.wav?2');
const s_talkoff = new Audio('https://origennetwork.com/music/v7/walkieoff.mp3?a');
const s_talkon = new Audio('https://origennetwork.com/music/v7/walkieon.mp3?b');
let inventoryPath = null;

s_unlock.volume = 1;
s_click.volume = 0.1;
s_hover.volume = 0.1;
s_swipe.volume = 0.3;
s_swipe2.volume = 0.1;

let RADIO_SCRIPT;

let labData;
let prices;
let partsBunker = 0;
let playerGang;
let showingMenu = false;
let frecuenciaActual;
let actualRadio = '';

let focusLabels;
// GET TRANSLATE
let translate;

const initConfig = async () => {
	try {
		const data = await $.post('https://origen_ilegal/GetConfig', {});
		inventoryPath = data.inventoryPath;
		translate = data.translate;
	} catch (error) {
		console.error(error);
	}
};

$(document).ready(async () => {
	await initConfig();
	focusLabels = {
		weed: translate.weed,
		meth: translate.meth,
		coke: translate.coke,
		bunker: translate.bunker
	}
	updateTranslations(translate);
	buildPermissionsList();
	$('.menu').draggable({
		containment: 'window'
	});

	$(document).on('keydown', function (event) {
		var keycode = event.keyCode ? event.keyCode : event.which;
		if (keycode == '27') {
			$('.block-informe').fadeOut(300);
		}
	});
});

function updateTranslations(translate) {
    const elementsToTranslate = document.querySelectorAll('[data-translate]');
    elementsToTranslate.forEach(element => {
        const key = element.getAttribute('data-translate');
        if (translate.hasOwnProperty(key)) {
            if (element.tagName === 'INPUT' || element.tagName === 'TEXTAREA') {
                element.setAttribute('placeholder', translate[key]);
            } else {
                element.textContent = translate[key];
            }
        }
    });
}

window.addEventListener('message', function (event) {
	
	if (event.data.action == 'ControlsNotify') {
		if (event.data.keys) {
			$(".container-bar").html("");
			Object.entries(event.data.keys).map(([key, value]) => {
				let type = "key";
				switch(key){
					case "fizquierda":
						key = `<i class="fa-solid fa-left-long"></i>`;
						break;

					case "fderecha":
						key = `<i class="fa-solid fa-right-long"></i>`;
						break;

					case "farriba":
						key = `<i class="fa-solid fa-up-long"></i>`;
						break;

					case "fabajo":
						key = `<i class="fa-solid fa-down-long"></i>`;
						break;
					
					case "borrar":
						key = `<i class="fa-solid fa-delete-left"></i>`;
						break;
					
					case "enter":
						key = `<i class="fa-solid fa-right-to-bracket"></i>`;
						break;

					case "wheel":
						key= `<img src="./assets/imgLocales/Hiv5rgz.png" style="width:2.5vh">`
						type="mouse"
						break;
					
					
				}
				$(".container-bar").append(`
				<div class="control">
					<div class="${type}">${key}</div>
					<div class="desc">${value}</div>
				</div>
				`);                  
			})
			$(".container-bar").removeClass("animate__fadeOutDown").addClass("animate__fadeInUp").fadeIn(500);
			$(".control-bar").addClass("d-flex");
		} else {
			$(".container-bar").removeClass("animate__fadeInUp").addClass("animate__fadeOutDown").fadeOut(500, function(){
				$(".control-bar").removeClass("d-flex");
			});

		}
	}
	
	if (event.data.action == 'open_admin_panel') {
		renderGangsListTable();
		$('.admin_panel').css('display', 'flex');
	}
	
	if (event.data.action == 'OpenLabLaptop') {
		labData = event.data.data;
		prices = event.data.prices;
		if (labData.type == 'weed') {
			openLabLaptop(labData, prices);
		}

		if (labData.type == 'meth') {
			openMetaLaptop(labData, prices);
		}

		if (labData.type == 'coke') {
			openCokeLaptop(labData, prices);
		}
		if (labData.type == 'bunker') {
			openBunkerLaptop(labData, prices);
		}
	}
	
	if (event.data.action == 'showphoto') {
		$('.foto-informe').attr('src', event.data.url);
		$('.informe').hide();
		$('.foto-informe').show();
		$('.block-informe').fadeIn(300);
	}

	if (event.data.action == 'OpenMenu') {
		openQuickMenu();
		RADIO_SCRIPT = event.data.radio_script;
		showingMenu = true;
		playerGang = event.data.gang;
	}

	if (event.data.action == 'subtitletext') {
		if (event.data.text != '') {
			$('.spray-message-text').text(event.data.text);
			$('.spray-message').fadeIn(150);
		} else {
			$('.spray-message').fadeOut(150);
		}
	}

	if (event.data.action == 'UpdateLabLaptop') {
		labData = event.data.data;

		if (labData.type == 'weed') {
			updateStatus(labData.existences);
			updateButtons(labData.ipl);

			$('.adquiridas').text(`${labData.ipl.plants.length}/9`);
		}

		if (labData.type == 'meth') {
			updateStatusMeta(labData.existences);
			updateButtonsMeta(labData.ipl);

			$('.adquiridas').text(`${labData.ipl.workers.length}/8`);
		}

		if (labData.type == 'coke') {
			updateStatusCoke(labData.existences);
			updateButtonsCoke(labData.ipl);

			$('.adquiridas').text(`${labData.ipl.workers.length}/9`);
		}

		if (labData.type == 'bunker') {
			updateStatusBunker(labData.existences);
			updateButtonsBunker(labData.ipl);

			$('.adquiridas').text(`${labData.ipl.workers.length}/10`);
		}
	}

	if (event.data.radio) {
		radioFunctions.radioNetEvents(event.data);
	}
});

// Add an event listener to the document object that listens for the 'keydown' event
document.addEventListener('keydown', function (event) {
	// Check if the key pressed is the 'Escape' key
	if (event.key === 'Escape') {
		if (showingMenu) {
			showingMenu = false;
			closeQuickMenu();
		} else {
			close();
		}
	}
});

$(document).on(
	'click',
	'.btn-action, .btn-action2, .btn-anim, .arma, .btn-action-2, .btn-cancel',
	function () {
		s_click.currentTime = '0';
		s_click.play();
	}
);

$(document).on(
	'mouseenter',
	'.btn-action, .btn-action2, .btn-anim, .arma, .btn-action-2, .btn-cancel',
	function () {
		s_hover.currentTime = '0';
		s_hover.play();
	}
);

function fetch(event, data) {
	return $.post('https://origen_ilegal/' + event, JSON.stringify(data)).promise();
}

function exportEvent(script, event, data) {
	return $.post('https://' + script + '/' + event, JSON.stringify(data)).promise();
}

function TriggerCallback(event, data) {
	data.name = event;
	const callback = $.post('https://origen_ilegal/TriggerCallback', JSON.stringify(data)).promise();
	return callback;
}

function sendNotification(type, title, message) {
	//CREA UNA NOTIFICACIÓN INDEPENDIENTE Y LA AÑADE EN LA CLASE .notifications. DESPUÉS CREA UN TIMEOUT INDEPENDIENTE ASOCIADO A LA NOTIFICACIÓN PARA CONTROLAR SU CIERRE
	let id = Math.floor(Math.random() * 10000);
	let icon = 'fas fa-bell';
	if (type == 'success') {
		icon = 'fas fa-check';
	} else if (type == 'error') {
		icon = 'fas fa-times';
	}
	$('.notifications').append(`
        <div class="notification animate__fast animate__animated animate__bounceInDown ${type}" id="${id}">
                    <div class="icon">
                        <i class="${icon}"></i>
                    </div>
                    <div class="info">
                        <div class="name">${title}</div>
                        <div class="message">${message || ''}</div>
                    </div>
                </div>
    `);
	setTimeout(function () {
		$(`#${id}`)
			.removeClass('animate__bounceInDown')
			.addClass('animate__bounceOutUp')
			.fadeOut(500, function () {
				$(this).remove();
			});
	}, 3000);
}

function openLabLaptop(data, prices) {
	$('.ventana.marihuana').show();

	$('.container-fluid').css('display', 'block');
	$('.container-fluid').addClass('show');
	updateStatus(data.existences);
	updateButtons(data.ipl);
	updatePrices(prices);
	$('.marihuana .adquiridas').text(`${data.ipl.plants.length}/9`);
	s_swipe.currentTime = '0';
	s_swipe.play();
}

function openMetaLaptop(data, prices) {
	$('.ventana.meta').show();
	
	$('.container-fluid').css('display', 'block');
	$('.container-fluid').addClass('show');
	updateStatusMeta(data.existences);
	updateButtonsMeta(data.ipl);
	updatePricesMeta(prices);
	$('.meta .adquiridas').text(`${data.ipl.workers.length}/8`);

	s_swipe.currentTime = '0';
	s_swipe.play();
}

function openCokeLaptop(data, prices) {
	$('.ventana.coca').show();
	
	$('.container-fluid').css('display', 'block');
	$('.container-fluid').addClass('show');
	updateStatusCoke(data.existences);
	updateButtonsCoke(data.ipl);
	updatePricesCoke(prices);
	$('.coca .adquiridas').text(`${data.ipl.workers.length}/9`);

	s_swipe.currentTime = '0';
	s_swipe.play();
}

function openBunkerLaptop(data, prices) {
	$('.ventana.armas').show();
	
	$('.container-fluid').css('display', 'block');
	$('.container-fluid').addClass('show');
	updateStatusBunker(data.existences);
	updateButtonsBunker(data.ipl);
	updatePricesBunker(prices);
	$('.armas .adquiridas').text(`${data.ipl.workers.length}/10`);

	s_swipe.currentTime = '0';
	s_swipe.play();
}

function close(noclose_backend) {
	$('.container-fluid').removeClass('show');
	$('.container-fluid').css('display', 'none');
	$('.admin_panel').css('display', 'none');

	setTimeout(() => {
		$('.progress-c .bar').css('width', '0%');
		$('.ventana').hide();
		// $('.ventana.marihuana').hide();
	}, 200);
	fetch('CloseNuiFocus', {});
	if (labData && !noclose_backend) {
		fetch('CloseLabLaptop', { code: labData.code });
	}
	s_swipe.currentTime = '0';
	s_swipe.play();
}

function updateStatus(data) {
	const cuttedPercentage = (data.cutted.amount / data.cutted.max) * 100;
	const dryedPercentage = (data.dryed.amount / data.dryed.max) * 100;
	const packagedPercentage = (data.packaged_weed.amount / data.packaged_weed.max) * 100;
	$('.progress-c.plantas .cantidad').text(`${data.cutted.amount} / ${data.cutted.max}`);
	$('.progress-c.cogollos .cantidad').text(`${data.dryed.amount} / ${data.dryed.max}`);
	$('.progress-c.bolsas .cantidad').text(
		`${data.packaged_weed.amount} / ${data.packaged_weed.max}`
	);
	setTimeout(() => {
		$('.progress-c.plantas .bar').css('width', `${cuttedPercentage}%`);
		$('.progress-c.cogollos .bar').css('width', `${dryedPercentage}%`);
		$('.progress-c.bolsas .bar').css('width', `${packagedPercentage}%`);
	}, 100);
	cuttedPercentage == 0
		? $('.secar-plantas').addClass('disable')
		: $('.secar-plantas').removeClass('disable').addClass('ready');

	dryedPercentage == 0
		? $('.empaquetar-plantas').addClass('disable')
		: $('.empaquetar-plantas').removeClass('disable').addClass('ready');

	packagedPercentage == 0
		? $('.recoger-plantas').addClass('disable')
		: $('.recoger-plantas').removeClass('disable').addClass('ready');
}

function updateButtons(data) {
	!data.dry
		? $('.btn-action.dry').removeClass('disable')
		: $('.btn-action.dry').addClass('disable');
	!data.security
		? $('.btn-action.security').removeClass('disable')
		: $('.btn-action.security').addClass('disable');
	!data.ultraviolet
		? $('.btn-action.ultraviolet').removeClass('disable')
		: $('.btn-action.ultraviolet').addClass('disable');
	!data.ventilation
		? $('.btn-action.ventilation').removeClass('disable')
		: $('.btn-action.ventilation').addClass('disable');
	!data.cams
		? $('.btn-action.cameras').removeClass('disable')
		: $('.btn-action.cameras').addClass('disable');

	$('.timer').removeClass('active');

	if (typeof data.dry == 'number') {
		$('.timer.cogollos').addClass('active');
	}

	if (data.package) {
		$('.timer.bolsas').addClass('active');
	}
}

function updatePrices(prices) {
	$('.add-module .money').text(prices.plant + '$');
	$('.mejoras .dry .money').text(prices.dry + '$');
	$('.mejoras .security .money').text(prices.security + '$');
	$('.mejoras .ultraviolet .money').text(prices.ultraviolet + '$');
	$('.mejoras .ventilation .money').text(prices.ventilation + '$');
	$('.mejoras .cameras .money').text(prices.cams + '$');
}

function buyAnimate(image, title, button) {
	$('.unlock .title').text(title);
	$('.unlock .confirm-item .label-btn').text(button);
	$('.unlock img').attr('src', image);
	$('.unlock').fadeIn(300, function () {
		s_unlock.currentTime = '0';
		s_unlock.play();
	});
}

$(document).on('click', '.confirm-item', function () {
	$('.unlock').fadeOut(300);
});

$(document).on('click', '.add-module', function () {
	$('.add-module').addClass('disable');
	setTimeout(() => {
		$('.add-module').removeClass('disable');
	}, 1000);
	//COMPRAR MÓDULO
	TriggerCallback('origen_ilegal:server:BuyWeedModule', { code: labData.code }).then(
		(data) => {
			if (data === true) {
				buyAnimate('assets/planta2.png', translate.purchase_module, translate.continue);
				// labData.ipl.plants.push({ stage: 'small', uncollectable: true });
				$('.adquiridas').text(`${labData.ipl.plants.length}/9`);
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.add-operario', function () {
	$('.add-operario').addClass('disable');
	setTimeout(() => {
		$('.add-operario').removeClass('disable');
	}, 1000);
	//COMPRAR MÓDULO

	TriggerCallback('origen_ilegal:server:BuyMethWorker', { code: labData.code }).then(
		(data) => {
			if (data === true) {
				buyAnimate(
					'assets/mp_m_meth_01.webp',
					translate.hired_worker,
					translate.continue
				);
				// labData.ipl.workers.push({ stage: 'working', uncollectable: true });

				$('.meta .adquiridas').text(`${labData.ipl.workers.length}/8`);
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.add-operario-coca', function () {
	$('.add-operario-coca').addClass('disable');
	setTimeout(() => {
		$('.add-operario-coca').removeClass('disable');
	}, 1000);
	//COMPRAR MÓDULO

	TriggerCallback('origen_ilegal:server:BuyCokeWorker', { code: labData.code }).then(
		(data) => {
			if (data === true) {
				buyAnimate(
					'assets/mp_m_meth_01.webp',
					translate.hired_worker,
					translate.continue
				);
				// labData.ipl.workers.push({ stage: 'working', uncollectable: true });

				$('.coca .adquiridas').text(`${labData.ipl.workers.length}/9`);
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.add-operario-armas', function () {
	$('.add-operario-armas').addClass('disable');
	setTimeout(() => {
		$('.add-operario-armas').removeClass('disable');
	}, 1000);
	//COMPRAR MÓDULO

	TriggerCallback('origen_ilegal:server:BuyBunkerWorker', { code: labData.code }).then(
		(data) => {
			if (data === true) {
				buyAnimate(
					'assets/worker.webp',
					translate.hired_worker,
					translate.continue
				);
				// labData.ipl.workers.push({ stage: 'working', uncollectable: true });

				$('.armas .adquiridas').text(`${labData.ipl.workers.length}/10`);
			} else {
				sendNotification('error', data);
			}
		}
	);
});

function modalModulos() {
	let plants = '';
	labData.ipl.plants?.map((plant, i) => {
		let status = plant.uncollectable ? 0 : 25;

		switch (plant.stage) {
			case 'medium':
				status = 50;
				break;
			case 'full':
				status = 100;
				break;
			case 'cutted':
				status = 100;
				break;
		}
		plants += `
        <div class="modulo">
            <div class="modulo-title">
                ${translate.module} ${i + 1}
                <div class="status">
                    <div class="bar ${
						plant.stage == 'cutted' ? 'cutted' : ''
					}" style="width: ${status}%"></div>
                </div>
            </div>
            <div module="${i}" class="btn-action cut ${
			plant.uncollectable || plant.stage == 'cutted' ? 'disable' : 'ready'
		}">
                <i class="fa-solid fa-scissors"></i>
            </div>
            <div module="${i}" class="btn-action plant ${
			plant.stage != 'cutted' ? 'disable' : 'ready'
		}">
			${translate.replant} (${prices.replant}$)
            </div>
        </div>
        `;
	});

	OpenModal(
		`
    <i class="fas fa-cogs"></i> ${translate.module_management}
    `,
		`<div class="modulos-container">
        ${plants || `<div class="modulo p-1">${translate.no_mondule_purchased}</div>`}
    </div>`,
		`<div></div>`,
		translate.close,
		50
	);
}

function modalModulosMeta() {
	let workers = '';
	labData.ipl.workers?.map((worker, i) => {
		let status = worker.uncollectable ? 0 : 25;

		switch (worker.stage) {
			case 'working':
				status = 50;
				break;
			case 'collectable':
				status = 100;
				break;
			case 'collected':
				status = 100;
				break;
		}

		workers += `
        <div class="modulo">
            <div class="modulo-title">
                ${translate.operator} ${i + 1}
                <div class="status">
                    <div class="bar ${
						worker.stage == 'collected' ? 'cutted' : ''
					}" style="width: ${status}%"></div>
                </div>
            </div>
            <div worker="${i}" class="btn-action collectable ${
			worker.uncollectable || worker.stage == 'collected' ? 'disable' : 'ready'
		}">
				<i class="fa-solid fa-hand"></i>
            </div>
            <div worker="${i}" class="btn-action worker ${
			worker.stage != 'collected' ? 'disable' : 'ready'
		}">
                ${translate.produce} (${prices.renew}$)
            </div>
        </div>
        `;
	});

	OpenModal(
		`
    <i class="fas fa-cogs"></i> ${translate.operator_management}
    `,
		`<div class="modulos-container meta">
        ${workers || `<div class="modulo p-1">${translate.no_operator_hired}</div>`}
    </div>`,
		`<div></div>`,
		translate.close,
		50
	);
}

function modalModulosCoca() {
	let workers = '';
	labData.ipl.workers?.map((worker, i) => {
		let status = worker.uncollectable ? 0 : 25;

		switch (worker.stage) {
			case 'working':
				status = 50;
				break;
			case 'collectable':
				status = 100;
				break;
			case 'collected':
				status = 100;
				break;
		}

		workers += `
        <div class="modulo">
            <div class="modulo-title">
                ${translate.operator} ${i + 1}
                <div class="status">
                    <div class="bar ${
						worker.stage == 'collected' ? 'cutted' : ''
					}" style="width: ${status}%"></div>
                </div>
            </div>
            <div worker="${i}" class="btn-action collectable ${
			worker.uncollectable || worker.stage == 'collected' ? 'disable' : 'ready'
		}">
				<i class="fa-solid fa-hand"></i>
            </div>
            <div worker="${i}" class="btn-action worker ${
			worker.stage != 'collected' ? 'disable' : 'ready'
		}">
                ${translate.produce} (${prices.renew}$)
            </div>
        </div>
        `;
	});

	OpenModal(
		`
    <i class="fas fa-cogs"></i> ${translate.operator_management}
    `,
		`<div class="modulos-container coca">
        ${workers || `<div class="modulo p-1">${translate.no_operator_hired}</div>`}
    </div>`,
		`<div></div>`,
		translate.close,
		50
	);
}

function modalModulosBunker() {
	let workers = '';
	labData.ipl.workers?.map((worker, i) => {
		let status = worker.uncollectable ? 0 : 25;

		switch (worker.stage) {
			case 'working':
				status = 50;
				break;
			case 'collectable':
				status = 100;
				break;
			case 'collected':
				status = 100;
				break;
		}

		workers += `
        <div class="modulo">
            <div class="modulo-title">
                ${translate.operator} ${i + 1}
                <div class="status">
                    <div class="bar ${
						worker.stage == 'collected' ? 'cutted' : ''
					}" style="width: ${status}%"></div>
                </div>
            </div>
            <div worker="${i}" class="btn-action collectable ${
			worker.uncollectable || worker.stage == 'collected' ? 'disable' : 'ready'
		}">
				<i class="fa-solid fa-hand"></i>
            </div>
            <div worker="${i}" class="btn-action worker ${
			worker.stage != 'collected' ? 'disable' : 'ready'
		}">
                ${translate.produce} (${prices.renew}$)
            </div>
        </div>
        `;
	});

	OpenModal(
		`
    <i class="fas fa-cogs"></i> ${translate.operator_management}
    `,
		`<div class="modulos-container armas">
        ${workers || `<div class="modulo p-1">${translate.no_operator_hired}</div>`}
    </div>`,
		`<div></div>`,
		translate.close,
		50
	);
}

function OpenModal(title, content, footerButtons, closeText, width) {
	$('.container-fluid').append(`
    <div class="c-modal fadeIn">
       <div class="modal-block">
            <div class="modal-content scale-in-2" style="width: ${
				width ? width + 'vh' : 'max-content'
			}">
                <div class="modal-header">

                    <h2 class="title">${title}</h2>
                </div>
                <div class="modal-body">
                    ${content}
                </div>
                <div class="modal-footer">
                    ${footerButtons}
                    <button class="btn-cancel" onclick='CloseModal()'>${closeText}</button>
                </div>
            </div>
        </div>
    </div>
    `);
}

function CloseModal() {
	$('.c-modal .modal-block .modal-content')
		.removeClass('scale-in-2')
		.addClass('scale-out-2');
	$('.c-modal')
		.removeClass('fadeIn')
		.fadeOut(500, function () {
			$(this).remove();
			if (timeout) {
				clearInterval(timeout);
			}
		});
}

//FUNCIONES PLANTAS
$(document).on('click', '.secar-plantas.ready', function () {
	TriggerCallback('origen_ilegal:server:DryWeed', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.secar-plantas').addClass('disable');
				$('.timer.cogollos').addClass('active');
				labData.ipl.dry = data;
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.empaquetar-plantas.ready', function () {
	TriggerCallback('origen_ilegal:server:PackageWeed', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.empaquetar-plantas').addClass('disable');
				$('.timer.bolsas').addClass('active');
				labData.ipl.package = data;
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.recoger-plantas.ready', function () {
	const availableQuantity = labData.existences["packaged_weed"].amount;

	const modalContent = `
		<div class="modal-body">
			<div class="mb-3">
				<div class="available-quantity">
					<i class="fas fa-box-open"></i>
					${translate.available}: <span class="quantity-highlight">${availableQuantity}</span>
				</div>
				<label for="quantityInput" class="form-label">${translate.quantity}</label>
                <input type="number" class="form-control" id="quantityInput" min="1" max="${availableQuantity}" required>
			</div>
		</div>
	`;

	OpenModal(
		translate.pick_up, 
		modalContent, 
		`<button type="button" class="btn-modal" onclick="handleCollect()">${translate.CONFIRM}</button>`, 
		translate.cancel, 
		30
	);
});

//FUNCIONES META
$(document).on('click', '.procesar-quimicos.ready', function () {
	TriggerCallback('origen_ilegal:server:CookMeth', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.procesar-quimicos').addClass('disable');
				$('.timer.meta').addClass('active');
				labData.ipl.cooking = data;
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.empaquetar-meta.ready', function () {
	TriggerCallback('origen_ilegal:server:PackageMeth', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.empaquetar-meta').addClass('disable');
				$('.timer.bolsas').addClass('active');
				labData.ipl.package = data;
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.recoger-meta.ready', function () {

	const availableQuantity = labData.existences["meth_bag"].amount;

	const modalContent = `
		<div class="modal-body">
			<div class="mb-3">
				<div class="available-quantity">
					<i class="fas fa-box-open"></i>
					${translate.available}: <span class="quantity-highlight">${availableQuantity}</span>
				</div>
				<label for="quantityInput" class="form-label">${translate.quantity}</label>
                <input type="number" class="form-control" id="quantityInput" min="1" max="${availableQuantity}" required>
			</div>
		</div>
	`;

	OpenModal(
		translate.pick_up, 
		modalContent, 
		`<button type="button" class="btn-modal" onclick="handleCollect()">${translate.CONFIRM}</button>`, 
		translate.cancel, 
		30
	);
});

$(document).on('click', '.open-inventory', function () {
	const count = 1

	TriggerCallback('origen_ilegal:server:collectLabItem', {
		code: labData.code,
		count: count
	}).then((data) => {
		if (data.success) {
			CloseModal();
			sendNotification('success', data.message);
		} else {
			sendNotification('error', data.message);
		}
	});
});

//FUNCIONES COCA
$(document).on('click', '.cortar-coca.ready', function () {
	TriggerCallback('origen_ilegal:server:CutCoke', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.procesar-quimicos').addClass('disable');
				$('.timer.meta').addClass('active');
				labData.ipl.cooking = data;
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.empaquetar-coca.ready', function () {
	TriggerCallback('origen_ilegal:server:PackageCoke', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.empaquetar-meta').addClass('disable');
				$('.timer.bolsas').addClass('active');
				labData.ipl.package = data;
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.recoger-coca.ready', function () {
    const availableQuantity = labData.existences["cocaine_bag"].amount;
    
    const modalContent = `
        <div class="modal-body">
            <div class="mb-3">
                <div class="available-quantity">
                    <i class="fas fa-box-open"></i>
                    ${translate.available}: <span class="quantity-highlight">${availableQuantity}</span>
                </div>
                <label for="quantityInput" class="form-label">${translate.quantity}</label>
                <input type="number" class="form-control" id="quantityInput" min="1" max="${availableQuantity}" required>
            </div>
        </div>
    `;

    OpenModal(
        translate.pick_up, 
        modalContent, 
        `<button type="button" class="btn-modal" onclick="handleCollect()">${translate.CONFIRM}</button>`, 
        translate.cancel, 
        30
    );
});

function handleCollect() {
    const quantity = parseInt($('#quantityInput').val());

    if (quantity > 0) {

		TriggerCallback('origen_ilegal:server:collectLabItem', {
			code: labData.code,
			count: quantity
		}).then((data) => {
			if (data.success) {
				CloseModal();
			} else {
				sendNotification('error', data.message);
			}
		});
    } else {
        sendNotification('error', translate.invalid_quantity);
    }
}

//FUNCIONES ARMAS
$(document).on('click', '.fabricar-partes.ready', function () {
	TriggerCallback('origen_ilegal:server:BuildParts', { code: labData.code }).then(
		(data) => {
			if (typeof data == 'number') {
				$('.fabricar-partes').addClass('disable');
				$('.timer.partes').addClass('active');
			} else {
				sendNotification('error', data);
			}
		}
	);
});

//EVENTOS MODULOS
$(document).on('click', '.btn-action.dry', function () {
	if ($(this).hasClass('disable')) return;

	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'dry'
	}).then((data) => {
		if (data === true) {
			labData.ipl.dry = true;
			$(this).addClass('disable');
			buyAnimate('assets/secado.png', translate.acquire_drying, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.btn-action.cameras', function () {
	if ($(this).hasClass('disable')) return;

	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'cams'
	}).then((data) => {
		if (data === true) {
			labData.ipl.cams = true;
			$(this).addClass('disable');
			buyAnimate('assets/cams.png', translate.acquire_camera, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.btn-action.security', function () {
	if ($(this).hasClass('disable')) return;

	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'security'
	}).then((data) => {
		if (data === true) {
			labData.ipl.security = true;
			$(this).addClass('disable');
			buyAnimate('assets/security.png', translate.acquire_security, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.btn-action.ventilation', function () {
	if ($(this).hasClass('disable')) return;

	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'ventilation'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ventilation = true;
			$(this).addClass('disable');
			buyAnimate('assets/ventilator.png', translate.acquire_ventilation, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.btn-action.ultraviolet', function () {
	if ($(this).hasClass('disable')) return;
	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'ultraviolet'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ultraviolet = true;
			$(this).addClass('disable');
			buyAnimate(
				'assets/ultraviolet.jpg',
				translate.acquire_uvligth,
				translate.continue
			);
		} else {
			sendNotification('error', data);
		}
	});
});

//MODULOS META
$(document).on('click', '.meta .btn-action.basic', function () {
	if ($(this).hasClass('disable')) return;

	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'basic'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ventilation = true;
			$(this).addClass('disable');
			buyAnimate('assets/maq1.png', translate.machinery + ' 1', translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.meta .btn-action.upgrade', function () {
	if ($(this).hasClass('disable')) return;
	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'upgrade'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ultraviolet = true;
			$(this).addClass('disable');
			buyAnimate('assets/maq2.png', translate.machinery + ' 2', translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

//MODULOS COCA
$(document).on('click', '.armas .btn-action.upgrade', function () {
	if ($(this).hasClass('disable')) return;
	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'upgrade'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ultraviolet = true;
			$(this).addClass('disable');
			buyAnimate('assets/maq1-bunker.png', translate.machinery_improvement, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.armas .btn-action.isolation', function () {
	if ($(this).hasClass('disable')) return;
	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'isolation'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ultraviolet = true;
			$(this).addClass('disable');
			buyAnimate('assets/acustica.png', translate.insulation_improvement, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.c-modal .btn-action.cut.ready', function () {
	let id = parseInt($(this).attr('module')) + 1;
	modulo = $(this).parent();
	TriggerCallback('origen_ilegal:server:CutWeed', { code: labData.code, id }).then(
		(data) => {
			if (typeof data === 'object') {
				modulo.find('.status .bar').addClass('cutted').css('width', '100%');
				modulo.find('.btn-action.cut').addClass('disable');
				// modulo.find(".btn-action.cut").text("Cortada");
				modulo.find('.btn-action.plant').removeClass('disable').addClass('ready');
				labData.ipl.plants[id - 1].stage = 'cutted';
				// sendNotification("success", "Has cortado el módulo "+id);
				updateStatus(data);
			} else {
				sendNotification('error', data);
			}
		}
	);
});

$(document).on('click', '.btn-action.plant.ready', function () {
	const modulo = $(this);
	const id = parseInt($(this).attr('module')) + 1;
	TriggerCallback('origen_ilegal:server:BuyWeedModule', {
		code: labData.code,
		id
	}).then((data) => {
		if (data === true) {
			labData.ipl.plants[id - 1].stage = 'small';
			labData.ipl.plants[id - 1].uncollectable = true;
			modulo.addClass('disable').removeClass('ready');
			// modulo.parent().find(".cut").removeClass("disable").addClass("ready");
			modulo.parent().find('.bar').removeClass('cutted').css('width', '0%');
			// sendNotification("success", "Has replantado el módulo "+id);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on(
	'click',
	'.modulos-container.meta .btn-action.collectable.ready',
	function () {
		let id = parseInt($(this).attr('worker')) + 1;
		modulo = $(this).parent();
		TriggerCallback('origen_ilegal:server:CollectMeth', {
			code: labData.code,
			id
		}).then((data) => {
			if (typeof data === 'object') {
				modulo.find('.status .bar').addClass('cutted').css('width', '100%');
				modulo.find('.btn-action.collectable').addClass('disable');
				// modulo.find(".btn-action.cut").text("Cortada");
				modulo
					.find('.btn-action.worker')
					.removeClass('disable')
					.addClass('ready');
				labData.ipl.workers[id - 1].stage = 'collected';
				// sendNotification("success", "Has cortado el módulo "+id);
				updateStatusMeta(data);
			} else {
				sendNotification('error', data);
			}
		});
	}
);

$(document).on('click', '.modulos-container.meta .btn-action.worker.ready', function () {
	const modulo = $(this);
	const id = parseInt($(this).attr('worker')) + 1;
	TriggerCallback('origen_ilegal:server:BuyMethWorker', {
		code: labData.code,
		id
	}).then((data) => {
		if (data === true) {
			labData.ipl.workers[id - 1].stage = 'working';
			labData.ipl.workers[id - 1].uncollectable = true;
			modulo.addClass('disable').removeClass('ready');
			// modulo.parent().find(".cut").removeClass("disable").addClass("ready");
			modulo.parent().find('.bar').removeClass('cutted').css('width', '0%');
			// sendNotification("success", "Has replantado el módulo "+id);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on(
	'click',
	'.modulos-container.coca .btn-action.collectable.ready',
	function () {
		let id = parseInt($(this).attr('worker')) + 1;
		modulo = $(this).parent();
		TriggerCallback('origen_ilegal:server:CollectCoke', {
			code: labData.code,
			id
		}).then((data) => {
			if (typeof data === 'object') {
				modulo.find('.status .bar').addClass('cutted').css('width', '100%');
				modulo.find('.btn-action.collectable').addClass('disable');
				// modulo.find(".btn-action.cut").text("Cortada");
				modulo
					.find('.btn-action.worker')
					.removeClass('disable')
					.addClass('ready');
				labData.ipl.workers[id - 1].stage = 'collected';
				// sendNotification("success", "Has cortado el módulo "+id);
				updateStatusCoke(data);
			} else {
				sendNotification('error', data);
			}
		});
	}
);

$(document).on('click', '.modulos-container.coca .btn-action.worker.ready', function () {
	const modulo = $(this);
	const id = parseInt($(this).attr('worker')) + 1;
	TriggerCallback('origen_ilegal:server:BuyCokeWorker', {
		code: labData.code,
		id
	}).then((data) => {
		if (data === true) {
			labData.ipl.workers[id - 1].stage = 'working';
			labData.ipl.workers[id - 1].uncollectable = true;
			modulo.addClass('disable').removeClass('ready');
			// modulo.parent().find(".cut").removeClass("disable").addClass("ready");
			modulo.parent().find('.bar').removeClass('cutted').css('width', '0%');
			// sendNotification("success", "Has replantado el módulo "+id);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on('click', '.coca .btn-action.upgrade', function () {
	if ($(this).hasClass('disable')) return;
	TriggerCallback('origen_ilegal:server:BuyUpgrade', {
		code: labData.code,
		upgrade: 'upgrade'
	}).then((data) => {
		if (data === true) {
			labData.ipl.ultraviolet = true;
			$(this).addClass('disable');
			buyAnimate('assets/coca_upd.png', translate.machinery_improvement, translate.continue);
		} else {
			sendNotification('error', data);
		}
	});
});

$(document).on(
	'click',
	'.modulos-container.armas .btn-action.collectable.ready',
	function () {
		let id = parseInt($(this).attr('worker')) + 1;
		modulo = $(this).parent();
		TriggerCallback('origen_ilegal:server:CollectMaterials', {
			code: labData.code,
			id
		}).then((data) => {
			if (typeof data === 'object') {
				modulo.find('.status .bar').addClass('cutted').css('width', '100%');
				modulo.find('.btn-action.collectable').addClass('disable');
				// modulo.find(".btn-action.cut").text("Cortada");
				modulo
					.find('.btn-action.worker')
					.removeClass('disable')
					.addClass('ready');
				labData.ipl.workers[id - 1].stage = 'collected';
				// sendNotification("success", "Has cortado el módulo "+id);
				updateStatusBunker(data);
			} else {
				sendNotification('error', data);
			}
		});
	}
);

$(document).on('click', '.modulos-container.armas .btn-action.worker.ready', function () {
	const modulo = $(this);
	const id = parseInt($(this).attr('worker')) + 1;
	TriggerCallback('origen_ilegal:server:BuyBunkerWorker', {
		code: labData.code,
		id
	}).then((data) => {
		if (data === true) {
			labData.ipl.workers[id - 1].stage = 'working';
			labData.ipl.workers[id - 1].uncollectable = true;
			modulo.addClass('disable').removeClass('ready');
			// modulo.parent().find(".cut").removeClass("disable").addClass("ready");
			modulo.parent().find('.bar').removeClass('cutted').css('width', '0%');
			// sendNotification("success", "Has replantado el módulo "+id);
		} else {
			sendNotification('error', data);
		}
	});
});

function updateStatusMeta(data) {
	const chemicalsPercentage = (data.chemicals.amount / data.chemicals.max) * 100;
	const methPercentage = (data.meth.amount / data.meth.max) * 100;
	const packagedPercentage = (data.meth_bag.amount / data.meth_bag.max) * 100;
	$('.progress-c.quimicos .cantidad').text(
		`${data.chemicals.amount} / ${data.chemicals.max}`
	);
	$('.progress-c.meta .cantidad').text(`${data.meth.amount} / ${data.meth.max}`);
	$('.progress-c.bolsas .cantidad').text(
		`${data.meth_bag.amount} / ${data.meth_bag.max}`
	);
	setTimeout(() => {
		$('.progress-c.quimicos .bar').css('width', `${chemicalsPercentage}%`);
		$('.progress-c.meta .bar').css('width', `${methPercentage}%`);
		$('.progress-c.bolsas .bar').css('width', `${packagedPercentage}%`);
	}, 100);
	chemicalsPercentage == 0
		? $('.procesar-quimicos').addClass('disable')
		: $('.procesar-quimicos').removeClass('disable').addClass('ready');

	methPercentage == 0
		? $('.empaquetar-meta').addClass('disable')
		: $('.empaquetar-meta').removeClass('disable').addClass('ready');

	packagedPercentage == 0
		? $('.recoger-meta').addClass('disable')
		: $('.recoger-meta').removeClass('disable').addClass('ready');
}

function updateStatusCoke(data) {
	const uncutPercentage = (data.cocaine_uncut.amount / data.cocaine_uncut.max) * 100;
	const cocainePercentage = (data.cocaine.amount / data.cocaine.max) * 100;
	const bagPercentage = (data.cocaine_bag.amount / data.cocaine_bag.max) * 100;
	$('.progress-c.cortar .cantidad').text(
		`${data.cocaine_uncut.amount} / ${data.cocaine_uncut.max}`
	);
	$('.progress-c.cortada .cantidad').text(
		`${data.cocaine.amount} / ${data.cocaine.max}`
	);
	$('.progress-c.figuras .cantidad').text(
		`${data.cocaine_bag.amount} / ${data.cocaine_bag.max}`
	);
	setTimeout(() => {
		$('.progress-c.cortar .bar').css('width', `${uncutPercentage}%`);
		$('.progress-c.cortada .bar').css('width', `${cocainePercentage}%`);
		$('.progress-c.figuras .bar').css('width', `${bagPercentage}%`);
	}, 100);
	uncutPercentage == 0
		? $('.cortar-coca').addClass('disable')
		: $('.cortar-coca').removeClass('disable').addClass('ready');

	cocainePercentage == 0
		? $('.empaquetar-coca').addClass('disable')
		: $('.empaquetar-coca').removeClass('disable').addClass('ready');

	bagPercentage == 0
		? $('.recoger-coca').addClass('disable')
		: $('.recoger-coca').removeClass('disable').addClass('ready');
}

function updateStatusBunker(data) {
	const uncutPercentage = (data.materials.amount / data.materials.max) * 100;
	const cocainePercentage = (data.parts.amount / data.parts.max) * 100;
	$('.progress-c.materiales .cantidad').text(
		`${data.materials.amount} / ${data.materials.max}`
	);
	$('.progress-c.partes .cantidad').text(`${data.parts.amount} / ${data.parts.max}`);

	setTimeout(() => {
		$('.progress-c.materiales .bar').css('width', `${uncutPercentage}%`);
		$('.progress-c.partes .bar').css('width', `${cocainePercentage}%`);
	}, 100);
	uncutPercentage == 0
		? $('.fabricar-partes').addClass('disable')
		: $('.fabricar-partes').removeClass('disable').addClass('ready');

	partsBunker = data.parts.amount;
}

function updateButtonsMeta(data) {
	!data.security
		? $('.btn-action.security').removeClass('disable')
		: $('.btn-action.security').addClass('disable');

	if (!data.upgrade && data.basic) {
		$('.btn-action.upgrade').removeClass('disable');
	} else {
		$('.btn-action.upgrade').addClass('disable');
	}
	!data.cams
		? $('.btn-action.cameras').removeClass('disable')
		: $('.btn-action.cameras').addClass('disable');

	if (data.basic) {
		$('.btn-action.gestion-operarios').removeClass('disable');
		$('.btn-action.basic').addClass('disable');
	} else {
		$('.btn-action.basic').removeClass('disable');
		$('.btn-action.gestion-operarios').addClass('disable');
	}

	$('.timer').removeClass('active');

	if (typeof data.cooking == 'number') {
		$('.timer.meta').addClass('active');
	}

	if (data.package) {
		$('.timer.bolsas').addClass('active');
	}
}

function updateButtonsCoke(data) {
	!data.security
		? $('.btn-action.security').removeClass('disable')
		: $('.btn-action.security').addClass('disable');

	// if (!data.upgrade && data.basic) {
	// 	$('.btn-action.upgrade').removeClass('disable');
	// } else {
	// 	$('.btn-action.upgrade').addClass('disable');
	// }
	!data.cams
		? $('.btn-action.cameras').removeClass('disable')
		: $('.btn-action.cameras').addClass('disable');

	!data.upgrade
		? $('.btn-action.upgrade').removeClass('disable')
		: $('.btn-action.upgrade').addClass('disable');

	$('.timer').removeClass('active');

	if (typeof data.cooking == 'number') {
		$('.timer.cortada').addClass('active');
	}

	if (data.package) {
		$('.timer.figuras').addClass('active');
	}
}

function updateButtonsBunker(data) {
	!data.security
		? $('.btn-action.security').removeClass('disable')
		: $('.btn-action.security').addClass('disable');

	// if (!data.upgrade && data.basic) {
	// 	$('.btn-action.upgrade').removeClass('disable');
	// } else {
	// 	$('.btn-action.upgrade').addClass('disable');
	// }
	!data.cams
		? $('.btn-action.cameras').removeClass('disable')
		: $('.btn-action.cameras').addClass('disable');

	!data.upgrade
		? $('.btn-action.upgrade').removeClass('disable')
		: $('.btn-action.upgrade').addClass('disable');

	!data.isolation
		? $('.btn-action.isolation').removeClass('disable')
		: $('.btn-action.isolation').addClass('disable');

	$('.timer').removeClass('active');

	if (typeof data.building == 'number') {
		$('.timer.partes').addClass('active');
	}
}

function updatePricesMeta(prices) {
	$('.meta .add-operario .money').text(prices.worker + '$');
	$('.meta .mejoras .security .money').text(prices.security + '$');
	$('.meta .mejoras .basic .money').text(prices.basic + '$');
	$('.meta .mejoras .upgrade .money').text(prices.upgrade + '$');
	$('.mejoras .cameras .money').text(prices.cams + '$');
}

function updatePricesCoke(prices) {
	$('.coca .add-operario-coca .money').text(prices.worker + '$');
	$('.coca .mejoras .security .money').text(prices.security + '$');
	$('.coca .mejoras .upgrade .money').text(prices.upgrade + '$');
	$('.mejoras .cameras .money').text(prices.cams + '$');
}

function updatePricesBunker(prices) {
	$('.armas .add-operario-armas .money').text(prices.worker + '$');
	$('.armas .mejoras .security .money').text(prices.security + '$');
	$('.armas .mejoras .upgrade .money').text(prices.upgrade + '$');
	$('.armas .mejoras .isolation .money').text(prices.isolation + '$');
	$('.armas .mejoras .cameras .money').text(prices.cams + '$');
}

function modalFabricarArmas() {
	fetch('GetBunkerWeapons', {}).done((cb) => {
		if (cb && cb.length > 0) {
			TriggerCallback('origen_ilegal:server:GetGangWeaponSkill', {}).done(
				(level) => {
					level.level = level.level + 1;
					let html = '';
					cb.map((arma) => {
						html += `
					<div class="arma ${level.level >= arma.level ? 'accesible' : 'bloqueado'}" label="${
							arma.label
						}" image="${arma.image}" level-label="${
							arma.level_label
						}" level="${arma.level}" partes="${arma.parts}" weapon="${
							arma.weapon
						}">
						<div class="bg"></div>
						<div class="arma-level">${arma.level_label}</div>
						<div class="img-container">
							<div class="bg-img"></div>

							<img src="${inventoryPath}${arma.image}">
						</div>
						<div class="label-arma">
							${arma.label}
						</div>
					</div>`;
					});

					OpenModal(
						`
					<i class="fa-solid fa-gun"></i> ${translate.weapon_manufacturing}
				`,
						`<div class="row">
						<div class="col-4">
							<div class="container-armas">
								<h3>Weapon list</h3>
								<input placeholder=${translate.search_weapon} class="form-control input-buscar-arma pt-0 pb-0">
								<div class="lista-armas">
									${html}
								</div>
							</div>
						</div>
						<div class="col-8">
							<div class="info-craft">
								<h3>${translate.manufacturing_information}</h3>

								<div class="show-info">
									<div class="row mt-3 ">
										<div class="col-6">
											<div class="d-flex justify-content-start align-items-center gap-3 flex-column">
												<h4>${translate.required_parts}</h4>
												<div class="requerido-container requeridas">
													<img src="assets/piezas.png">
													<div class="quantity">x10</div>
												</div>
											</div>
										</div>
										<div class="col-6">
											<div class="d-flex justify-content-start align-items-center gap-3 flex-column">
												<h4>${translate.availed_parts}</h4>
												<div class="requerido-container disponibles">
													<img src="assets/piezas.png">
													<div class="quantity">x10</div>
												</div>
											</div>
										</div>
										<div class="col-12 mt-4">
											<div class="d-flex justify-content-start align-items-center flex-column">
												<div class="arma-label">
													Walther P99
												</div>
												<div class="img-container">
													<div class="blur-bg"></div>
													<img class="img-arma" src="./assets/imgLocales/ugxqD4G.png">

												</div>
												<button class="btn btn-action-2 mt-5 btn-fabricar-arma"><i class="fa-solid fa-pen-ruler"></i> ${translate.craft_this_weapon}</button>

											</div>

										</div>
									</div>
									<div class="fabricando">
										<h4>${translate.crafting_weapon}</h4>
										<div class="progress-fabricacion">
											<div class="bar-fabricacion">
												<div class="animacion"></div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>`,
						`<div></div>`,
						translate.close,
						80
					);
				}
			);
		}
	});
}

$(document).on('click', '.arma.accesible', function () {
	if (!$(this).hasClass('selected')) {
		$('.arma').removeClass('selected');
		$(this).addClass('selected');
		const label = $(this).attr('label');
		const image = $(this).attr('image');
		const level = $(this).attr('level');
		const levelLabel = $(this).attr('level-label');
		const partes = $(this).attr('partes');
		const weapon = $(this).attr('weapon');
		const time = $(this).attr('time');
		const duration = $(this).attr('duration');

		if (!$('.info-craft').hasClass('show')) {
			loadWeapon(label, image, level, levelLabel, partes, weapon);
		} else {
			$('.info-craft').removeClass('show');
			setTimeout(() => {
				loadWeapon(label, image, level, levelLabel, partes, weapon);
			}, 500);
		}
	}
});

let timeout;

function loadWeapon(label, image, level, levelLabel, partes, weapon) {
	const $infoCraft = $('.info-craft');
	const $requeridasQuantity = $infoCraft.find('.requeridas .quantity');
	const $disponiblesQuantity = $infoCraft.find('.disponibles .quantity');
	const $requeridoContainerDisponibles = $infoCraft.find('.requerido-container.disponibles');
	const $btnFabricarArma = $('.btn-fabricar-arma');

	$requeridasQuantity.text('x' + partes);
	$disponiblesQuantity.text('x' + partsBunker);

	if (partsBunker < partes) {
		$requeridoContainerDisponibles.addClass('sin-partes');
		$btnFabricarArma
			.attr('disabled', true)
			.html(`<i class="fa-solid fa-xmark"></i> ${translate.no_parts}`);
	} else {
		$requeridoContainerDisponibles.removeClass('sin-partes');
		$btnFabricarArma
			.attr('disabled', false)
			.html(`<i class="fa-solid fa-pen-ruler"></i> ${translate.craft_this_weapon}`)
			.attr('weapon', weapon)
			.attr('partes', partes);
	}

	$infoCraft.find('.arma-label').text(label);
	$infoCraft.find('.img-arma').attr('src', `${inventoryPath}` + image);

	clearInterval(timeout);

	if (labData.ipl.mounting && labData.ipl.mounting.weapon == weapon) {
		$infoCraft.find('.show-info').addClass('proceso');
		TriggerCallback('OsTime', {}).done((cb) => {
			if (!labData.ipl.mounting) {
				labData.ipl.mounting = {};
				labData.ipl.mounting.time = new Date().getTime();
			}
			if (labData.ipl.mounting.time) {
				timeout = setInterval(() => {
					actualizarBarraDeProgreso(
						cb,
						labData.ipl.mounting ? labData.ipl.mounting.time : 'error',
						labData.ipl.mounting ? labData.ipl.mounting.needtime : 'error',
						weapon
					);
					cb++;
				}, 1000);
			}
		});
	} else {
		$infoCraft.find('.show-info').removeClass('proceso');
	}

	if (labData.ipl.mounting) {
		$btnFabricarArma
			.attr('disabled', true)
			.html(`<i class="fa-solid fa-xmark"></i> ${translate.already_crafting}`);
	} else {
		$btnFabricarArma
			.attr('disabled', false)
			.html(`<i class="fa-solid fa-pen-ruler"></i> ${translate.craft_this_weapon}`)
			.attr('weapon', weapon)
			.attr('partes', partes);
	}

	$infoCraft.addClass('show');
	s_swipe2.currentTime = '0';
	s_swipe2.play();
}  

$(document).on('input', '.input-buscar-arma', function () {
	const value = $(this).val().toLowerCase();
	$('.c-modal .lista-armas .label-arma').each(function () {
		if ($(this).text().toLowerCase().indexOf(value) === -1) {
			$(this).parent().hide();
		} else {
			$(this).parent().show();
		}
	});
});

$(document).on('click', '.btn-fabricar-arma', function () {
	const $this = $(this);
	const weapon = $this.attr('weapon');
	const partes = $this.attr('partes');

	$this.attr('disabled', true);

	TriggerCallback('origen_ilegal:server:MountWeapon', {
		weapon,
		code: labData.code
	}).done((cb) => {
		if (typeof cb === 'object') {
			const $showInfo = $('.show-info');
			$showInfo.addClass('proceso');
			partsBunker -= partes;
			$('.info-craft .disponibles .quantity').text('x' + partsBunker);

			if (partsBunker < partes) {
				$('.info-craft .disponibles').addClass('sin-partes');
			}


			TriggerCallback('OsTime', {}).done((cb) => {
				if (!labData.ipl.mounting) {
					labData.ipl.mounting = {};
					labData.ipl.mounting.time = new Date().getTime();
				}

				if (labData.ipl.mounting.time) {
					timeout = setInterval(() => {
						actualizarBarraDeProgreso(
							cb,
							labData.ipl.mounting ? labData.ipl.mounting.time : 'error',
							labData.ipl.mounting
								? labData.ipl.mounting.needtime
								: 'error',
							weapon
						);
						cb++;
					}, 1000);
				}
			});
		} else {
			sendNotification('error', cb);
			$this.attr('disabled', false);
		}
	});
});  

function actualizarBarraDeProgreso(timestampActual, timestampInicio, duracionProceso, weapon) {
	if (timestampInicio === 'error') {
		clearInterval(timeout);
		$('.btn-fabricar-arma')
			.attr('disabled', true)
			.html(translate.take_weapon_warehouse);
		$('.show-info').removeClass('proceso');
	} else {
		const tiempoTranscurrido = Math.min(timestampActual - timestampInicio, duracionProceso);
		const porcentaje = (tiempoTranscurrido / duracionProceso) * 100;

		const $barFabricacion = $('.bar-fabricacion');
		$barFabricacion.css('width', porcentaje + '%');

		if (porcentaje >= 100) {
			$barFabricacion.css('width', '100%');
			if (!labData.ipl.mounting || labData.ipl.mounting.weapon !== weapon) {
				clearInterval(timeout);
				$('.btn-fabricar-arma')
					.attr('disabled', true)
					.html('Pick up the weapon in the warehouse');
				$('.show-info').removeClass('proceso');
				sendNotification('success', translate.now_take_weapon);
			}
		}
	}
}

$(document).on('click', '.radio .radio-category .toggle-category', function () {
	$(this).parent().toggleClass('toggle');
});

$(document).on('click', '.gang.radio .radio-category .category-title', function () {
	let id = $(this).parent().attr('frec');

	exportEvent(RADIO_SCRIPT, 'SetMultiFrec', ['gang_' + playerGang, id]);
	actualRadio = 'gang';
});

$(document).on('click', '.gang.radio .disconnect-button', function () {
	$(this).parent().find('.freq-name').removeClass('text-success').text('DESCONECTADO');
	$(this)
		.animate(
			{
				height: '0vh',
				opacity: 0
			},
			500,
			'easeOutBounce'
		)
		.hide(0);

	exportEvent(RADIO_SCRIPT, 'SetMultiFrec', ['gang_' + playerGang, 'none']);
	actualRadio = '';
});

$(document).on('click', '.ilegal-quickmenu-bg', function () {
	closeQuickMenu();
});

radioFunctions = {
	radioLoad: (gang, type) => {
		radioFunctions.loadAllPlayers(gang, type);
		let group = 'gang_';
		if (type == 'radio-busniess') {
			group = 'business_';
		}
		let updateCounter = 0;
		$('.user-list').sortable({
			connectWith: '.user-list',
			// cursorAt: { left: 70, top: 70 },
			items: '.radio-user',
			placeholder: 'radio-hover',
			update: function (event, ui) {
				updateCounter++;
				if (updateCounter == 2) {
					radioFunctions.updateChannelUsers(ui.sender.parent());
					radioFunctions.updateChannelUsers(ui.item.parent().parent());
					exportEvent(RADIO_SCRIPT, 'MovePlayerMultiFrec', [
						$(ui.item).attr('source'),
						group + gang,
						$(ui.item).parent().parent().attr('frec')
					]);
				}
			},
			stop: function (event, ui) {
				updateCounter = 0;
			}
		});
	},
	setFrecuencias: (gang, type) => {
		return new Promise(function (resolve, reject) {
			let event = 'LoadRadio';
			let clase = '.gang';
			if (type == 'radio-business') {
				event = 'LoadRadioBusiness';
				clase = '.negocio';
			}

			fetch(event, {}).done((radiodata) => {
				if (radiodata) {
					radioFunctions.setFrecCabecera(radiodata.myfrec.toUpperCase(), clase);
					let listFrecuencias = '';

					radiodata.freclist.map((frecuencia) => {
						listFrecuencias += `
                        <div class="radio-category toggle vacio" frec="${stringToUrl(
							frecuencia
						)}">
                            <div class="category-title">
                                ${frecuencia}
                            </div>
                            <div class="connected-users text-danger">
                                <i class="lni lni-users"></i> <span class="number">0</span>
                            </div>
                            <div class="toggle-category">
                                <i class="lni lni-chevron-down"></i>
                            </div>
                            <div class="user-list" frecuencia="f-1">

                            </div>
                            <div class="no-users scale-in">
                                ${translate.no_users_in_frequency}
                            </div>
                        </div>
                        `;
					});
					$(clase + ' .radio-list').html(listFrecuencias);
					radioFunctions.radioLoad(gang, type);
				} else {
					$(clase + ' .radio-list').html(
						`<div class="text-danger w-100 text-center text-uppercase">${translate.no_radio}</div>`
					);
				}

				resolve();
			});
		});
	},
	radioNetEvents: (event) => {
		switch (event.radio) {
			case 'AddPlayerMultiFrec':
				radioFunctions.addPlayerToFrec(event.frec, event.id, event.data);

				if (event.i) {
					frecuenciaActual = event.frec;
					let clase = '.negocio';
					if (actualRadio == 'gang') {
						clase = '.gang';
					}
					radioFunctions.setFrecCabecera(event.frec, clase);
				}

				break;

			case 'Talking':
				radioFunctions.talking(event.target, event.value);
				break;

			case 'RemovePlayerMultiFrec':
				radioFunctions.removePlayerFromFrec(event.frec, event.id);
				break;

			case 'SetMuted':
				radioFunctions.setMuted(event.id, event.value);
				break;
			case 'SetReady':
				radioFunctions.setReady(event.id, event.value);
				break;
			case 'forceDisconnect':
				$(this).parent().find('.freq-name').removeClass('text-success').text('DESCONECTADO');
				$(this)
					.animate(
						{
							height: '0vh',
							opacity: 0
						},
						500,
						'easeOutBounce'
					)
					.hide(0);
			
				exportEvent(RADIO_SCRIPT, 'SetMultiFrec', ['gang_' + playerGang, 'none']);
				actualRadio = '';
				break;
			case 'Disconnected':
				let clase = '.negocio';
				if (actualRadio == 'gang') {
					clase = '.gang';
				}
				radioFunctions.setFrecCabecera('NONE', clase);
				break;
		}
	},
	updateChannelUsers: (channel) => {
		const nUsers = channel.find('.radio-user').length;
		channel.find('.connected-users .number').text(nUsers);
		if (nUsers > 0) {
			channel
				.find('.connected-users')
				.removeClass('text-danger')
				.addClass('text-success');
			// channel.find(".no-users").remove();ç
			channel.removeClass('vacio');
		} else {
			channel
				.find('.connected-users')
				.removeClass('text-success')
				.addClass('text-danger');
			channel.addClass('vacio').addClass('toggle');
		}
	},
	setSpeaking: (user, speaking) => {
		if (speaking) {
			user.find('.radio-user .speaking').css('opacity', 1);
		} else {
			user.find('.radio-user .speaking').css('opacity', 0);
		}
	},

	setSilenced: (user, silenced) => {
		if (silenced) {
			user.find('.radio-user .volume-muted').css('opacity', 1);
		} else {
			user.find('.radio-user .volume-muted').css('opacity', 0);
		}
	},

	loadAllPlayers: (gang, type) => {
		let group = 'gang_';
		if (type == 'radio-business') {
			group = 'business_';
		}

		TriggerCallback(RADIO_SCRIPT + ':GetMultiFrecs', { group: group + gang }).done(
			(cb) => {
				if (cb) {
					Object.entries(cb).map(([key, value]) => {
						let aum;

						Object.entries(value).map(([id, data]) => {
							if (id == 0) aum = true;
							if (aum) id++;
							radioFunctions.addPlayerToFrec(key, id, data);
						});
					});
				}
			}
		);
	},
	addPlayerToFrec: (frec, id, data) => {
		if (frec == frecuenciaActual) {
			s_talkon.currentTime = '0';
			s_talkon.play();
		}
		if (
			$('.radio .radio-category[frec="' + frec + '"] .user-list .source-' + id)
				.length == 0
		) {
			$('.radio .radio-category[frec="' + frec + '"] .user-list').append(`
            <div class="radio-user source-${id}" source="${id}">
                <div class="d-flex align-items-center w-100">
                    <span class="circle ${
						data.ready ? 'green' : 'red'
					}"></span> <span class="user-name">${
				data.name
			}</span> <span class="user-rango badge ms-2 bg-morado">${data.grade}</span>
                </div>
                <div class="volume-muted" style="${
					!data.muted ? 'opacity: 0' : 'opacity: 1'
				}">
                    <img src="./assets/volume-mute.png" class="radio-icon">
                </div>
                <div>
                    <img src="./assets/hablando.svg" class="speaking">
                </div>
            </div>
            `);
			$('.radio .radio-category[frec="' + frec + '"]').removeClass('toggle');
			radioFunctions.updateChannelUsers(
				$('.radio .radio-category[frec="' + frec + '"]')
			);
		}
	},
	removePlayerFromFrec: (frec, id) => {
		if (
			$('.radio .radio-category[frec="' + frec + '"] .user-list .source-' + id)
				.length > 0
		) {
			$(
				'.radio .radio-category[frec="' + frec + '"] .user-list .source-' + id
			).remove();
			radioFunctions.updateChannelUsers(
				$('.radio .radio-category[frec="' + frec + '"]')
			);
		}
	},

	setMuted: (target, value) => {
		$('.radio .radio-category .source-' + target + ' .volume-muted').css(
			'opacity',
			value ? 1 : 0
		);
	},

	setReady: (target, value) => {
		$('.radio .radio-category .source-' + target + ' .circle')
			.removeClass('red')
			.removeClass('green')
			.addClass(value ? 'green' : 'red');
	},

	talking: (target, value) => {
		if (!value) {
			s_talkoff.currentTime = '0';
			s_talkoff.play();
		}
		$('.radio .radio-category .source-' + target + ' .speaking').css(
			'opacity',
			value ? 1 : 0
		);
	},
	setAsignacion: (btn) => {
		$(btn).addClass('seleccionando').text(' - ');
		$(btn).on('keydown', function (event) {
			//Obtengo la tecla pulsada, la convierto en mayuscula y la pinto en el boton
			let tecla = false;
			let regex = /^[a-zA-Z0-9]+$/;
			let action = $(this).attr('id');
			if (teclas[event.keyCode]) {
				tecla = teclas[event.keyCode];
			} else {
				tecla = String.fromCharCode(event.keyCode).toUpperCase();
			}
			if (tecla && regex.test(tecla)) {
				exportEvent(RADIO_SCRIPT, 'RadioAddKeyBind', ['keyboard', tecla, action]);
				$(btn).removeClass('seleccionando').off('keydown');
				$('.key-' + tecla)
					.removeClass('key-' + tecla)
					.addClass('key--')
					.html(' - ');
				$(btn)
					.removeClass('key-' + $(btn).html().trim())
					.addClass('key-' + tecla)
					.html(tecla);
			}
		});
	},
	setFrecCabecera: (frec, clase) => {
		let clase2;
		let clase3;
		clase == '.negocio'
			? (clase2 = '.negocio .connected-zone .disconnect-button')
			: (clase2 = '.gang.radio .connected-zone .disconnect-button');
		clase == '.negocio'
			? (clase3 = '.negocio .freq-name')
			: (clase3 = '.gang.radio .freq-name');

		if (frec != 'NONE') {
			$(clase3).text(frec).addClass('text-success');
			$(clase2).show(0).animate(
				{
					height: '2vh',
					opacity: 1
				},
				500,
				'easeInOutCubic'
			);
		} else {
			$(clase3).find('.freq-name').removeClass('text-success').text(translate.disconnected);
			$(clase2)
				.animate(
					{
						height: '0vh',
						opacity: 0
					},
					500,
					'easeOutBounce'
				)
				.hide(0);
		}
	}
};

function openQuickMenu() {
	radioFunctions.setFrecuencias(playerGang, 'radio-gang');
	$('.ilegal-quickmenu').addClass('show').css('display', 'block');
	s_swipe.currentTime = '0';
	s_swipe.play();
}

function closeQuickMenu() {
	$('.ilegal-quickmenu').removeClass('show');
	s_swipe.currentTime = '0';
	s_swipe.play();
	fetch('focus', {});
}

function stringToUrl(string) {
	return string
		.normalize('NFD')
		.replace(/[\u0300-\u036f]/g, '')
		.toLowerCase()
		.replace(/ /g, '-')
		.replace(/á/g, 'a')
		.replace(/é/g, 'e')
		.replace(/í/g, 'i')
		.replace(/ó/g, 'o')
		.replace(/ú/g, 'u')
		.replace(/ñ/g, 'n')
		.replace(/ü/g, 'u');
}

$(document).on('click', '.gang-general .ver-armas', function () {
	$('.gang-general').fadeOut(300, function () {
		$('.section-content.armas').fadeIn(300);
	});
});

$(document).on('click', '.armas .volver-gang', function () {
	$('.section-content.armas').fadeOut(300, function () {
		$('.gang-general').fadeIn(300);
	});
});

$(document).on('click', '.command', function (e) {
	let command = $(this).attr('event');
	$.post('https://origen_ilegal/ExecuteCommand', JSON.stringify({ command: command }));
	closeQuickMenu();
});

$(document).on('click', '.event', function (e) {
	let event = $(this).attr('event');
	$.post('https://origen_ilegal/ExecuteEvent', JSON.stringify({ event }));
	closeQuickMenu();
});

//----------------------------------------------------------------//
const s_over = new Audio('https://origennetwork.com/music/v7/over.wav?2');
const s_transition = new Audio('https://origennetwork.com/music/v7/transition.ogg');
const s_transition2 = new Audio('https://origennetwork.com/music/v7/transition2.wav');
const s_success = new Audio('https://origennetwork.com/music/v7/confirm.mp3');

s_click.volume = 0.1;
s_over.volume = 0.1;
s_transition.volume = 0.2;
s_transition2.volume = 0.1;
s_talkoff.volume = 0.3;
s_talkon.volume = 0.5;
s_success.volume = 0.2;

s_unlock.volume = 1;

let creation = false;

//SONIDOS

$(document).on(
	'mouseenter',
	'.btn-sound, .mercado-item, .swiper-button-next, .swiper-button-prev, .missions-button, .list-item, .spawn, .btn-aparecer, .radio-button, .duty-button, .tabs-list .tab, .back-home, .btn-cancel, .btn-modal, .item-flex-box, .button-settings, .btn-comprar-carrito, .delete-item, .back-section, .secondary-box, .zona-apertura, .app-box, .btn-action_menu, .btn-card-home, .btn-search, .white-block, .btn',
	function () {
		s_over.currentTime = '0';
		s_over.play();
	}
);

$(document).on(
	'click',
	'.btn-sound, .mercado-item, .swiper-button-next, .swiper-button-prev, .missions-button, .list-item, .spawn, .btn-aparecer, .radio-button, .duty-button, .tabs-list .tab, .back-home, .btn-cancel, .btn-modal, .item-flex-box, .button-settings, .btn-comprar-carrito, .delete-item, .back-section, .secondary-box, .app-box, .btn-action_menu, .btn-card-home, .btn-search, .white-block, .btn',
	function () {
		s_click.currentTime = '0';
		s_click.play();
	}
);

$.get('./apps/gangs.html', function (data) {
	if (data) {
		$('.apps').html(data);
	} else {
		console.log('Error al cargar el HTML');
	}
});

function navigate(from, to) {
	$(from)
		.removeClass('scale-in')
		.addClass('scale-out')
		.fadeOut(300, function () {
			$(to).removeClass('scale-out').addClass('scale-in').fadeIn(300);
		});
}

window.addEventListener('message', function (event) {
	if (event.data.open) {
		$('.app-container').removeClass('activa').hide();
		if (!creation) {
			$('.gangs .back-section').css('display', 'none');
			$('.gang-home').addClass('activa').show();

			gangFunctions.loadGang().then(() => {
				$('.screen').css('display', 'block');
				$('.screen').addClass('show');
				s_transition.currentTime = '0';
				s_transition.play();
				eventKeydown();
			});
		} else {
			$('.screen').css('display', 'block');
			$('.screen').addClass('show');
			s_transition.currentTime = '0';
			s_transition.play();
			eventKeydown();
		}
	}
	if (event.data.action) {
		switch (event.data.action) {
			case 'SetupGangCreation':
				this.setTimeout(() => {
					$('.gang-home').removeClass('activa').hide();
					$('.gang-creator').addClass('activa').show();
				}, 1000);
				creation = true;
				break;

			case 'HideCamHud':
				$('.cam-overlay').fadeOut(300);
				break;

			case 'GangCreated':
				$('.gangs .gang-creator .pasos.activa').removeClass('activa');
				$('.gangs .gang-creator .pasos.tres').addClass('activa');
				this.setTimeout(() => {
					$('.gang-home').removeClass('activa').hide();
					$('.gang-creator').addClass('activa').show();
					creation = false;
				}, 500);
				break;

			case 'InviteToGang':
				gangFunctions.sendGangInvitation(
					event.data.id,
					event.data.label,
					event.data.grade,
					event.data.gradelabel
				);

				break;

			case 'UpdateMyGang':
				gangFunctions.updateGang(event.data.Data);

				break;

			case 'ForceNotification':
				sendNotification('success', event.data.notify);
				break;

			case 'ShowTerritories':
				$('.external-map').fadeIn(300);
				loadMapItem(
					event.data.territories,
					event.data.color,
					event.data.discovered,
					event.data.radius
				);
				break;
			default:
				break;
		}
	}
});

function eventKeydown() {
	$(document).keydown(function (event) {
		var keycode = event.keyCode ? event.keyCode : event.which;

		if (keycode == '118' || keycode == '27') {
			closeMenu();
		}
	});
}

function timeStampToDate(timeStamp) {
	let date = new Date(timeStamp);
	let day = date.getDate();
	let month = date.getMonth() + 1;
	let year = date.getFullYear();
	let hour = date.getHours();
	let minutes = date.getMinutes();
	if (minutes < 10) {
		minutes = '0' + minutes;
	}
	return { date: `${day}/${month}/${year}`, time: `${hour}:${minutes}` };
}

function isJsonString(str) {
	try {
		JSON.parse(str);
	} catch (e) {
		return false;
	}
	return true;
}

/*MODAL*/
function OpenModalMenu(title, content, footerButtons, closeText, width) {
	$('.screen').append(`
    <div class="c-modal fadeIn">
       <div class="modal-block">
            <div class="modal-content scale-in-2" style="width: ${
				width ? width + 'vh' : 'max-content'
			}">
                <div class="modal-header">

                    <h2 class="title">${title}</h2>
                </div>
                <div class="modal-body">
                    ${content}
                </div>
                <div class="modal-footer">
                    ${footerButtons}
                    <button class="btn-cancel" onclick='CloseModal()'>${closeText}</button>
                </div>
            </div>
        </div>
    </div>
    `);
}

function OpenModalInvi(title, content, footerButtons, closeText, width) {
	$('body').append(`
    <div class="c-modal fadeIn invi">
       <div class="modal-block">
            <div class="modal-content scale-in-2" style="width: ${
				width ? width + 'vh' : 'max-content'
			}">
                <div class="modal-header">

                    <h2 class="title">${title}</h2>
                </div>
                <div class="modal-body">
                    ${content}
                </div>
                <div class="modal-footer">
                    ${footerButtons}
                    <button class="btn-cancel" onclick='CloseModal()'>${closeText}</button>
                </div>
            </div>
        </div>
    </div>
    `);
}

/*MODAL*/

function stringToUrl(string) {
	return string
		.normalize('NFD')
		.replace(/[\u0300-\u036f]/g, '')
		.toLowerCase()
		.replace(/ /g, '-')
		.replace(/á/g, 'a')
		.replace(/é/g, 'e')
		.replace(/í/g, 'i')
		.replace(/ó/g, 'o')
		.replace(/ú/g, 'u')
		.replace(/ñ/g, 'n')
		.replace(/ü/g, 'u');
}

function nameToId(name) {
	return name
		.normalize('NFD')
		.replace(/[\u0300-\u036f]/g, '')
		.toLowerCase()
		.replace(/ /g, '-')
		.replace(/á/g, 'a')
		.replace(/é/g, 'e')
		.replace(/í/g, 'i')
		.replace(/ó/g, 'o')
		.replace(/ú/g, 'u')
		.replace(/ñ/g, 'n')
		.replace(/ü/g, 'u')
		.replace(/[^a-z0-9-]/g, '');
}

function closeMenu() {
	$.post('https://origen_ilegal/close', JSON.stringify({}));
	$('.screen').removeClass('show');
	$('.screen').css('display', 'none');
	$('.home').off('keydown');
	setTimeout(() => {
		$('.lista-comercios').css('opacity', 0);
	}, 100);
}

function unlockItem(title, image, size) {
	$('.unlock .title').text(title);
	image ? $('.unlock img').attr('src', image) : null;
	size ? $('.unlock img').css('width', size) : null;
	s_unlock.currentTime = '0';
	s_unlock.play();
	$('.unlock').fadeIn(300);
}

$(document).on('click', '.confirm-item', function () {
	$('.unlock').fadeOut(300);
});

function loadMapItem(territories, color, discovered, radius) {
	$(document).keydown(function (event) {
		var keycode = event.keyCode ? event.keyCode : event.which;

		if (keycode == '118' || keycode == '27') {
			$.post('https://origen_ilegal/focusoff', JSON.stringify({}));
			$('.external-map').fadeOut(300);
		}
	});
	cargarMapaTerritoriosItem();
	territories.map((territorie, index) => {
		addTerritorioItem(
			parseFloat(territorie.coords.y.toFixed(2)),
			parseFloat(territorie.coords.x.toFixed(2)),
			radius,
			territorie.name,
			100,
			color
		);

		territorie.npcs?.map((npc, i) => {
			CreateBlipItem(
				mapTerritorios2,
				i + 1,
				{
					x: parseFloat(npc.coords.x.toFixed(2)),
					y: parseFloat(npc.coords.y.toFixed(2))
				},
				MarkerBlips['npc'],
				`<div>${npc.name}</div>`
			);
		});
	});
	discovered.map((territorie) => {
		addTerritorioItem(
			parseFloat(territorie.coords.y.toFixed(2)),
			parseFloat(territorie.coords.x.toFixed(2)),
			config.TerritoryRadius,
			"<small style='font-size:1.5vh;'>TERRITORIO AVISTADO</small><div>" +
				territorie.name +
				'</div>',
			100,
			territorie.color
		);
	});
}

function OpenModalAdmin(title, content, footerButtons, closeText, width) {
	$('.admin_panel_contenedor').append(`
    <div class="c-modal fadeIn">
       <div class="modal-block">
            <div class="modal-content scale-in-2" style="width: ${
				width ? width + 'vh' : 'max-content'
			}">
                <div class="modal-header">

                    <h2 class="title">${title}</h2>
                </div>
                <div class="modal-body">
                    ${content}
                </div>
                <div class="modal-footer">
                    ${footerButtons}
                    <button class="btn-cancel" onclick='CloseModal()'>${closeText}</button>
                </div>
            </div>
        </div>
    </div>
    `);
}

function copyGangId(id) {
	const el = document.createElement('textarea');
	el.value = id;
	document.body.appendChild(el);
	el.select();
	document.execCommand('copy');
	document.body.removeChild(el);
	sendNotification('success', translate.copied_id);
}

function saveGangFocus(id) {
	const focus = $('#focus').val();
	TriggerCallback('origen_ilegal:server:ChangeFocusPanel', {id: id, focus: focus}).then(
		(data) => {
			if (data) {
				sendNotification('success', translate.focus_saved);
				renderGangsListTable();
				CloseModal();
			} else {
				sendNotification('error', translate.focus_saved_error);
				CloseModal();
			}
		}
	);
}

function changeGangFocus(id, label) {
	OpenModalAdmin(
		translate.changing_focus + " " + label,
		`
		<div class="form-group">
			<label for="focus">${translate.focus}</label>
			<select name="focus" id="focus">
				<option value="weed">${translate.weed}</option>
				<option value="meth">${translate.meth}</option>
				<option value="coke">${translate.coke}</option>
				<option value="bunker">${translate.bunker}</option>
			</select>
			
		</div>
		`,
		`<button class="btn-cancel" onclick="saveGangFocus('${id}')">${translate.save}</button>`,
		translate.cancel
	)
}

function deleteGangConfirm(id) {
	TriggerCallback('origen_ilegal:server:DeleteGangPanel', {id: id}).then(
		(data) => {
			if (data) {
				sendNotification('success', translate.gang_deleted_noty);
				renderGangsListTable();
				CloseModal();
			} else {
				sendNotification('error', translate.gang_deleted_error_noty);
				CloseModal();
			}
		}
	);
}

function deleteGang(id, label) {
	OpenModalAdmin(
		translate.delete_gang + " " + label,
		`<p>¿${translate.delete_gang_help} ${label}?</p>`,
		`<button class="btn-cancel" onclick="deleteGangConfirm('${id}')">${translate.delete}</button>`,
		translate.cancel
	);
}

function saveMaxMembers(id) {
	const maxMembers = $('#maxMembers').val();
	TriggerCallback('origen_ilegal:server:ChangeMaxMembersPanel', {id: id, maxMembers: maxMembers}).then(
		(data) => {
			if (data) {
				sendNotification('success', translate.max_members_saved);
				renderGangsListTable();
				CloseModal();
			} else {
				sendNotification('error', translate.max_members_saved_error);
				CloseModal();
			}
		}
	);
}

function changeMaxMembers(id, maxMembers, currentValue) {
	OpenModalAdmin(
		translate.change_max_members + " " + maxMembers,
		`
		<div class="form-group">
			<label for="maxMembers">${translate.max_members}</label>
			<input type="number" id="maxMembers" class="form-control" value="${currentValue}">
		</div>
		`,
		`<button class="btn-cancel" onclick="saveMaxMembers('${id}')">${translate.save}</button>`,
		translate.cancel
	)
}


$(document).on('input', '.admin_panel_input_search', function () {
	const value = $(this).val().toLowerCase();
	$('.admin_panel .gang_list_table tr').each(function () {
		if ($(this).text().toLowerCase().indexOf(value) === -1) {
			$(this).hide();
		} else {
			$(this).show();
		}
	});
});

function renderGangsListTable() {
    $('.admin_panel .gang_list_table').html('');
    TriggerCallback('origen_ilegal:server:GetGangListTable', {}).then(
        (data) => {
            if (data) {
                const array = Object.values(data);
                array.map((gang) => {
                    $('.admin_panel .gang_list_table').append(`
                    <tr>
                        <td>${gang.label}</td>
                        <td class="level">${gang.level}</td>
                        <td class="focus">${focusLabels[gang.focus]}</td>
                        <td class="members">${gang.players.length}</td>
                        <td class="maxmembers">${gang.max_members}</td>
                        <td style="text-align: center;">
                            <button class="btn-admin" onclick="copyGangId('${gang.id}')">
                                <span class="iconify" data-icon="mdi:content-copy"></span>
                                <span>${translate.copy_id}</span>
                            </button>
                            <button class="btn-admin" onclick="changeMaxMembers('${gang.id}', '${gang.label}', '${gang.max_members}')">
                                <span class="iconify" data-icon="mdi:account-group"></span>
                                <span>${translate.change_max_members}</span>
                            </button>
                            <button class="btn-admin" onclick="changeGangFocus('${gang.id}', '${gang.label}')">
                                <span class="iconify" data-icon="mdi:swap-horizontal"></span>
                                <span>${translate.change_focus}</span>
                            </button>
                            <button class="btn-admin btn-delete" onclick="deleteGang('${gang.id}', '${gang.label}')">
                                <span class="iconify" data-icon="mdi:delete"></span>
                                <span>${translate.delete}</span>
                            </button>
                        </td>
                    </tr>
                    `);
                });
            }
        }
    );
}