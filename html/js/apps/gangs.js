let gangData;
let config;
let actualEvidenceGang;
let gangStats;
let myGangGrade;
let graficaGang;
let gangActivity;
let catLogros = [];
let configArmas = {
	common: {
		label: 'Common',
		bgColor: 'rgb(155, 155, 155)',
		textColor: 'rgb(49, 49, 49)'
	},
	rare: {
		label: 'Rare',
		bgColor: 'rgb(207, 207, 207)',
		textColor: 'black'
	},
	epic: {
		label: 'Epic',
		bgColor: 'rgb(216, 42, 115)',
		textColor: 'white'
	},
	legend: {
		label: 'Legendary',
		bgColor: 'rgb(30, 134, 190)',
		textColor: 'white'
	},
	exotic: {
		label: 'Exotic',
		bgColor: 'rgb(83, 180, 61)',
		textColor: 'white'
	},
	unique: {
		label: 'Unique',
		bgColor: 'rgb(15, 194, 253)',
		textColor: 'black'
	},
	inmortal: {
		label: 'Inmortal',
		bgColor: 'rgb(255, 191, 0)',
		textColor: 'black'
	}
};

let permissionsList;

async function buildPermissionsList() {
	permissionsList = `
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.TOTALACCESS}</div>
			<div class="permiso-description">${translate.TOTALACCESSDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo boss" permiso="boss">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.WAREHOUSE}</div>
			<div class="permiso-description">${translate.WAREHOUSEDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo inventory" permiso="inventory">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.MEMBERSANDRANKS}</div>
			<div class="permiso-description">${translate.MEMBERSANDRANKSDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo members" permiso="members">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.ORGANIZATIONPOINTS}</div>
			<div class="permiso-description">${translate.ORGANIZATIONPOINTSDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo build" permiso="build">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.ORGANIZATIONMENU}</div>
			<div class="permiso-description">${translate.ORGANIZATIONMENUDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo menu" permiso="menu">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.NPCCONTROL}</div>
			<div class="permiso-description">${translate.NPCCONTROLDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo npcs" permiso="npcs">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.ACCESSTHERADIO}</div>
			<div class="permiso-description">${translate.ACCESSTHERADIODESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo radio" permiso="radio">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.GARAGEACCESS}</div>
			<div class="permiso-description">${translate.GARAGEACCESSDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo garaje" permiso="garaje">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	<div class="permiso">
		<div class="permiso-info">
			<div class="permiso-title">${translate.ACCESSSAFE}</div>
			<div class="permiso-description">${translate.ACCESSSAFEDESC}</div>
		</div>
		<div class="check">
			<label class="switch">
				<input type="checkbox" class="check-dispo garaje" permiso="safebox">
				<span class="slider-check round"></span>
			</label>
		</div>
	</div>
	</div>
	`;
	
}


$(document).on('click', ".app-button[app='gangs']", function () {
	$('.app-container').hide();
	setTimeout(() => {
		gangFunctions.checkFirstTime();
	}, 600);
});

$(document).on('click', '.gangs .back-section', function () {
	gangFunctions.navigate('gang-home');
});
$(document).on('click', '.gangs .navigate', function () {
	gangFunctions.navigate($(this).attr('app'));
});

$(document).on('click', '.gangs .btn-gang-cars', function () {
	$(this).parent().toggleClass('show');
});

$(document).on('click', '.gangs .radio-category .toggle-category', function () {
	$(this).parent().toggleClass('toggle');
});

$(document).on('click', '.gangs .gang-creator .continuar', function () {
	let rangos = {};
	let hayJefe = false;

	$('.gangs .rangos-creados .rango').each(function (i, n) {
		const divRangos = $(this);
		const divPermisos = $(
			".gangs .zona-permisos .permisos-tab[rango='" + divRangos.attr('rango') + "']"
		);

		rangos[i.toString()] = {
			label: divRangos.find('.rango-name').text().trim()
		};

		divPermisos.find('.check input').each(function () {
			if ($(this).is(':checked')) {
				rangos[i.toString()][$(this).attr('permiso')] = true;
				if ($(this).attr('permiso') == 'boss') {
					hayJefe = true;
				}
			}
		});
	});
	const gang = {
		label: $('.gangs .gang-creator .input-gang-title').val(),
		color: $('.gangs .gang-creator .gang-color').val(),
		grades: rangos
	};

	if (gang.label.length > 20) {
		sendNotification('error', `${translate.NOMORECHARACTERGANGNAME}`);
		return;
	}
	if (hayJefe) {
		gang.randomNumber = Math.floor(Math.random() * 1000000);
		TriggerCallback('origen_ilegal:server:CreateGang', gang).done((cb) => {
			if (cb) {
				gangFunctions.siguientePaso($(this).attr('paso'));
			} else {
				sendNotification(
					'error',
					`${translate.ERRORGANGCREATE}`,
					`${translate.ERRORGANGCREATEHELP}`
				);
			}
		});
	} else {
		sendNotification('error', `${translate.NEEDONERANKALLACCES}`);
	}
});

$(document).on('click', '.gangs .gang-creator .poner-npc', function () {
	// gangFunctions.siguientePaso($(this).attr("paso"));
	$('.gangs .gang-creator .pasos.dos').fadeOut(300, function () {
		closeMenu();
	});
});

$(document).on('click', '.gangs .gang-creator .ir-finalizar', function () {
	// gangFunctions.siguientePaso($(this).attr("paso"));
	const focus = $('.mercado-item.selected').attr('lab');

	TriggerCallback('origen_ilegal:server:ChangeFocus', {
		focus
	}).done((cb) => {
		gangFunctions.siguientePaso('fin');
	});
});

$(document).on('click', '.gangs .gang-creator .finalizar-gang', function () {
	closeMenu();
	setTimeout(() => {
		gangFunctions.loadGang().then(() => {
			gangFunctions.navigate('gang-home');
		});
	}, 1000);
});

$(document).on('click', '.gangs .gang-settings .tab-navigate', function () {
	if ($(this).attr('tab') == 'rangos' && !canAccessGang('miembros')) {
		return;
	}
	if (!$(this).hasClass('active')) {
		$('.gangs .gang-settings .tab-navigate').removeClass('active');
		$(this).addClass('active');
		let that = $(this);

		if ($(this).attr('tab') == 'rangos') {
			gangFunctions.updateGrades();
		} else {
			gangFunctions.updateTerritories();
		}
		$('.gangs .gang-settings .setting-tabs .tab.active')
			.removeClass('active')
			.removeClass('scale-in')
			.addClass('scale-out')
			.fadeOut(300, function () {
				const tab = that.attr('tab');
				$('.gangs .gang-settings .setting-tabs .tab.' + tab)
					.removeClass('scale-out')
					.addClass('scale-in')
					.addClass('active')
					.fadeIn(300);
			});
	}
});

$(document).on('change', '.gangs .gang-settings .permiso .check-dispo', function () {
	// $(".btn-Save-rangos").fadeIn(300);
	const grade = $(this).parent().parent().parent().parent().attr('rango');
	const attr = $(this).attr('permiso');
	const value = $(this).is(':checked');

	TriggerCallback('origen_ilegal:server:UpdateGrade', { grade, attr, value }).done(
		(cb) => {
			if (cb) {
				sendNotification('success', `${translate.PERMISIONUPDATESUCCES}`);
			} else {
				sendNotification(
					'error',
					`${translate.PERMISIONUPDATERROR}`
				);
			}
		}
	);
});

$(document).on('click', '.gangs .btn-settings', function () {
	gangFunctions.updateTerritories();
});

$(document).on('click', '.gangs .gang-reports .evidence img', function () {
	const img = $(this).attr('src');

	$('.gangs .informe-view img').attr('src', img);
	$('.gangs .informe-view').fadeIn(300);
});

$(document).on('click', '.gangs .informe-view', function () {
	$(this).fadeOut(300);
});

$(document).on('click', '.gangs #documentos', function () {
	TriggerCallback('origen_ilegal:server:GetGangDocuments', {}).done((cb) => {
		if (cb) {
			if (cb.length > 0) {
				$('.gang-reports .report-list').html('');
				cb?.map((doc) => {
					let date = timeStampToDate(doc.date);

					$('.gang-reports .report-list').append(`
                        <div class="white-block report scale-in" id="report-${
							doc.id
						}"  onclick="gangFunctions.loadInforme(${doc.id})">
                            <i class="fas fa-sticky-note" aria-hidden="true"></i>
                        <div class="report-name">
                            ${doc.title}
                        </div>
                        <div class="d-flex w-100">
                                <div class="w-50">
                                    <div class="report-owner">
                                        <i class="fas fa-user" aria-hidden="true"></i>
                                        <span>${doc.author}</span>
                                    </div>
                                </div>
                                <div class="w-50">
                                    <div class="report-date">
                                        <i class="fas fa-calendar-alt" aria-hidden="true"></i>
                                        <span>${date.date + ' - ' + date.time}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    `);
				});
			}
		} else {
			sendNotification('error', `${translate.ERROROBTDOCS}`);
		}
	});
});

$(document).on('click', '.gangs .gang-reports .pin-button', function () {
	const noteId = $(this).parent().attr('note-id');
	const note = $(this).parent();
	let value = 1;
	if (note.hasClass('pinned')) {
		value = 0;
	}
	TriggerCallback('origen_ilegal:server:UpdateGangNote', {
		noteid: noteId,
		key: 'fixed',
		value
	}).done((cb) => {
		if (cb) {
			if (value) {
				note.addClass('scale-out').fadeOut(300, function () {
					let nota = $(this);
					$(this).remove();
					nota.removeClass('scale-out')
						.addClass('scale-in')
						.addClass('pinned')
						.show();
					$('.gangs .gang-reports .notes-list-pinned').prepend(nota);
				});
			} else {
				note.addClass('scale-out').fadeOut(300, function () {
					let nota = $(this);
					$(this).remove();
					nota.removeClass('scale-out')
						.removeClass('pinned')
						.addClass('scale-in')
						.show();
					$('.gangs .gang-reports .notes-list').prepend(nota);
				});
			}
		}
	});
});

$(document).on('click', '.gangs .gang-reports .ficha ul .delete-button', function () {
	const noteId = $(this).parent().attr('note-id');
	const note = $(this).parent();

	TriggerCallback('origen_ilegal:server:DeleteGangNote', {
		id: noteId
	}).done((cb) => {
		if (cb) {
			note.addClass('scale-out').fadeOut(300, function () {
				$(this).remove();
			});
		}
	});
});

$(document).on('focusout', '.gangs .gang-reports .report-title', function () {
	const documentid = parseInt($('.ficha').attr('reportid'));
	const title = $(this).val();

	if (title.length > 3) {
		TriggerCallback('origen_ilegal:server:UpdateGangDocument', {
			documentid,
			key: 'title',
			value: title
		}).done((cb) => {
			if (cb) {
				sendNotification('success', `${translate.TITTLEUPDATESUCCES}`);
				$('.gangs .gang-reports #report-' + documentid + ' .report-name').text(
					title
				);
			} else {
				sendNotification('error', `${translate.TITTLEUPDATERROR}`);
			}
		});
	} else {
		sendNotification('error', `${translate.TITTLECHARERROR}`);
	}
});

$(document).on('click', '.c-modal .photo-box', function () {
	const slot = $(this).data('slot');
	const item_name = $(this).data('name');
	const img = $(this).data('img');
	TriggerCallback('origen_ilegal:server:RemoveItem', {
		slot,
		item_name,
		amount: 1
	}).done((cb) => {
		if (cb) {
			$('.gangs .gang-reports .evidences').append(`
                <div class="col-4 pt-2 scale-in">
                    <div class="evidence">
                        <img src="${img}">
                        <button class="btn text-white p-0 mt-2 delete-photo"><i class="lni lni-trash-can"></i></button>
                    </div>
                </div>
            `);
			CloseModal();
			gangDocuments.updatePhotos();
		} else {
			CloseModal();

			sendNotification('error', `${translate.PHOTHOADDERROR}`);
		}
	});
});

$(document).on('click', '.gangs .gang-reports .evidence .delete-evidence', function () {
	actualEvidenceGang = $(this).parent().parent();
	OpenModalMenu(
		`${translate.ATENTION}`,
		`<div class="row">
        <div class="col-2">
            <img src="./img/webp/trash.webp" class="img-fluid">
        </div>
        <div class="col-10 d-flex align-items-center">
            <div>
            <h5 class="text-danger fw-bold mb-3">${translate.PHOTODELHELP}</h5>
            <h4>¿Deseas continuar?</h4>
            </div>
        </div>

    </div>`,
		`<button class="btn-modal" onclick="gangDocuments.deleteEvidence()">${translate.CONFIRM}</button>`,
		`${translate.CANCEL}`,
		50
	);
});

let gangFunctions = {
	navigate: function (app) {
		if (canAccessGang(app)) {
			if ($('.app-container.activa').length > 0) {
				$('.app-container.activa').fadeOut(150, function () {
					$(this).removeClass('activa');
					$('.app-container.' + app)
						.fadeIn(300)
						.addClass('activa');
				});
			} else {
				$('.app-container.' + app)
					.fadeIn(300)
					.addClass('activa');
			}

			if (app != 'gang-home') {
				$('.gangs .back-section')
					.removeClass('animate__fadeOutUp')
					.addClass('animate__fadeInDown')
					.fadeIn(300);
			} else {
				$('.gangs .back-section')
					.fadeOut(300)
					.removeClass('animate__fadeInDown')
					.addClass('animate__fadeOutUp');
				// $(".app-container.activa").hide();
				// $(".app-container.gang-home").fadeIn(300).addClass("activa");
			}

			if (app == 'gang-map') {
				cargarMapaTerritorios();
				setTimeout(() => {
					gangFunctions.updateTerritories(1);
				}, 350);
			}

			if (app == 'gang-cameras') {
				loadCameras();
			}
		}
	},

	checkFirstTime: () => {
		if ($(".app-button[app='gangs']").attr('access') == 'create') {
			gangFunctions.resetCreator();
		} else if ($(".app-button[app='gangs']").attr('access') == 'mygang') {
			$('.gangs .gang-creator').hide(300);
			gangFunctions.loadGang().then(() => {
				gangFunctions.navigate('gang-home');
			});
		}
	},

	modalAddRango: (type) => {
		OpenModalMenu(
			`${translate.NEWRANK}`,
			`
            <label>${translate.RANK}</label>
            <input maxlength="25" type="text" class="form-control input-rango-name" placeholder="${translate.RANKNAME}">
            <div class="error d-none text-uppercase text-danger mt-2">${translate.RANKNAMEHELP}</div>
        `,
			`<button class='btn-modal' onclick="gangFunctions.crearRango(${type})">${translate.CREATE}</button>`,
			`${translate.CANCEL}`,
			35
		);
	},

	crearRango: (type) => {
		let nombre = $('.input-rango-name').val();
		$('.error').addClass('d-none');

		let rangoCreado = false;
		const appClass = type ? '.gang-creator' : '.gang-settings';
		$('.gangs ' + appClass + ' .rangos-creados .rango .rango-name').each(function () {
			if (nameToId($(this).text().trim()) == nameToId(nombre)) {
				rangoCreado = true;
			}
		});
		if (nombre.length >= 3 && !rangoCreado) {
			//COMPRUEBA SI EL RANGO NO HA SIDO YA CREADO COMPARANDO SU POSIBLE ID CON LOS YA CREADOS
			$('.gangs .rangos-creados .rango.active').removeClass('active');
			if (type) {
				$('.gangs .gang-creator .rangos-creados').append(`
                <div class="rango active scale-in" rango="${nameToId(nombre)}" >
                    <div class="icon">
                        <i class="lni lni-tag"></i>
                    </div>
                    <div class="rango-name" onclick="gangFunctions.verPermisosRango('${nameToId(
						nombre
					)}')">
                        ${nombre}
                    </div>
                    <i class="lni lni-trash-can delete-rango" onclick="gangFunctions.deleteRango('${nameToId(
						nombre
					)}')"></i>
                </div>
                `);
				$('.gangs .gang-creator .zona-permisos .permisos-tab.activa').removeClass(
					'activa'
				);
				setTimeout(() => {
					$('.gangs .gang-creator .zona-permisos').append(`
                    <div class="permisos-tab activa" rango="${nameToId(nombre)}">
                        ${permissionsList}
                    `);
				}, 300);
				$('.gangs .gang-creator .rangos-dispo').text(`
                    (${10 - $('.gangs .rangos-creados .rango').length} ${translate.AVAILABELRANKS})
                `);
				if (10 - $('.gangs .gang-creator .rangos-creados .rango').length < 10) {
					$('.gangs .gang-creator .button-continuar.first').fadeIn(300);
				} else {
					$('.gangs .gang-creator .button-continuar.first').fadeOut(300);
				}
				sendNotification('success', `${translate.SUCCESSCREATERANK}`);

				CloseModal();
			} else {
				TriggerCallback('origen_ilegal:server:AddGrade', {
					data: { label: nombre }
				}).done((cb) => {
					if (cb) {
						$('.gangs .gang-settings .rangos-creados').append(`
                            <div class="rango active scale-in" rango="${cb}" >
                                <div class="icon">
                                    <i class="lni lni-tag"></i>
                                </div>
                                <div class="rango-name" onclick="gangFunctions.verPermisosRangoSettings('${cb}')">
                                    ${nombre}
                                </div>
                                <i class="lni lni-trash-can delete-rango" onclick="gangFunctions.deleteRangoSettings('${cb}')"></i>
                            </div>
                            `);
						$(
							'.gangs .gang-settings .zona-permisos .permisos-tab.activa'
						).removeClass('activa');
						setTimeout(() => {
							$('.gangs .gang-settings .zona-permisos').append(`
                                <div class="permisos-tab activa" rango="${cb}">
                                    ${permissionsList}
                                `);
						}, 300);
						$('.gangs .gang-settings .rangos-dispo').text(`
                                (${
									10 -
									$('.gangs .gang-settings .rangos-creados .rango')
										.length
								} ${translate.AVAILABELRANKS})
                            `);

						sendNotification('success', `${translate.SUCCESSCREATERANK}}`);
					} else {
						sendNotification(
							'error',
							`${translate.FAILEDCREATERANK}`,
							`${translate.CONTACTADMIN}`
						);
					}
				});
				CloseModal();
			}
		} else if (rangoCreado) {
			//CAMBIA EL MENSAJE DE ERROR POR "EL RANGO YA EXISTE"

			$('.error').html(`${translate.RANKEXIST}`).removeClass('d-none');
		} else {
			$('.error').removeClass('d-none');
		}
	},

	verPermisosRango: function (id) {
		$('.gangs .gang-creator .rangos-creados .rango.active').removeClass('active');
		$('.gangs .gang-creator .rangos-creados .rango[rango=' + id + ']').addClass(
			'active'
		);
		$('.gangs .gang-creator .zona-permisos .permisos-tab.activa').removeClass(
			'activa'
		);
		setTimeout(() => {
			$(
				'.gangs .gang-creator .zona-permisos .permisos-tab[rango=' + id + ']'
			).addClass('activa');
		}, 150);
	},

	deleteRango: (id) => {
		$('.gangs .gang-creator .rangos-creados .rango[rango=' + id + ']').remove();
		$('.gangs .gang-creator .zona-permisos .permisos-tab[rango=' + id + ']').remove();
		$('.gangs .gang-creator .rangos-dispo').text(`
            (${
				10 - $('.gangs .gang-creator .rangos-creados .rango').length
			} ${translate.AVAILABELRANKS})
        `);
		if (10 - $('.gangs .gang-creator .rangos-creados .rango').length < 10) {
			$('.gangs .gang-creator .button-continuar.first').fadeIn(300);
		} else {
			$('.gangs .gang-creator .button-continuar.first').fadeOut(300);
		}
	},

	siguientePaso: (paso) => {
		$('.gangs .gang-creator .pasos.activa').fadeOut(300, function () {
			$(this).removeClass('activa');
			$('.gangs .gang-creator .pasos.' + paso).fadeIn(300, function () {
				$(this).addClass('activa');
			});
		});
	},

	loadGang: () => {
		return new Promise(function (resolve, reject) {
			TriggerCallback('origen_ilegal:server:GetGang', {}).done((cb) => {
				exportEvent('origen_ilegal', 'Get_Config.Gangs', {}).done((cb2) => {
					config = JSON.parse(cb2);

					gangActivity = config.Activity;

					//Ocultamos todas las apps y cargamos el home

					if (cb.gang) {
						gangData = cb;

						gangFunctions.updateGang(cb.gang);
					}
					if (cb.grade) {
						myGangGrade = cb.grade;
						$('.gangs .data.capital').text(
							gangData.grades[myGangGrade].label
						);
					}
					resolve();
				});
			});
		});
	},

	updateGang: (cb) => {
		if (!config) return;

		gangData = cb;
		loadActivity();
		if (gangData.logo) {
			$('.gangs .gang-home .gang-logo').attr('src', gangData.logo);
			$('.gangs .gang-home .gang-logo').show();
		} else {
			$('.gangs .gang-home .gang-logo').hide();
		}

		const ctx = document.getElementById('grafica-gang');

		if (!gangStats || gangStats.length != gangData.stats.territorycount.length) {
			if (graficaGang) {
				graficaGang.destroy();
			}

			const dates = gangData.stats.territorycount
				? gangData.stats.territorycount.map((data) => data.date)
				: [];
			const territories = gangData.stats.territorycount
				? gangData.stats.territorycount.map((data) => data.terr)
				: [];

			graficaGang = new Chart(ctx, {
				type: 'line',
				data: {
					labels: dates,
					datasets: [
						{
							label: translate.CAPTUREDTERRY + ' (14 ' + translate.DAYS + ')',
							data: territories,
							borderWidth: 2,
							backgroundColor: 'white',
							borderColor: 'white'
						}
					]
				},
				options: {
					scales: {
						y: {
							beginAtZero: true,
							grid: {
								color: '#ce1d754a'
							}
						},
						x: {
							grid: {
								color: '#ce1d754a'
							}
						}
					},
					plugins: {
						legend: {
							labels: {
								color: 'white',
								font: {
									size: 18,
									family: 'Bebas Neue'
								}
							}
						}
					}
				}
			});
		}

		$('.gangs .gang-home .gang-title, .gangs .gang-settings .gang-title').text(
			cb.label
		);
		$('.gangs .gang-home .gang-level').text(cb.level);
		$('.gangs .gang-home .next-level').text(`${translate.LEVEL} ` + (cb.level + 1));
		$('.gangs .gang-home .progress-bar-fill').animate(
			{
				width: (cb.experience * 100) / ((cb.level + 1) * config.LevelFactor) + '%'
			},
			1000
		);

		$('.gangs .gang-home .data.miembros').text(cb.players.length);
		$('.gangs .gang-stat .data.territorios').text(cb.territories.length);

		gangFunctions.updateMembers(cb.players, cb.grades);
		$('.gangs .gang-settings .gang-color').css('background-color', cb.color);
		cb.metadata.LabelChanged ? $('#changeGangLabel').remove() : null;
		cb.metadata.ColorChanged ? $('#changeGangColor').remove() : null;
		gangFunctions.updateTerritories();
	},

	resetCreator: () => {
		$('.gangs .gang-creator .rangos-creados').html('');
		$('.gangs .gang-creator .zona-permisos').html('');
		$('.gangs .gang-creator .rangos-dispo').text(`
            (10 AVAILABEL RANKS)
        `);
		$('.gangs .gang-creator .button-continuar').hide();
		$('.gangs .gang-creator .input-gang-title').val('');

		$('.gangs .gang-creator .pasos.activa').removeClass('activa');
		$('.gangs .gang-creator .pasos.uno').addClass('activa').show();

		$('.app-container').hide().removeClass('activa');
		$('.app-container.gang-creator').show().addClass('activa');
	},

	updateMembers: (members, grades) => {
		//todo aca cambiar lo del phone
		$('.gangs .gang-home .members-list').html('');
		$('.gangs .gang-settings .members-list').html('');

		members.map((member) => {
			$('.gangs .gang-home .members-list').append(`
                <div class="item-flex-box justify-content-between">
                    <img src="./assets/imgLocales/3NvxEqR.png" class="car-icon">
                    <div class="item-flex-box-data w-100">
                        <div class="title">
                            ${member.name}
                        </div>
                        <!-- <button class="btn-action btn-sm">Solicitar a grua</button> -->
                        <div class="d-flex flex-wrap">
                            <div class="description badge-acent me-1 mb-1">
                                ${grades[member.grade] && grades[member.grade].label || 'Desconocido'}
                            </div>
                            <div class="description badge-acent bg-dark me-1 mb-1">
                                <i class="fas fa-phone-alt"></i>
                                ${member.phone || 'Desconocido'}

                            </div>
                        </div>
                    </div>
                    <!--<button class="btn-action">
                        <i class="fas fa-user-cog" aria-hidden="true"></i>
                    </button>-->
                </div>
            `);
			$('.gangs .gang-settings .members-list').append(`
                <div class="item-flex-box justify-content-between" onclick="gangFunctions.modalSettingMember('${
					member.citizenid
				}', '${member.name}', ${member.grade})">
                    <img src="./assets/imgLocales/3NvxEqR.png" class="car-icon">
                    <div class="item-flex-box-data w-100">
                        <div class="title">
                            ${member.name}
                        </div>
                        <!-- <button class="btn-action btn-sm">Solicitar a grua</button> -->
                        <div class="description badge-acent">
                            ${grades[member.grade].label}
                        </div>
                    </div>
                    <i class="fas fa-cog"></i>

                </div>
            `);
		});

		$('.gangs .gang-settings .total-members').text(
			translate.TOTALMEMBERS + `: ${members.length}`
		);
	},

	modalSettingMember: (citizenid, name, memberGrade) => {
		if (canAccessGang('miembros')) {
			let options = '';
			Object.entries(gangData.grades).map((grade) => {
				let acceso = '';

				//CREO UNA VARIABLE AUXILIAR PARA Save EL PARÁMETRO QUE LE INDICA AL SELECT CUAL DEBE MOSTRARSE ACTIVO. SE MOSTRARÁ EL GRADO CUYO ID RECOGIDO EN memberGrade coincida con el valor de la posición 0 de grade
				let selected = grade[0] == memberGrade ? 'selected' : '';

				grade[1].boss ? (acceso = `(${translate.TOTALACCESS})`) : (acceso = '');
				options += `<option ${selected} value="${grade[0]}">${grade[1].label} ${acceso}</option>`;
			});

			OpenModalMenu(
				`${translate.MEMBERMANAGEMENT}`,
				`
           <div class="text-center">
            <h1>${name}</h1>
            <label class="mt-3">${translate.MEMBERRANK}</label>
            <select onchange="gangFunctions.changeMemberRange('${citizenid}')" class="form-control form-rango-gang mt-2">
                ${options}

            </select>
            <label class="mt-3 w-100">${translate.ACTIONS}</label>
            <button class="btn btn-danger fw-bold w-100 mt-1" onclick="gangFunctions.removeGang('${citizenid}')">${translate.KICK}</button>
           </div>
        `,
				`<div></div>`,
				`${translate.CLOSE}`,
				35
			);
		}
	},

	modalNewMember: () => {
		if (canAccessGang('miembros')) {
			fetch('GetClosestPlayers', { gang: gangData.id }).done((cb) => {
				let html =
					"<small class='text-center text-uppercase text-muted d-block'>" + translate.NOPEOPLENEAR + "</small>";

				if (cb.length != 0) {
					html = '';
					cb.map((player) => {
						html += `
                            <div class="member" onclick="gangFunctions.addMember('${player.citizenid}', '${player.firstname} ${player.lastname}')">
                                <i class="fas fa-user"></i> ${player.firstname} ${player.lastname}
                            </div>
                        `;
					});
				}

				OpenModalMenu(
					`${translate.ADDMEMBER}`,
					`
                    <h4 class="w-100 text-center">` + translate.PEOPLENEAR + `</h4>
                   <div class="add-member-list">
                        ${html}
                   </div>
                `,
					`<button class="btn btn-modal">` + translate.UPDATEPEOPLE + `</button>`,
					`${translate.CLOSE}`,
					35
				);
			});
		}
	},

	addMember: (citizenid, name) => {
		if (canAccessGang('miembros')) {
			CloseModal();
			let html = '';

			Object.entries(gangData.grades).map(([i, grade]) => {
				html += `
                <div class="member d-flex justify-content-between align-items-center" onclick="gangFunctions.addMemberGrade('${citizenid}', '${i}')">
                    <div><i class="fas fa-fan me-2"></i> ${grade.label}</div> ${
					grade.boss
						? "<span class='badge badge-acent'>" + translate.TOTALACCESS + "</span>"
						: ''
				}
                </div>
            `;
			});
			OpenModalMenu(
				`${translate.RANKSELECTION}`,
				`
            <small class="w-100 text-center d-block text-uppercase w-100">${translate.CHOSERANKTOMEMBER} ${name}</small>
           <div class="add-member-list">
                ${html}
           </div>
        `,
				`<div></div>`,
				`${translate.CLOSE}`,
				45
			);
		}
	},

	addMemberGrade: (citizenid, grade) => {
		TriggerCallback('origen_ilegal:server:SendInvite', { citizenid, grade }).done(
			(cb) => {
				if (cb.success) {
					sendNotification(
						'success',
						`${translate.INVSEND}`,
						`${translate.INVSENDDESC}`
					);
					CloseModal();
				} else {
					sendNotification('error', cb.message);
				}
			}
		);
	},

	sendGangInvitation: (id, label, grade, gradelabel) => {
		// CloseModal();
		$.post('https://origen_ilegal/focuson', JSON.stringify({}));
		OpenModalInvi(
			`${translate.INVREC}`,
			`   <div class="text-center">
                    <h3>${translate.INVRECDESC}</br>${label}</h3>
                    <h4 class="mt-3">${translate.INVRANK} <b>${gradelabel}</b></h4>
                    <div class="text-uppercase">${translate.INVACCEPTRES}</div>
                </div>
            `,
			`<button class="btn btn-modal" onclick="gangFunctions.acceptInvitation('${id}', ${grade})">${translate.ACCEPT}</button>`,
			`${translate.CANCEL}`,
			80
		);
	},

	acceptInvitation: (id, grade) => {
		TriggerCallback('origen_ilegal:server:AcceptInvite', { id, grade }).done((cb) => {
			if (cb) {
				CloseModal();
				$.post('https://origen_ilegal/focusoff', JSON.stringify({}));
				sendNotification(
					'success',
					`${translate.INVACCEPNOTY}`,
					`${translate.INVACCEPNOTYSUCC}`
				);
				$(".app-button[app='gangs']")
					.attr('access', 'mygang')
					.addClass('accesible');
			}
		});
	},

	removeGang: (citizenid) => {
		CloseModal();
		OpenModalMenu(
			'Expulsar miembro',
			`   <div class="text-center">
                    <h3 class="text-danger">Are you sure you want to ban this member?</h3>
                </div>
            `,
			`<button class="btn btn-modal" onclick="gangFunctions.removeGangConfirm('${citizenid}')">Kick</button>`,
			'Cancel',
			80
		);
	},

	removeGangConfirm: (citizenid) => {
		TriggerCallback('origen_ilegal:server:KickPlayer', { citizenid }).done((cb) => {
			if (cb == true) {
				sendNotification(
					'success',
					'Member Kicked',
					'You have successfully kicked the member.'
				);
				CloseModal();
			} else {
				sendNotification('error', cb);
				CloseModal();
			}
		});
	},
	changeMemberRange: (citizenid) => {
		let grade = $('.form-rango-gang').val();
		CloseModal();

		TriggerCallback('origen_ilegal:server:ModifyPlayer', { citizenid, grade }).done(
			(cb) => {
				if (cb == true) {
					sendNotification(
						'success',
						'Rank changed',
						"You have changed the member's rank successfully."
					);
				} else {
					sendNotification('error', cb);
				}
			}
		);
	},

	modalGangLabel: () => {
		if (canAccessGang()) {
			OpenModalMenu(
				`${translate.CHANGEORGNAME}`,
				`
           <div class="text-center">
            <h1>${gangData.label}</h1>
            <label class="mt-3">${translate.NEWORGNAME}</label>
            <input type="text" class="form-control form-nombre-gang mt-2">
           </div>
        `,
				`<button class="btn btn-modal" onclick="gangFunctions.changeGangLabel()">${translate.CHANGE}</button>`,
				`${translate.CLOSE}`,
				55
			);
		}
	},

	changeGangLabel: () => {
		let label = $('.form-nombre-gang').val();

		label = label.replace(/(<([^>]+)>)/gi, '');

		//Comprueba que label no está vacío y que mínimo tiene 3 caracteres
		if (label.length < 3) {
			sendNotification(
				'error',
				`${translate.ERRORNAMESHORTNOTY}`,
				`${translate.ERRORNAMESHORTNOTYDES}`
			);
			return;
		} else {
			CloseModal();

			TriggerCallback('origen_ilegal:server:ChangeLabel', { label }).done((cb) => {
				if (cb) {
					sendNotification(
						'success',
						`${translate.SUCCESSNAMESHORTNOTY}`,
						`${translate.SUCCESSNAMESHORTNOTYDES}`
					);
					gangData.label = label;
					// $(".app-button[app='gangs']").attr("label", label);
					$('.gang-name').text(label);
				} else {
					sendNotification(
						'error',
						`${translate.ERRORNAMESHORTNOTY}`,
						`${translate.ERRORNAMESHORTNOTYDES}`
					);
				}
			});
		}
	},

	modalGangColor: () => {
		if (canAccessGang()) {
			OpenModalMenu(
				'Change organization color',
				`
           <div class="text-center">
            <h1>${gangData.label}</h1>
            <label class="mt-3">New organization color</label>
            <input type="color" value="${gangData.color}" class="form-control form-color-gang mt-2">
           </div>
        `,
				`<button class="btn btn-modal" onclick="gangFunctions.changeGangColor()">Change Color</button>`,
				'Close',
				55
			);
		}
	},

	changeGangColor: () => {
		let color = $('.form-color-gang').val();

		CloseModal();

		TriggerCallback('origen_ilegal:server:ChangeColor', { color }).done((cb) => {
			if (cb) {
				sendNotification(
					'success',
					'Color changed',
					'You have successfully changed the organization color.'
				);
				gangData.color = color;
				$('.gang-name').css('color', color);
			} else {
				sendNotification(
					'error',
					'An error occurred while changing the color',
					'Consult with the administration.'
				);
			}
		});
	},

	modalGangLogo: () => {
		if (canAccessGang()) {
			OpenModalMenu(
				'Change organization logo',
				`
           <div class="text-center">

            <label class="mt-3">Stablish the logo associated with your organization</label>
            <input type="text" placeholder="Enter the URL of the logo (PNG only)" class="form-control form-logo-gang w-100 mt-2">
           </div>
        `,
				`<button class="btn btn-modal" onclick="gangFunctions.changeGangLogo()">Change Logo</button>`,
				'Close',
				55
			);
		}
	},

	changeGangLogo: () => {
		const logo = $('.c-modal .form-logo-gang').val();

		const isValidUrl = /^https?:\/\/[\w\-]+(\.[\w\-]+)+[/#?]?.*\.png$/.test(logo);
		if (isValidUrl) {
			TriggerCallback('origen_ilegal:server:ChangeLogo', {
				logo
			}).done((cb) => {
				if (cb === true) {
					CloseModal();
					sendNotification(
						'success',
						'Logo changed',
						"You have changed the organization's logo successfully."
					);
					$('.gang-logo').attr('src', logo);
				} else {
					sendNotification(
						'error',
						'An error occurred while changing the logo',
						'Consult with the administration.'
					);
				}
			});
		} else {
			sendNotification(
				'error',
				'The image is invalid',
				'The image must be a PNG file and must be hosted on an external server (imgur, etc...)'
			);
		}
	},

	updateGrades: () => {
		const grades = gangData.grades;
		$('.gangs .gang-settings .rangos-list .rangos-creados').html('');
		$('.gangs .gang-settings .zona-permisos').html('');
		let first = true;
		$('.gangs .gang-settings .rangos-dispo').text(
			'(' + (10 - Object.entries(grades).length) + ` ${translate.AVAILABELRANKS})`
		);

		Object.entries(grades).map(([index, grade]) => {
			$('.gangs .gang-settings .rangos-list .rangos-creados').append(`
            <div class="rango ${first ? 'active' : ''}" rango="${index}" >
                <div class="icon">
                    <i class="lni lni-tag"></i>
                </div>
                <div class="rango-name" onclick="gangFunctions.verPermisosRangoSettings('${index}')">
                    ${grade.label}
                </div>
                <i class="lni lni-trash-can delete-rango" onclick="gangFunctions.deleteRangoSettings('${index}')"></i>
            </div>
            `);

			$('.gangs .gang-settings .zona-permisos').append(`
            <div class="permisos-tab ${first ? 'activa' : ''}" rango="${index}">
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.TOTALACCESS}</div>
                        <div class="permiso-description">${translate.TOTALACCESSDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo boss" permiso="boss" ${
								grade.boss ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.WAREHOUSE}</div>
                        <div class="permiso-description">${translate.WAREHOUSEDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo inventory" permiso="inventory" ${
								grade.inventory ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.MEMBERSANDRANKS}</div>
                        <div class="permiso-description">${translate.MEMBERSANDRANKSDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo members" permiso="members" ${
								grade.members ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.ORGANIZATIONPOINTS}</div>
                        <div class="permiso-description">${translate.ORGANIZATIONPOINTSDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo build" permiso="build" ${
								grade.build ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.ORGANIZATIONMENU}</div>
                        <div class="permiso-description">${translate.ORGANIZATIONMENUDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo menu" permiso="menu" ${
								grade.menu ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>

                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.NPCCONTROL}</div>
                        <div class="permiso-description">${translate.NPCCONTROLDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo npcs" permiso="npcs" ${
								grade.npcs ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>

                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.ACCESSTHERADIO}</div>
                        <div class="permiso-description">${translate.ACCESSTHERADIODESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo radio" permiso="radio" ${
								grade.radio ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.GARAGEACCESS}</div>
                        <div class="permiso-description">${translate.GARAGEACCESSDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo garaje" permiso="garaje" ${
								grade.garaje ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
                <div class="permiso">
                    <div class="permiso-info">
                        <div class="permiso-title">${translate.ACCESSSAFE}</div>
                        <div class="permiso-description">${translate.ACCESSSAFEDESC}</div>
                    </div>
                    <div class="check">
                        <label class="switch">
                            <input type="checkbox" class="check-dispo garaje" permiso="safebox" ${
								grade.safebox ? 'checked' : ''
							}>
                            <span class="slider-check round"></span>
                        </label>
                    </div>
                </div>
            </div>

            `);

			first = false;
		});
	},

	verPermisosRangoSettings: function (id) {
		$('.gangs .gang-settings .rangos-creados .rango.active').removeClass('active');
		$('.gangs .gang-settings .rangos-creados .rango[rango=' + id + ']').addClass(
			'active'
		);
		$('.gangs .gang-settings .zona-permisos .permisos-tab.activa').removeClass(
			'activa'
		);
		setTimeout(() => {
			$(
				'.gangs .gang-settings .zona-permisos .permisos-tab[rango=' + id + ']'
			).addClass('activa');
		}, 150);
	},

	deleteRangoSettings: (id) => {
		OpenModalMenu(
			`${translate.DELETERANK}`,
			`<h3 class="text-warning text-center">${translate.DELETERANKHELP}</h3>
        <p class="text-center mt-4"><span class="text-uppercase">${translate.DELETERANKCONFIRM}</p>
        `,
			`<button class="btn btn-modal" onclick="gangFunctions.deleteRangoConfirm('${id}')">${translate.DELETE}</button>`,
			`${translate.CANCEL}`,
			80
		);
	},

	deleteRangoConfirm: (id) => {
		CloseModal();
		TriggerCallback('origen_ilegal:server:RemoveGrade', { grade: id }).done((cb) => {
			if (cb == true) {
				$(
					'.gangs .gang-settings .rangos-creados .rango[rango=' + id + ']'
				).remove();
				$(
					'.gangs .gang-settings .zona-permisos .permisos-tab[rango=' + id + ']'
				).remove();
				$('.gangs .gang-settings .rangos-dispo').text(`
                    (${
						10 - $('.gangs .gang-settings .rangos-creados .rango').length
					} ${translate.AVAILABELRANKS})
                `);
				sendNotification('success', 'Rango eliminado correctamente.');
			} else {
				sendNotification('error', cb);
			}
		});
	},

	updateTerritories: (type) => {
		$('.gangs .gang-settings .lista-puntos').html('');
		$('.gangs .gang-map .territorios-conquistados').html('');
		gangData.territories.map((territorie, index) => {
			if (type) {
				addTerritorio(
					parseFloat(territorie.coords.y.toFixed(2)),
					parseFloat(territorie.coords.x.toFixed(2)),
					config.TerritoryRadius,
					territorie.name,
					100,
					gangData.color
				);
			}
			gangFunctions
				.addPointsTerritory(
					territorie.markers,
					territorie.code,
					territorie.npcs,
					type
				)
				.then((html) => {
					$('.gangs .gang-settings .lista-puntos').append(`
                <div class="territorio">
                    <div class="title-territorio w-100">
                        ${territorie.name}
                    </div>
                    ${html}
                </div>
                `);

					$('.gangs .gang-map .territorios-conquistados').append(`
                <div class="item-flex-box justify-content-between pointer" onClick="mapFunctions.setTerritorioFocus(${index}, '${territorie.name}')" idterritorio="${index}">
                    <img src="./assets/imgLocales/u44f9Nk.png" class="car-icon">
                    <div class="item-flex-box-data w-100">
                        <div class="title">
                            ${territorie.name}
                        </div>

                    </div>

                </div>
                `);
				});
		});
		$('.gangs .gang-settings .total-territories').text(
			`${gangData.territories.length} ${
				gangData.territories.length == 1
					? translate.CONQUEREDTERRITORY
					: translate.CONQUEREDTERRITORYS
			}`
		);
		gangData.discovered.map((territorie) => {
			if (type) {
				addTerritorio(
					parseFloat(territorie.coords.y.toFixed(2)),
					parseFloat(territorie.coords.x.toFixed(2)),
					config.TerritoryRadius,
					"<small style='font-size:1.5vh;'>TERRITORIO AVISTADO</small><div>" +
						territorie.name +
						'</div>',
					100,
					territorie.color
				);
			}
		});
	},

	addPointsTerritory: (territories, code, npcs, type) => {
		return new Promise((resolve, reject) => {
			let html = '';
			npcs?.map((npc, i) => {
				html += `
				<div class="item-flex-box justify-content-between" style="width:98%" onclick="gangFunctions.markerModalSettingsNpc('${npc.name}', ${npc.code}, ${code})">
					<img src="./assets/imgLocales/CcQrXaU.png" class="car-icon">
					<div class="item-flex-box-data">
						<div class="title">
							${npc.name}
						</div>
					</div>
					<i class="fas fa-cog"></i>
				</div>`;

				if (type) {
					CreateBlip(
						mapTerritorios,
						i + 1,
						{
							x: parseFloat(npc.coords.x.toFixed(2)),
							y: parseFloat(npc.coords.y.toFixed(2))
						},
						MarkerBlips['npc'],
						`<div>${npc.name}</div>`
					);
				}
			});
			territories?.map((territorie) => {
				html += `
              <div class="item-flex-box justify-content-between" onclick="gangFunctions.markerModalSettings('${
					config.Markers[territorie.type].label
				}', ${territorie.code}, ${code}, '${territorie.type}')">
                <img src="./assets/imgLocales/xRpNJN1.png" class="car-icon">
                <div class="item-flex-box-data">
                  <div class="title">
                    ${config.Markers[territorie.type].label}
                  </div>
                </div>
                <i class="fas fa-cog"></i>
              </div>
            `;
			});

			resolve(html);
		});
	},

	modalAddPoints: () => {
		if (canAccessGang('build')) {
			let html = '';
			$('.c-modal .puntos-list').hide();
			$('.c-modal .territorios-list').show();
			gangData.territories?.map((territorie) => {
				html += `
            <div class="item-flex-box" onclick="gangFunctions.setTerritorioAddPoint('${territorie.code}')">
                <img src="./assets/imgLocales/6QDuPlf.png" class="icon">
                <div class="item-flex-box-data">
                    <div class="title-item">
                        ${territorie.name}
                    </div>
                </div>
            </div>
            `;
			});
			OpenModalMenu(
				`${translate.ADDPOINT}`,
				`<h3 class="text-center">${translate.SELECTTERRITORYPOINT}</h3>
            <div class="data-list-territorio">
                <div class="territorios-list">
                    ${html}
                </div>
                <div class="puntos-list">

                </div>
            </div>

            `,
				`<div></div>`,
				`${translate.CANCEL}`,
				50
			);
		}
	},

	setTerritorioAddPoint: (code) => {
		if (canAccessGang('build')) {
			let html = '';
			gangData.territories.map((territorie) => {
				if (territorie.code == code) {
					const auxArray = [];
					// Recorremos el primer objeto
					for (let key in config.Markers) {
						// Comprobamos si el marker no está en el segundo objeto
						if (
							!territorie.markers.some((marker) => marker.type === key) &&
							!config.Markers[key].private &&
							(!config.Markers[key].focus ||
								!gangData.focus ||
								key == gangData.focus)
						) {
							// Si no está, lo añadimos al array auxiliar
							auxArray.push({ key, label: config.Markers[key].label });
						}
					}

					if (territorie.npcs.length < 1) {
						auxArray.push({ key: 'npc', label: 'NPC' });
					}

					if (auxArray.length > 0) {
						$('.c-modal .territorios-list').fadeOut(300, function () {
							auxArray.map((marker) => {
								html += `
                            <div class="item-flex-box" onclick="gangFunctions.addPoint('${code}', '${marker.key}')">
                                <img src="./assets/imgLocales/xRpNJN1.png" class="icon">
                                <div class="item-flex-box-data">
                                    <div class="title-item">
                                        ${marker.label}
                                    </div>
                                </div>
                            </div>
                            `;
							});
							$('.c-modal .puntos-list').html(html).fadeIn(300);
						});
					} else {
						$('.c-modal .territorios-list').fadeOut(300, function () {
							html = `<div class="text-center">${translate.NOPOITNVALIDTERRYTORY}</div>`;
							$('.c-modal .puntos-list').html(html).fadeIn(300);
						});
					}
				}
			});
			$('.data-list-territorios .puntos-list').html(html);
		}
	},

	addPoint: (code, type, confirmed) => {
		if (canAccessGang('build')) {
			if (config.Markers[type] && config.Markers[type].pay && !confirmed) {
				OpenModalMenu(
					`${config.Markers[type].label}`,
					`<h3 class="text-center">`+translate.AREYOUSUREBUYPOINT+` ${config.Markers[type].label} for<span style="color: green;">$${config.Markers[type].pay}</span></h3>
					<div class="text-center w-100 mt-3 text-warning">${translate.AREYOUSUREBUYPOINTDESC}</div>
					`,
					`<button class="btn-modal" onclick="gangFunctions.addPoint('${code}', '${type}', true)">pAY $${config.Markers[type].pay}</button>`,
					`${translate.CANCEL}`,
					50
				);
			} else {
				closeMenu();
				setTimeout(() => {
					CloseModal();
				}, 1000);
				exportEvent('origen_ilegal', 'AddTerritoryMarker', {
					territorycode: code,
					type: type
				});
			}
		}
	},
	markerModalSettings: (name, code, tcode, type) => {
		if (canAccessGang('build')) {
			OpenModalMenu(
				`${translate.MODYFIPOINT}`,
				`<h3 class="text-center">${name}</h3>
             <button class="btn btn-modal w-100 mt-3" onclick="gangFunctions.moveMarker(${code}, ${tcode}, '${type}')">${translate.CHOOSENEWPOSITION}</button>

            `,
				`<div></div>`,
				`${translate.CANCEL}`,
				50
			);
		}
	},
	markerModalSettingsNpc: (name, code, tcode) => {
		if (canAccessGang('build')) {
			OpenModalMenu(
				`${translate.MODYFIPOINT}`,
				`<h3 class="text-center">${name}</h3>
                 <button class="btn btn-modal w-100 mt-3" onclick="gangFunctions.moveNPC(${code}, ${tcode})">${translate.CHOOSENEWPOSITION}</button>
				 <div class="mt-3 row">
				 	<div class="col-12">
						<label>${translate.ANIMATION}</label>
					</div>
					<div class="col-8">
						<input class="form-control w-100 input-anim h-100" placeholder="${translate.ANIMATIONHELP}">
					</div>
					<div class="col-4">
						<button class="btn btn-modal w-100" onclick="gangFunctions.changeAnimation(${code}, ${tcode})">
						${translate.SAVE}
						</button>
					</div>
					<!--<div class="col-12 mt-3">
						<label>Voice message</label>
					</div>
					<div class="col-8">
						<input class="form-control w-100 input-voz h-100" placeholder="Enter what the NPC will say">
					</div>
					<div class="col-4">
						<button class="btn btn-modal w-100" onclick="gangFunctions.saveVoice(${code}, ${tcode})">
						Save
						</button>
					</div>-->
				 </div>

                `,
				`<div></div>`,
				`${translate.CANCEL}`,
				50
			);
		}
	},
	changeAnimation: (code, tcode) => {
		const anim = $('.c-modal .input-anim').val().trim();
		if (anim.length < 1) {
			sendNotification('error', `${translate.ANIMATIONCANONTEMPTY}`);
		} else {
			TriggerCallback('origen_ilegal:server:UpdateNpcAnim', {
				territory: tcode + '',
				code: code + '',
				anim
			}).done((cb) => {
				if (cb === true) {
					sendNotification(
						'success',
						`${translate.ANIMATIONSUCCESS}`,
						`${translate.ANIMATIONSUCCESSDEC}`
					);
				} else {
					sendNotification('error', cb);
				}
			});
		}
	},

	moveMarker: (code, tcode, type) => {
		if (canAccessGang('build')) {
			closeMenu();
			setTimeout(() => {
				CloseModal();
			}, 1000);
			exportEvent('origen_ilegal', 'MoveTerritoryMarker', {
				territorycode: `${tcode}`,
				markercode: `${code}`,
				type
			});
		}
	},

	moveNPC: (code, tcode) => {
		closeMenu();
		if (canAccessGang('build')) {
			setTimeout(() => {
				CloseModal();
			}, 1000);
			exportEvent('origen_ilegal', 'MoveNPC', {
				territorycode: `${tcode}`,
				npccode: `${code}`
			});
		}
	},

	newReport: () => {
		$('.gang-reports .citizen-ficha').fadeOut(300, function () {
			TriggerCallback('origen_ilegal:server:CreateGangDocument', {}).done((cb) => {
				if (cb) {
					let date = timeStampToDate(cb.date);

					$('.gang-reports .citizen-ficha').html(`
                    <div class="row ficha" reportid="${cb.id}">
                        <div class="col-12 pe-3 ps-3">
                            <input class="report-title form-control w-100" value="${translate.NOTITTLEDOC} #${cb.id}" placeholder="${translate.DOCTNAME}">
                        </div>
                        <div class="col-6 pe-1">
                            <div class="info-box m-1 mt-2">
                                <div class="notes-title d-flex justify-content-between align-items-center">
                                    <h4><i class="fas fa-quote-right" aria-hidden="true"></i> ${translate.NOTES}</h4>
                                    <div class="new-button new-note" onclick="gangFunctions.newNote()"><i class="fas fa-plus" aria-hidden="true"></i> ${translate.NEWNOTE}</div>
                                </div>
                                <div class="citizen-info-container mt-2">
                                    <ul class="list-group notes-list-pinned">


                                    </ul>
                                    <ul class="list-group notes-list mt-2">

                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-6 ps-1">
                            <div class="info-box m-1 mt-2">
                                <div class="notes-title d-flex justify-content-between align-items-center">
                                    <h4><i class="fas fa-quote-right" aria-hidden="true"></i> ${translate.PHOTOGRAPHS}</h4>
                                    <div class="new-button add-prueba" onclick="gangDocuments.addPhotoModal(${cb.id})"><i class="fas fa-plus" aria-hidden="true"></i> ${translate.ADDPHOTO}</div>
                                </div>
                                <div class="citizen-info-container mt-2">
                                    <div class="row evidences w-100 m-0">

                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 text-center">
                            <button class="btn btn-danger delete-report mt-1" onclick="gangDocuments.modalRemoveDocument(${cb.id})"><i class="lni lni-trash-can"></i> ${translate.DESTROYDOCUMENT}</button>
                        </div>
                    </div>
                    `);
					$('.gang-reports .report-list .report').length == 0
						? $('.gang-reports .report-list').html(``)
						: null;
					$('.gang-reports .report-list .report.selected').removeClass(
						'selected'
					);
					$('.gang-reports .report-list').append(`
                    <div class="white-block report scale-in selected" id="report-${
						cb.id
					}" onclick="gangFunctions.loadInforme(${cb.id})">
                        <i class="fas fa-sticky-note" aria-hidden="true"></i>
                    <div class="report-name">
                        ${translate.NOTITTLEDOC} #${cb.id}
                    </div>
                    <div class="d-flex w-100">
                            <div class="w-50">
                                <div class="report-owner">
                                    <i class="fas fa-user" aria-hidden="true"></i>
                                    <span>${cb.author}</span>
                                </div>
                            </div>
                            <div class="w-50">
                                <div class="report-date">
                                    <i class="fas fa-calendar-alt" aria-hidden="true"></i>
                                    <span>${date.date + ' - ' + date.time}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    `);
					$('.gang-reports .citizen-ficha').fadeIn(300);
				} else {
					sendNotification(
						'error',
						'Ha ocurrido un error al crear el documento'
					);
					$('.gang-reports .citizen-ficha')
						.html(
							`
                            <div class="d-flex w-100 align-content-start justify-content-around flex-wrap" style="height: 73vh">
                                    <h1>
                                        Selecciona un documento para cargar su
                                        información
                                    </h1>
                                    <img src="./img/webp/document.webp">
                                </div>
                    `
						)
						.fadeIn(300);
				}
			});
		});
	},

	newNote: () => {
		const noteHtml = `
            <li class="list-group-item list-group-item-action scale-in">
                <h5><input class="input note-title w-100" placeholder="${translate.NOTETITTLE}"></h5>
                <p><textarea rows="4" class="input note-text w-100 mt-1" placeholder="${translate.NOTETEXT}"></textarea></p>
                <div class="d-flex justify-content-between mt-2">
                    <div class="btn btn-secondary cancel-note-button btn-sm me-2">${translate.CANCEL}</div>
                    <div class="btn btn-secondary new-note-button btn-sm" onclick="gangFunctions.saveNewNote($(this))">${translate.SAVE}</div>
                </div>
            </li>`;
		if ($('.gangs .gang-reports .notes-list .no-notes').length > 0) {
			$('.gangs .gang-reports .notes-list .no-notes').fadeOut(300, function () {
				$(this).remove();
				$('.gangs .gang-reports .notes-list').append(noteHtml);
			});
		} else {
			$('.gangs .gang-reports .notes-list').prepend(noteHtml);
		}
	},

	saveNewNote: (button) => {
		const title = button.parent().parent().find('.note-title').val();
		const description = button.parent().parent().find('.note-text').val();
		const documentid = $('.citizen-ficha .ficha').attr('reportid');
		const note = button;
		let params = { documentid, title, description };
		if (title.length > 0 && description.length > 0) {
			TriggerCallback('origen_ilegal:server:CreateGangNote', params).done((cb) => {
				if (cb) {
					//Transforma cb.note que se encuetra en Timestamp en 2 constantes para fecha y hora
					const date = timeStampToDate(cb.date * 1000);
					note.parent()
						.parent()
						.removeClass('scale-in')
						.addClass('scale-out')
						.fadeOut(300, function () {
							button.remove();
							$('.gangs .gang-reports .citizen-ficha .notes-list').prepend(`
                        <li class="list-group-item list-group-item-action scale-in" note-id="${cb.id}">
                            <h5>${title}</h5>
                            <p>${description}</p>
                            <div class="note-info d-flex">
                                <div class="note-author"><i class="fas fa-user"></i> ${cb.author}</div>
                                <div class="note-date"><i class="fas fa-calendar-alt"></i> ${date.date}</div>
                                <div class="note-hour"><i class="fas fa-clock"></i> ${date.time}</div>
                            </div>
                            <div class="pin-button">
                                <i class="fas fa-thumbtack"></i>
                            </div>
                            <div class="delete-button">
                                <i class="fa-solid fa-trash"></i>
                            </div>
                        </li>
                        `);
						});
				}
			});
		}
	},

	loadInforme: (id) => {
		TriggerCallback('origen_ilegal:server:GetGangDocument', { id }).done((cb) => {
			if (cb) {
				let citizenNotes = '';
				let citizenNotesPinned = '';
				if (cb.notes.length > 0) {
					cb.notes.map(function (note) {
						const date = timeStampToDate(note.date);
						if (note.fixed) {
							citizenNotesPinned += `
                        <li class="list-group-item list-group-item-action pinned" note-id="${note.id}">
                            <h5>${note.title}</h5>
                            <p>${note.description}</p>
                            <div class="note-info d-flex">
                                <div class="note-author"><i class="fas fa-user"></i> ${note.author}</div>
                                <div class="note-date"><i class="fas fa-calendar-alt"></i> ${date.date}</div>
                                <div class="note-hour"><i class="fas fa-clock"></i> ${date.time}</div>
                            </div>
                            <div class="delete-button">
                                <i class="fa-solid fa-trash"></i>
                            </div>
                            <div class="pin-button">
                                <i class="fas fa-thumbtack"></i>
                            </div>
                        </li>`;
						} else {
							citizenNotes += `
                        <li class="list-group-item list-group-item-action" note-id="${note.id}">
                            <h5>${note.title}</h5>
                            <p>${note.description}</p>
                            <div class="note-info d-flex">
                                <div class="note-author"><i class="fas fa-user"></i> ${note.author}</div>
                                <div class="note-date"><i class="fas fa-calendar-alt"></i> ${date.date}</div>
                                <div class="note-hour"><i class="fas fa-clock"></i> ${date.time}</div>
                            </div>
                            <div class="delete-button">
                                <i class="fa-solid fa-trash"></i>
                            </div>
                            <div class="pin-button">
                                <i class="fas fa-thumbtack"></i>
                            </div>
                        </li>`;
						}
					});
				} else {
					citizenNotes = `
                <li class="list-group-item list-group-item-action no-notes">
                    <h5>${translate.NOTNOTE}</h5>
                </li>`;
				}

				let evidences = '';
				if (cb.images && isJsonString(cb.images)) {
					const evidencesList = JSON.parse(cb.images);

					evidencesList.forEach((evidence) => {
						evidences += `
                    <div class="col-4 pt-2">
                        <div class="evidence">
                            <img src="${evidence}">
                            <button class="btn text-white p-0 mt-2 delete-evidence"><i class="lni lni-trash-can"></i></button>
                        </div>
                    </div>


                        `;
					});
				}

				$('.gangs .gang-reports .report.selected').removeClass('selected');
				$('.gangs .gang-reports #report-' + id).addClass('selected');
				$('.gang-reports .citizen-ficha').fadeOut(300, function () {
					$(this)
						.html(
							`
                    <div class="row ficha" reportid="${cb.id}">
                        <div class="col-12 pe-3 ps-3">
                            <input class="report-title form-control w-100" value="${cb.title}" placeholder="${translate.DOCTNAME}">
                        </div>
                        <div class="col-6 pe-1">
                            <div class="info-box m-1 mt-2">
                                <div class="notes-title d-flex justify-content-between align-items-center">
                                    <h4><i class="fas fa-quote-right" aria-hidden="true"></i> ${translate.NOTES}</h4>
                                    <div class="new-button new-note" onclick="gangFunctions.newNote()"><i class="fas fa-plus" aria-hidden="true"></i> ${translate.NEWNOTE}</div>
                                </div>
                                <div class="citizen-info-container mt-2">
                                    <ul class="list-group notes-list-pinned">
                                        ${citizenNotesPinned}

                                    </ul>
                                    <ul class="list-group notes-list mt-2">
                                        ${citizenNotes}
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-6 ps-1">
                            <div class="info-box m-1 mt-2">
                                <div class="notes-title d-flex justify-content-between align-items-center">
                                    <h4><i class="fas fa-quote-right" aria-hidden="true"></i> ${translate.PHOTOGRAPHS}</h4>
                                    <div class="new-button add-prueba" onclick="gangDocuments.addPhotoModal(${cb.id})"><i class="fas fa-plus" aria-hidden="true"></i> ${translate.ADDPHOTO}</div>
                                </div>
                                <div class="citizen-info-container mt-2">
                                    <div class="row evidences w-100 m-0">
                                       ${evidences}
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 text-center">
                            <button class="btn btn-danger delete-report mt-1" onclick="gangDocuments.modalRemoveDocument(${cb.id})"><i class="lni lni-trash-can"></i> ${translate.DELETEDOC}</button>
                        </div>
                    </div>
                    `
						)
						.fadeIn(300);
				});
			}
		});
	}
};

//DOCUMENTOS

let gangDocuments = {
	modalRemoveDocument: (id) => {
		OpenModalMenu(
			`${translate.ATENTION}`,
			`<div class="row">
        <div class="col-2">
            <img src="./img/webp/trash.webp" class="img-fluid">
        </div>
        <div class="col-10 d-flex align-items-center">
            <div>
            <h5 class="text-danger fw-bold mb-3">${translate.DESTROYDOCUMENTCONFIRM}</h5>

            </div>
        </div>

    </div>`,
			`<button class="btn-modal" onclick="gangDocuments.deleteDocument(${id})">${translate.CONFIRM}</button>`,
			`${translate.CANCEL}`,
			60
		);
	},

	deleteDocument: (id) => {
		TriggerCallback('origen_ilegal:server:DeleteGangDocument', { id }).done((cb) => {
			if (cb) {
				$('.gangs .gang-reports .report.selected').removeClass('selected');
				$('.gangs .gang-reports #report-' + id).fadeOut(300, function () {
					$(this).remove();
				});
				$('.gangs .gang-reports .citizen-ficha').fadeOut(300);
				CloseModal();
			}
		});
	},

	addPhotoModal: (id) => {
		fetch('GetInventorya', ['report_evidence', 'photo']).done((cb) => {
			if (cb && cb.length > 0) {
				let fotos = '';

				cb.map(function (evidence) {
					if (evidence.info)
					fotos += `
                    <div class="col-4 mb-3">
                        <div class="photo-box" data-slot="${evidence.slot}" data-name="${evidence.name}" data-img="${evidence.info.url}">
                            <div class="photo-image" style="background-image:url(${evidence.info.url})"></div>
                            <div class="p-2 text-center">
                                <div class="photo-name">${evidence.label}</div>
                                <div class="photo-serie">${evidence.info.serie}</div>
                            </div>
                        </div>
                    </div>						
                `;
				});
				OpenModalMenu(
					`
                    Añadir fotografías
                `,
					`
                    <div class="row fotos-box-list">
                        ${fotos}
                    </div>
                `,
					`<div></div>`,
					`Cancel`,
					60
				);
			} else {
				OpenModalMenu(
					`
                Añadir fotografías
            `,
					`
            <div class="col-12 text-muted">
                <h4 class="citizen-name">No hay fotografías en tu inventario</h4>
            </div>
            `,
					`<div></div>`,
					`Cancel`,
					60
				);
			}
		});
	},

	updatePhotos: () => {
		const data = {
			documentid: parseInt($('.gangs .gang-reports .ficha').attr('reportid')),
			key: 'images',
			value: []
		};
		$('.gangs .gang-reports .row.evidences img').each(function () {
			data.value.push($(this).attr('src'));
		});
		data.value = JSON.stringify(data.value);

		TriggerCallback('origen_ilegal:server:UpdateGangDocument', data).done((cb) => {
			if (cb) {
				sendNotification('success', 'Fotografía añadidas correctamente');
			}
		});
	},
	deleteEvidence: () => {
		CloseModal();
		actualEvidenceGang.addClass('scale-out').fadeOut(300, function () {
			actualEvidenceGang.remove();
			actualEvidenceGang = null;
			gangDocuments.updatePhotos();
		});
	}
};

$(document).on('click', '.gangs .npc-status-button', function () {
	$('.gangs .npc-status-button.activo').removeClass('activo');
	$(this).addClass('activo');
});

$(document).on('click', '.gangs .btn-gang-npc', function () {
	TriggerCallback('origen_ilegal:server:CallMainNPC', {}).done((cb) => {
		if (cb == true) {
			sendNotification('success', 'Has reestablecido los NPC de tu organización');
		} else {
			sendNotification('error', cb);
		}
	});
});

function canAccessGang(app) {
	let access = false;
	if (gangData.grades[myGangGrade].boss) {
		access = true;
	}
	if (
		app == 'gang-settings' &&
		(gangData.grades[myGangGrade].boss ||
			gangData.grades[myGangGrade].build ||
			gangData.grades[myGangGrade].members)
	) {
		access = true;
	}

	if (app == 'miembros' && gangData.grades[myGangGrade].members) {
		access = true;
	}

	if (app == 'build' && gangData.grades[myGangGrade].build) {
		access = true;
	}

	if (app == 'gang-activity') {
		access = true;
	}

	if (app == 'gang-home') {
		access = true;
	}

	if (app == 'gang-reports') {
		access = true;
	}

	if (app == 'gang-map') {
		access = true;
	}

	if (!access) {
		sendNotification('error', 'No cuentas con permisos suficientes');
	}

	return access;
}

function loadActivity() {
	if (gangActivity) {
		$('.list-venta-drogas').html('');

		const sortedActivity = Object.fromEntries(
			Object.entries(gangActivity).sort((a, b) => a[1].order - b[1].order)
		);

		Object.entries(sortedActivity).map((activity) => {
			renderLogros(activity[0], activity[1]);
		});
	}
}

function renderLogros(id, logro) {
	const level =
		((gangData.skills[id] ? gangData.skills[id].experience : 0) * 100) /
			(((gangData.skills[id] ? gangData.skills[id].level : 0) + 1) *
				config.LevelFactor) +
		'%';

	const template = `
	<li class="list-group-item">
		<div class="intentos">
			<div class="erroneos">
				<i class="fa-solid fa-skull-crossbones"></i> ${
					gangData.stats[id] ? gangData.stats[id].failed : 0
				}
			</div>
			<div class="correctos">
				<i class="fa-solid fa-check"></i> ${gangData.stats[id] ? gangData.stats[id].success : 0}
			</div>
		</div>

		<div class="item-flex-box-data d-flex flex-column justify-content-between align-items-center w-100 h-100">
			<div class="title mb-1">
				${logro.title}
			</div>
			<div class="mb-1">
				<span class="badge badge-acent text-uppercase">${
					logro.levels[gangData.skills[id] ? gangData.skills[id].level : 0] || 'Max'
				}</span>
			</div>

			<div class="w-100">
				<div class="container-estadistica">
					<div class="e-dato text-start">
						${translate.CURRENT}

					</div>
					<div class="e-dato w-100">
						${translate.PROGRESS}

					</div>
					<div class="e-dato text-end">
						${translate.NEXT}

					</div>
				</div>
			</div>

		</div>
		<div class="container-progreso w-100">
			<div class="bar-progreso" style="width: ${level}">

			</div>
		</div>
		<div class="container-estadistica mt-1">
			<div class="e-dato">

				<div class="n-estadistica text-start">
				${logro.levels[gangData.skills[id] ? gangData.skills[id].level : 0] || ''}
				</div>
			</div>

			<div class="e-dato">

				<div class="n-estadistica text-end">
				${
					logro.levels[gangData.skills[id] ? gangData.skills[id].level + 1 : 1]
						? logro.levels[
								gangData.skills[id] ? gangData.skills[id].level + 1 : 1
						  ]
						: ''
				}
				</div>
			</div>
		</div>
		</li>
	`;
	$('.list-venta-drogas').append(template);
}

function loadCameras() {
	$('.flex-camaras-gang').html('');
	TriggerCallback('origen_ilegal:server:GetGangCams', {}).done((cb) => {
		if (cb && cb.length > 0) {
			cb.map((cam) => {
				$('.flex-camaras-gang').append(`
				<div class="secondary-box cam-gang" code="${cam.code}"  type="${cam.type}" cams="${cam.cams}">
					<img src="./assets/imgLocales/8MVXb4V.png">
					<div class="text-center" style="line-height:2.2vh">${cam.title}</div>
				</div>
				`);
			});
		} else {
			$('.flex-camaras-gang').html(
				`<div class="text-muted">`+ translate.NOSECURITYCAMERAS +`</div>`
			);
		}
	});
}

$(document).on('click', '.gangs .cam-gang', function () {
	const code = $(this).attr('code');
	const type = $(this).attr('type');
	exportEvent('origen_ilegal', 'ShowLabCams', { code, type }).done((cb) => {
		if (cb && cb === true) {
			closeMenu();
		} else {
			sendNotification('error', cb);
		}
	});
});

$(document).on('click', '.gang-creator .mercado-item', function () {
	$('.gang-creator .mercado-item.selected').removeClass('selected');
	$('.ir-finalizar').removeClass('d-none');
	$(this).addClass('selected');
	const especializacion = $(this).attr('lab');
});

$(document).on('click', '.c-modal.invi .btn-cancel', function () {
	$.post('https://origen_ilegal/focusoff', JSON.stringify({}));
});
