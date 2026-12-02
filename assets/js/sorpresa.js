// Easter egg del calendario de actividades: al escribir «guardia4» con el teclado en cualquier
// parte de la pagina (en el celular, cinco toques seguidos al titulo abren el teclado), la pagina
// se reemplaza por una cuenta regresiva, con milisegundos y confeti, al cumpleaños de Nachete,
// hasta la hora en que nacio. El dia del cumpleaños, desde esa hora, hay fuegos artificiales.
// Para probar otro dia sirve el mismo ?fecha=MM-DD del calendario.
document.addEventListener('DOMContentLoaded', function () {
  var CODIGO = 'guardia4';
  var NACHETE = { nombre: 'Ignacio Pérez Rojas', apodo: 'Nachete', mes: 4, dia: 7, anio: 2002, hora: 2, minuto: 47 };
  var campo = document.getElementById('truco');
  if (!campo) return;

  var MESES = ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto',
               'septiembre', 'octubre', 'noviembre', 'diciembre'];
  var DIAS = ['domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado'];
  var COLORES = ['#e8c547', '#ffffff', '#d81f2a', '#f4e3a1', '#111111'];
  var tranquilo = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches;
  var prueba = /^(\d{2})-(\d{2})$/.exec(new URLSearchParams(location.search).get('fecha') || '');
  var desfase = 0;
  if (prueba) {
    var d = new Date();
    desfase = new Date(d.getFullYear(), +prueba[1] - 1, +prueba[2], d.getHours(), d.getMinutes(), d.getSeconds()) - d;
  }

  function elemento(etiqueta, clase, contenido) {
    var e = document.createElement(etiqueta);
    if (clase) e.className = clase;
    if (contenido) e.textContent = contenido;
    return e;
  }
  function cifras(n, largo) { n = String(n); while (n.length < largo) n = '0' + n; return n; }

  function mostrar(v) {
    var capa = elemento('div', 'fiesta');
    capa.setAttribute('role', 'dialog');
    capa.setAttribute('aria-label', 'Cumpleaños de ' + v.apodo);
    var lienzo = elemento('canvas', 'fiesta-lienzo');
    var antes = elemento('p', 'fiesta-antes', 'Cuenta regresiva oficial');
    var titulo = elemento('h1', 'fiesta-titulo');
    var numeros = elemento('dl', 'fiesta-numeros');
    var detalle = elemento('p', 'fiesta-detalle');
    var celdas = {};
    [['dias', 'Días'], ['horas', 'Horas'], ['minutos', 'Minutos'], ['segundos', 'Segundos'], ['ms', 'Milisegundos']].forEach(function (c) {
      var div = elemento('div', 'fiesta-' + c[0]);
      celdas[c[0]] = elemento('dd');
      div.append(elemento('dt', '', c[1]), celdas[c[0]]);
      numeros.appendChild(div);
    });
    var cerrar = elemento('button', 'fiesta-cerrar', '×');
    cerrar.type = 'button';
    cerrar.setAttribute('aria-label', 'Volver al calendario');
    cerrar.addEventListener('click', function () { location.reload(); });
    var cuerpo = elemento('div', 'fiesta-cuerpo');
    cuerpo.append(antes, titulo, numeros, detalle);
    capa.append(lienzo, cuerpo, cerrar);
    document.body.appendChild(capa);
    document.documentElement.classList.add('con-fiesta');
    document.title = '¡Cumpleaños de ' + v.apodo + '!';

    // confeti que cae siempre; el dia del cumpleaños, ademas, fuegos artificiales
    var ctx = lienzo.getContext('2d'), papeles = [], chispas = [], ancho, alto, dia = false, proximo = 0;
    function medir() {
      var r = window.devicePixelRatio || 1;
      ancho = innerWidth; alto = innerHeight;
      lienzo.width = ancho * r; lienzo.height = alto * r;
      ctx.setTransform(r, 0, 0, r, 0, 0);
    }
    function papel(arriba) {
      return { x: Math.random() * ancho, y: arriba ? -20 : Math.random() * alto, t: 5 + Math.random() * 7,
               vy: 1 + Math.random() * 2.5, vx: -1 + Math.random() * 2, giro: Math.random() * 6, vg: -.15 + Math.random() * .3,
               color: COLORES[Math.floor(Math.random() * COLORES.length)] };
    }
    function explotar() {
      var x = ancho * (.15 + Math.random() * .7), y = alto * (.12 + Math.random() * .4);
      var color = COLORES[Math.floor(Math.random() * 4)];
      for (var i = 0; i < 70; i++) {
        var a = Math.PI * 2 * i / 70, v = 2 + Math.random() * 4;
        chispas.push({ x: x, y: y, vx: Math.cos(a) * v, vy: Math.sin(a) * v, vida: 1, color: color });
      }
    }
    medir();
    addEventListener('resize', medir);
    for (var i = 0; i < 140; i++) papeles.push(papel(false));

    var hora = v.hora + ':' + cifras(v.minuto, 2);
    var ultimoTexto = '';
    function cuadro(t) {
      var ahora = new Date(Date.now() + desfase);
      var anio = ahora.getFullYear();
      var meta = new Date(anio, v.mes - 1, v.dia, v.hora, v.minuto);
      var finDelDia = new Date(anio, v.mes - 1, v.dia + 1);
      dia = ahora >= meta && ahora < finDelDia;
      capa.classList.toggle('es-hoy', dia);
      var texto;
      if (dia) {
        antes.textContent = '¡Llegó el día!';
        titulo.textContent = '¡Feliz cumpleaños, ' + v.apodo + '!';
        numeros.hidden = true;
        texto = v.nombre + ' cumple ' + (anio - v.anio) + ' años. Nació el ' + v.dia + ' de ' +
          MESES[v.mes - 1] + ' de ' + v.anio + ' a las ' + hora + ' de la madrugada.';
      } else {
        if (ahora >= meta) meta = new Date(++anio, v.mes - 1, v.dia, v.hora, v.minuto);
        var ms = meta - ahora, s = Math.floor(ms / 1000);
        antes.textContent = 'Cuenta regresiva oficial';
        titulo.textContent = 'Cumpleaños de ' + v.apodo;
        numeros.hidden = false;
        celdas.dias.textContent = Math.floor(s / 86400);
        celdas.horas.textContent = cifras(Math.floor(s / 3600) % 24, 2);
        celdas.minutos.textContent = cifras(Math.floor(s / 60) % 60, 2);
        celdas.segundos.textContent = cifras(s % 60, 2);
        celdas.ms.textContent = cifras(ms % 1000, 3);
        texto = v.nombre + ' cumple ' + (anio - v.anio) + ' años el ' + DIAS[meta.getDay()] + ' ' +
          v.dia + ' de ' + MESES[v.mes - 1] + ' de ' + anio + ', a las ' + hora + ' de la madrugada.';
      }
      if (texto !== ultimoTexto) detalle.textContent = ultimoTexto = texto;

      ctx.clearRect(0, 0, ancho, alto);
      if (!tranquilo) {
        papeles.forEach(function (p, n) {
          p.y += p.vy; p.x += p.vx + Math.sin((t / 600) + n) * .6; p.giro += p.vg;
          if (p.y > alto + 20) papeles[n] = papel(true);
          ctx.save(); ctx.translate(p.x, p.y); ctx.rotate(p.giro);
          ctx.fillStyle = p.color; ctx.fillRect(-p.t / 2, -p.t / 4, p.t, p.t / 2);
          ctx.restore();
        });
        if (dia && t > proximo) { explotar(); proximo = t + 500 + Math.random() * 700; }
        chispas = chispas.filter(function (c) { return c.vida > 0; });
        chispas.forEach(function (c) {
          c.x += c.vx; c.y += c.vy; c.vy += .05; c.vx *= .985; c.vida -= .012;
          ctx.globalAlpha = Math.max(c.vida, 0);
          ctx.fillStyle = c.color; ctx.beginPath(); ctx.arc(c.x, c.y, 2.4, 0, Math.PI * 2); ctx.fill();
        });
        ctx.globalAlpha = 1;
      }
      requestAnimationFrame(cuadro);
    }
    requestAnimationFrame(cuadro);
  }

  // lo escrito se compara con el codigo; con el codigo completo aparece la cuenta regresiva
  var escrito = '', listo = false;
  function tecla(t) {
    if (listo) return;
    escrito = t.toLowerCase().slice(-CODIGO.length);
    if (escrito === CODIGO) { listo = true; campo.value = ''; campo.blur(); mostrar(NACHETE); }
  }
  document.addEventListener('keydown', function (e) {
    if (e.target === campo || e.ctrlKey || e.metaKey || e.altKey) return;
    if (e.key.length === 1) tecla(escrito + e.key);
  });
  campo.addEventListener('input', function () { tecla(campo.value); });

  var h1 = document.querySelector('h1'), toques = 0, reinicio;
  if (h1) h1.addEventListener('click', function () {
    clearTimeout(reinicio);
    reinicio = setTimeout(function () { toques = 0; }, 1500);
    if (++toques >= 5) { toques = 0; campo.focus(); }
  });
});
