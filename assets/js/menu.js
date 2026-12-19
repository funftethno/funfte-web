// Menu principal: boton para celulares y submenus desplegables.
document.addEventListener('DOMContentLoaded', function () {
  var botonMenu = document.querySelector('.abrir-menu');
  var menu = document.getElementById('menu-principal');

  botonMenu.addEventListener('click', function () {
    var abierto = botonMenu.getAttribute('aria-expanded') === 'true';
    botonMenu.setAttribute('aria-expanded', String(!abierto));
    menu.classList.toggle('abierto', !abierto);
  });

  // Telefonos de los formularios: solo digitos, maximo 9, agrupados como 9 1234 5678
  document.querySelectorAll('[data-telefono]').forEach(function (campo) {
    campo.addEventListener('input', function () {
      var d = campo.value.replace(/\D/g, '');
      if (d.length > 9 && d.indexOf('56') === 0) d = d.slice(2);  // pegado con +56
      d = d.slice(0, 9);
      var formato = [d.slice(0, 1), d.slice(1, 5), d.slice(5)].filter(Boolean).join(' ');
      if (formato !== campo.value) campo.value = formato;
    });
  });

  // Formularios (FormSubmit) en segundo plano: el boton dice «Enviando…» y, al confirmarse,
  // se va a la pagina de gracias (_next) sin salir del sitio. Si FormSubmit falla o no responde
  // en 25 s, se envia de la forma normal. El evento submit solo llega si los campos son validos.
  document.querySelectorAll('form[data-envio]').forEach(function (form) {
    form.addEventListener('submit', function (e) {
      // asunto con el nombre de quien escribe y la direccion real desde donde se envia
      var asunto = form.querySelector('[data-asunto]'), nombre = form.querySelector('input[name="Nombre"]');
      if (asunto && nombre && nombre.value.trim()) asunto.value = asunto.dataset.asunto + nombre.value.trim();
      var pagina = form.querySelector('[data-pagina]');
      if (pagina) pagina.value = location.href;
      if (!window.fetch || !window.FormData) return;
      e.preventDefault();
      var boton = form.querySelector('button[type="submit"]');
      var estado = form.querySelector('.formulario-estado');
      var textoBoton = boton.textContent;
      var gracias = form.querySelector('input[name="_next"]').value;
      boton.disabled = true;
      boton.textContent = 'Enviando…';
      estado.hidden = false;
      estado.textContent = 'Enviando, esto puede tardar unos segundos…';
      var control = window.AbortController ? new AbortController() : null;
      var plazo = setTimeout(function () { if (control) control.abort(); }, 25000);
      fetch(form.action.replace('formsubmit.co/', 'formsubmit.co/ajax/'), {
        method: 'POST',
        headers: { Accept: 'application/json' },
        body: new FormData(form),
        signal: control ? control.signal : undefined
      }).then(function (r) { return r.json(); }).then(function (r) {
        clearTimeout(plazo);
        if (String(r.success) !== 'true') throw new Error(r.message || 'sin confirmación');
        window.location.href = gracias;
      }).catch(function () {
        clearTimeout(plazo);
        estado.textContent = 'Reintentando el envío…';
        boton.textContent = textoBoton;
        HTMLFormElement.prototype.submit.call(form);   // envio normal, sin volver a este evento
      });
    });
  });

  document.querySelectorAll('.abrir-sub').forEach(function (boton) {
    boton.addEventListener('click', function () {
      var abierto = boton.getAttribute('aria-expanded') === 'true';
      boton.setAttribute('aria-expanded', String(!abierto));
      boton.parentElement.classList.toggle('sub-abierto', !abierto);
    });
  });

  // Portada: saludo a las compañias que estan de aniversario hoy (DIAS_SALUDO permite
  // mantenerlo unos dias mas). Para probar otro dia: ?fecha=MM-DD (por ejemplo ?fecha=11-08).
  var datos = document.getElementById('aniversarios');
  var saludos = document.getElementById('saludos');
  if (datos && saludos) {
    var MESES = ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto',
                 'septiembre', 'octubre', 'noviembre', 'diciembre'];
    var DIAS_SALUDO = 0;   // dias que sigue visible despues del aniversario
    var hoy = new Date();
    var prueba = /[?&]fecha=(\d{2})-(\d{2})/.exec(location.search);
    if (prueba) hoy = new Date(hoy.getFullYear(), +prueba[1] - 1, +prueba[2]);
    hoy.setHours(0, 0, 0, 0);
    JSON.parse(datos.textContent).map(function (c) {
      // el aniversario mas reciente (este año, o el anterior si aun no llega)
      var fecha = new Date(hoy.getFullYear(), c.mes - 1, c.dia);
      if (fecha > hoy) fecha.setFullYear(fecha.getFullYear() - 1);
      c.hace = Math.round((hoy - fecha) / 86400000);
      c.anios = fecha.getFullYear() - c.anio;
      return c;
    }).filter(function (c) {
      return c.hace <= DIAS_SALUDO;
    }).sort(function (a, b) {
      return a.hace - b.hace;
    }).forEach(function (c) {
      var anios = c.anios;
      var cuando = c.hace === 0 ? null : 'el ' + c.dia + ' de ' + MESES[c.mes - 1];
      var tarjeta = document.createElement(c.enlace ? 'a' : 'div');
      tarjeta.className = 'saludo';
      if (c.enlace) { tarjeta.href = c.enlace; tarjeta.target = '_blank'; tarjeta.rel = 'noopener'; }
      if (c.escudo) {
        var img = document.createElement('img');
        img.src = c.escudo;
        img.alt = '';
        tarjeta.appendChild(img);
      }
      var texto = document.createElement('p');
      if (c.propia) {
        texto.innerHTML = cuando
          ? '<strong>¡La Quinta estuvo de aniversario!</strong> ' + cuando[0].toUpperCase() + cuando.slice(1) + ' cumplimos ' + anios + ' años al servicio de Talcahuano.'
          : '<strong>¡Hoy la Quinta está de aniversario!</strong> Cumplimos ' + anios + ' años al servicio de Talcahuano.';
      } else {
        texto.appendChild(document.createTextNode(cuando ? 'Saludamos a la ' : 'Hoy saludamos a la '));
        var nombre = document.createElement('strong');
        nombre.textContent = c.nombre;
        texto.appendChild(nombre);
        texto.appendChild(document.createTextNode(cuando
          ? ', que ' + cuando + ' cumplió ' + anios + ' años.'
          : ' por su aniversario de ' + anios + ' años.'));
      }
      tarjeta.appendChild(texto);
      saludos.appendChild(tarjeta);
      saludos.hidden = false;
    });
  }

  // Carrusel de fotos de las fichas de Material Mayor: las flechas avanzan de a un ancho y
  // se esconden en los extremos. Sin JavaScript, la pista igual se desplaza con el dedo.
  document.querySelectorAll('.carrusel').forEach(function (carrusel) {
    var pista = carrusel.querySelector('.carrusel-pista');
    var anterior = carrusel.querySelector('.anterior');
    var siguiente = carrusel.querySelector('.siguiente');
    function flechas() {
      anterior.hidden = pista.scrollLeft <= 4;
      siguiente.hidden = pista.scrollLeft + pista.clientWidth >= pista.scrollWidth - 4;
    }
    anterior.addEventListener('click', function () { pista.scrollBy({ left: -pista.clientWidth, behavior: 'smooth' }); });
    siguiente.addEventListener('click', function () { pista.scrollBy({ left: pista.clientWidth, behavior: 'smooth' }); });
    pista.addEventListener('scroll', flechas);
    window.addEventListener('resize', flechas);
    // carrusel de unidades: parte centrado en la unidad de la ficha
    var actual = pista.querySelector('.actual');
    if (actual) pista.scrollLeft = actual.offsetLeft - pista.offsetLeft - (pista.clientWidth - actual.offsetWidth) / 2;
    flechas();
  });

  // Modelos 3D (Recuerdos): el boton trae en data-modelo-3d la ruta de su modulo, que se carga
  // recien al tocarlo (three.js pesa unos 650 KB y solo hace falta ahi).
  document.querySelectorAll('[data-modelo-3d]').forEach(function (boton) {
    boton.addEventListener('click', function () {
      boton.disabled = true;
      import(new URL(boton.getAttribute('data-modelo-3d'), location.href).href)
        .then(function (modulo) { modulo.abrir(); })
        .catch(function () { boton.textContent = 'No se pudo cargar el modelo 3D'; })
        .finally(function () { boton.disabled = false; });
    });
  });

  // Visor de fotos: tocar una foto de una ficha o de Historia la muestra en grande, con
  // flechas para recorrer las demas fotos de la misma ficha o del mismo hito. Una imagen
  // .ampliable (por ejemplo, un acta) se abre sola, sin las demas. Si la foto trae data-nota
  // (los nombres de una foto grupal), se muestra bajo la foto; las demas van sin texto.
  // La foto principal de una unidad (la de estudio) no se amplia: si la unidad tiene bocina, la toca.
  var FOTOS = '.ficha-quintino .ficha-foto img, .carrusel-pista > img, .hito-fotos img, .miniatura img';
  var visor = document.createElement('dialog');
  visor.className = 'visor';
  visor.innerHTML = '<figure><img alt=""><figcaption hidden></figcaption></figure>'
    + '<button type="button" class="visor-cerrar" aria-label="Cerrar">×</button>'
    + '<button type="button" class="carrusel-boton anterior" aria-label="Foto anterior">‹</button>'
    + '<button type="button" class="carrusel-boton siguiente" aria-label="Foto siguiente">›</button>';
  document.body.appendChild(visor);
  var grupo = [], actual = 0;
  var grande = visor.querySelector('img'), nota = visor.querySelector('figcaption');
  function mostrar(i) {
    actual = (i + grupo.length) % grupo.length;
    grande.src = grupo[actual].src;
    grande.alt = grupo[actual].alt;
    nota.textContent = grupo[actual].dataset.nota || '';
    nota.hidden = !nota.textContent;
  }
  document.addEventListener('click', function (e) {
    var foto = e.target.closest('.ficha-quintino .ficha-foto img, .carrusel-pista > img, .hito-fotos img, .galeria-principal, img.ampliable');
    if (!foto || visor.open) return;
    grupo = foto.matches('.ampliable') ? [foto]
      : [].slice.call((foto.closest('.hito, article') || document).querySelectorAll(FOTOS));
    var i = 0;
    grupo.forEach(function (f, n) { if (f.src === foto.src) i = n; });
    visor.querySelector('.anterior').hidden = visor.querySelector('.siguiente').hidden = grupo.length < 2;
    mostrar(i);
    visor.showModal();
  });
  visor.querySelector('.visor-cerrar').addEventListener('click', function () { visor.close(); });
  visor.querySelector('.anterior').addEventListener('click', function () { mostrar(actual - 1); });
  visor.querySelector('.siguiente').addEventListener('click', function () { mostrar(actual + 1); });
  // tocar fuera de la foto cierra; las flechas del teclado cambian de foto
  visor.addEventListener('click', function (e) { if (e.target === visor || e.target.tagName === 'FIGURE') visor.close(); });
  visor.addEventListener('keydown', function (e) {
    if (grupo.length < 2) return;
    if (e.key === 'ArrowLeft') mostrar(actual - 1);
    if (e.key === 'ArrowRight') mostrar(actual + 1);
  });

  // Galeria de un hito de Historia: tocar una miniatura la deja como foto principal
  document.querySelectorAll('.hito-galeria').forEach(function (galeria) {
    var principal = galeria.querySelector('.galeria-principal');
    galeria.querySelectorAll('.miniatura').forEach(function (miniatura) {
      miniatura.addEventListener('click', function () {
        var foto = miniatura.querySelector('img');
        principal.src = foto.src;
        principal.alt = foto.alt;
        galeria.querySelector('.miniatura.actual').classList.remove('actual');
        miniatura.classList.add('actual');
      });
    });
  });

  // Sonidos de una unidad (encendido, bocina, martin horn): un toque suena, otro lo detiene
  var sonando = null, audio = null;
  function detener() {
    if (audio) audio.pause();
    if (sonando) sonando.setAttribute('aria-pressed', 'false');
    sonando = null;
  }
  document.querySelectorAll('.sonido[data-sonido]').forEach(function (boton) {
    boton.addEventListener('click', function () {
      var mismo = sonando === boton;
      detener();
      if (mismo) return;
      audio = new Audio(boton.getAttribute('data-sonido'));
      audio.addEventListener('ended', detener);
      sonando = boton;
      boton.setAttribute('aria-pressed', 'true');
      audio.play().catch(detener);
    });
  });
  // Oficialidad historica: la tabla se desliza de lado dentro de su marco, lo que impide que el
  // encabezado se pegue arriba con CSS; al bajar por la pagina se corre hacia abajo para quedar bajo la
  // cabecera del sitio (y bajo la fila de botones en celular) hasta llegar al final de la tabla
  var marcoTabla = document.querySelector('.tabla-ancha');
  var celdasEncabezado = marcoTabla ? marcoTabla.querySelectorAll('thead th') : [];
  if (celdasEncabezado.length) {
    var cabeceraSitio = document.querySelector('.cabecera');
    var filaLateral = document.querySelector('.lateral');
    var pegarEncabezado = function () {
      var tope = cabeceraSitio ? cabeceraSitio.getBoundingClientRect().bottom : 0;
      if (filaLateral && getComputedStyle(filaLateral).position === 'sticky') {
        tope = Math.max(tope, filaLateral.getBoundingClientRect().bottom);
      }
      var marco = marcoTabla.getBoundingClientRect();
      var alto = celdasEncabezado[0].offsetHeight;
      // 2 px menos para que no quede una rendija entre la cabecera y el encabezado
      var bajar = Math.min(Math.max(tope - 2 - marco.top, 0), Math.max(marco.height - 2 * alto, 0));
      var mover = bajar ? 'translateY(' + bajar + 'px)' : '';
      celdasEncabezado.forEach(function (celda) { celda.style.transform = mover; });
    };
    window.addEventListener('scroll', pegarEncabezado, { passive: true });
    window.addEventListener('resize', pegarEncabezado);
    pegarEncabezado();
  }
  // Tocar la foto principal de la unidad hace sonar su bocina (o su martin horn)
  var bocina = document.querySelector('.sonido[data-sonido*="bocina"]') || document.querySelector('.sonido[data-sonido*="martin-horn"]');
  var fotoUnidad = document.querySelector('.ficha-unidad:not(.ficha-quintino) .ficha-foto img');
  if (bocina && fotoUnidad) {
    fotoUnidad.classList.add('con-bocina');
    fotoUnidad.setAttribute('role', 'button');
    fotoUnidad.setAttribute('tabindex', '0');
    fotoUnidad.title = bocina.textContent;
    fotoUnidad.addEventListener('click', function () { bocina.click(); });
    fotoUnidad.addEventListener('keydown', function (e) {
      if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); bocina.click(); }
    });
  }

  // Menu de Historia en celular (una fila que se desliza de lado): deja a la vista el boton de la pagina actual
  var lateral = document.querySelector('.lateral ul');
  var actual = lateral && lateral.querySelector('[aria-current]');
  if (actual && lateral.scrollWidth > lateral.clientWidth) {
    lateral.scrollLeft = actual.offsetLeft - (lateral.clientWidth - actual.offsetWidth) / 2;
  }
});

// Carrusel de la portada: cambia de diapositiva cada 1 s; se detiene con el mouse o el foco encima
// y no avanza solo si el usuario pidio menos movimiento.
document.addEventListener('DOMContentLoaded', function () {
  var carrusel = document.querySelector('.carrusel-portada');
  if (!carrusel) return;
  var diapos = carrusel.querySelectorAll('.diapo');
  var puntos = carrusel.querySelectorAll('.puntos-carrusel button');
  var actual = 0, pausado = false, manual = false;   // manual: la persona ya eligio diapositiva, no avanza mas solo
  function mostrar(i) {
    actual = (i + diapos.length) % diapos.length;
    diapos.forEach(function (d, j) { d.classList.toggle('activa', j === actual); });
    puntos.forEach(function (b, j) { b.setAttribute('aria-current', j === actual ? 'true' : 'false'); });
  }
  puntos.forEach(function (b, j) { b.addEventListener('click', function () { manual = true; mostrar(j); }); });
  carrusel.addEventListener('mouseenter', function () { pausado = true; });
  carrusel.addEventListener('mouseleave', function () { pausado = false; });
  carrusel.addEventListener('focusin', function () { pausado = true; });
  carrusel.addEventListener('focusout', function () { pausado = false; });
  // en celular se desliza con el dedo: hacia la izquierda avanza, hacia la derecha retrocede
  var x0 = null, y0 = 0;
  carrusel.addEventListener('touchstart', function (e) {
    x0 = e.touches[0].clientX; y0 = e.touches[0].clientY; pausado = true;
  }, { passive: true });
  carrusel.addEventListener('touchend', function (e) {
    if (x0 === null) return;
    var dx = e.changedTouches[0].clientX - x0, dy = e.changedTouches[0].clientY - y0;
    if (Math.abs(dx) > 40 && Math.abs(dx) > Math.abs(dy)) { manual = true; mostrar(actual + (dx < 0 ? 1 : -1)); }
    x0 = null; pausado = false;
  });
  if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  setInterval(function () { if (!pausado && !manual && !document.hidden) mostrar(actual + 1); }, 1000);
});

// Al volver desde la ficha de una unidad (material-mayor/#bx-5), centrar la tarjeta de esa unidad
window.addEventListener('load', function () {
  var id = decodeURIComponent(location.hash.slice(1));
  var tarjeta = id && document.getElementById(id);
  if (tarjeta && tarjeta.classList.contains('tarjeta-maquina') && !tarjeta.closest('.carrusel-pista')) {
    tarjeta.scrollIntoView({ block: 'center', behavior: 'instant' });
  }
});
