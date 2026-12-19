package plantilla;
# Plantilla comun (cabecera, menu, pie) y lista de paginas del sitio.
use strict;
use warnings;
use utf8;
use Exporter 'import';
use Digest::MD5 qw(md5_hex);
use FindBin;
use Unicode::Normalize qw(NFD);
our @EXPORT_OK = qw(pagina rutas_paginas fotos_tarjetas);

my $NOMBRE  = 'Quinta Compañía de Bomberos de Talcahuano';

# Huella del contenido de CSS y JS: cambia la URL cuando cambia el archivo, para que
# el navegador no use una version vieja guardada en cache (ver _headers).
sub huella {
    open my $fh, '<:raw', "$FindBin::Bin/../$_[0]" or return '';
    local $/;
    return '?v=' . substr(md5_hex(<$fh>), 0, 8);
}
my $V_CSS = huella('assets/css/estilos.css');
my $V_JS  = huella('assets/js/menu.js');
my $V_CAL = huella('assets/js/calendario.js');
my $V_PRIV = huella('assets/js/privados.js');
my $V_ICO = huella('favicon.ico');

# Direccion publica del sitio (enlaces canonicos, Open Graph y sitemap)
our $SITIO = 'https://funfte.cl/';

# Datos publicos de la compania: el pie y los datos estructurados para Google los usan
my $FUNDACION = '1908-01-29';
my $CORREO    = 'correo@funfte.cl';
my %DIRECCION = (calle => 'Río Maule 5383, Villa Independencia', comuna => 'Talcahuano',
                 region => 'Región del Biobío', pais => 'CL');
my @COORDENADAS = (-36.763267, -73.092603);   # las mismas del mapa de Contacto
my @REDES = (['Instagram', 'https://www.instagram.com/funftetalcahuano/'],
             ['Facebook',  'https://www.facebook.com/funfte']);

# Texto para buscadores y para la vista previa al compartir un enlace (WhatsApp,
# Facebook). Las paginas sin descripcion propia usan $DESCRIPCION.
my $DESCRIPCION = 'Quinta Compañía de Bomberos «Bomba Chile» de Talcahuano, fundada en 1908. Fünfte Deutsche Feuerwehrkompanie Talcahuano.';
my %DESCRIPCIONES = (
    inicio        => 'Sitio oficial de la Quinta Compañía de Bomberos «Bomba Chile» de Talcahuano, fundada el 29 de enero de 1908. Especialidad en agua y rescate técnico.',
    laquinta      => 'Quiénes somos: la Quinta Compañía «Bomba Chile» del Cuerpo de Bomberos de Talcahuano, fundada en 1908 por inmigrantes alemanes.',
    historia      => 'La historia de la Quinta Compañía de Bomberos de Talcahuano en una línea de tiempo, desde su fundación en 1908 por la colonia alemana del puerto hasta hoy.',
    cuartel       => 'Los cuarteles de la Quinta: el primero en el Cuartel Central de Avenida Colón (1908–2001) y el actual en Villa Independencia, acceso sur de Talcahuano.',
    brigada       => 'La Brigada de Cadetes «Comandante Juan Guillermo Sosa Severino», fundada en 1994 para formar a las futuras generaciones de voluntarios de la Quinta.',
    cbt           => 'El Cuerpo de Bomberos de Talcahuano y sus diez compañías: nombres, fundación, especialidad y sector de cada una.',
    confederacion => 'La Confederación de Compañías Chileno-Alemanas de Bomberos: directorio y las compañías confederadas de todo Chile.',
    dotacion      => 'Nómina de voluntarios insignes, honorarios y activos de la Quinta Compañía de Bomberos de Talcahuano.',
    oficialidad   => 'Oficialidad 2026–2027 de la Quinta Compañía de Bomberos de Talcahuano: oficialidad administrativa y ejecutiva, comisiones y oficiales generales del Cuerpo.',
    acceso        => 'Acceso Quintino: intranet y plataformas internas para voluntarios de la Quinta Compañía de Bomberos de Talcahuano.',
    material      => 'Material mayor de la Quinta: unidades B-5, RX-5 y MX-5 en servicio, además de sus vehículos históricos.',
    insignias     => 'Las insignias de la Quinta desde 1908: sus escudos, emblemas conmemorativos y logos de transición.',
    emergencias   => 'Emergencias memorables de la Quinta Compañía de Bomberos de Talcahuano: los terremotos de 1939, 1960 y 2010, el incendio de San Vicente, los incendios forestales de 2017 y el tornado de 2019.',
    fundadores    => 'La fundación de la Quinta Compañía de Bomberos de Talcahuano el 29 de enero de 1908 y los alemanes y descendientes de alemanes que la fundaron.',
    oficialidadhist => 'Oficialidad histórica de la Quinta Compañía de Bomberos de Talcahuano: Director, Secretario, Tesorero, Capitán, Tenientes y Ayudante de cada año desde la fundación en 1908.',
    historicos    => 'Quintinos históricos: voluntarios de otras épocas que dejaron huella en la historia de la Quinta Compañía de Bomberos de Talcahuano.',
    estandarte    => 'El Estandarte de Fundación de la Quinta, en servicio desde 1911, y el estandarte «Fundadores», que lo reemplazó el 6 de septiembre de 2025.',
    recuerdos     => 'Documentos y objetos que guardan la historia de la Quinta Compañía de Bomberos de Talcahuano.',
    bx5           => 'Unidad BX-5: Iveco Magirus FF150E30W 4x4 de 2012, unidad mixta de incendio y rescate de la Quinta Compañía de Talcahuano.',
    b5            => 'Unidad B-5: Iveco Magirus FF160E30 de 2017, unidad de control de incendios de la Quinta Compañía de Talcahuano.',
    mx5           => 'Unidad MX-5: Scania-Ziegler/Cela TLF 40/12 + ALP 330X de 2025, Scania P410. Plataforma aérea para rescate de difícil acceso y control de incendios en edificios.',
    rx5           => 'Unidad RX-5: MAN-Magirus LF 30/20 de 2024, sobre chasis MAN TGM 18.320. Rescate técnico pesado y control de incendios.',
    harbor        => 'Unidad Mauricio II / Harbor 28: embarcación de rescate medioambiental para descontaminación de aguas de la Quinta Compañía de Talcahuano.',
    gallo         => 'Gallo porta mangueras, 1908: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    beduwe        => 'Bomba a vapor Usines Beduwé «Bomba Chile», 1911: fotografías del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    hansa         => 'Autobomba Hansa Lloyd con bomba Flanders, 1927: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    ford          => 'Autobomba Ford con bomba Champion, 1941: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    magirus       => 'Magirus Deutz con escalera mecánica, 1954: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    berliet       => 'Berliet-Camiva «Lili Marlen», 1973: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    s170          => 'Renault Camiva S-170 «Panzer», 1990: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    b110          => 'Renault Camiva B-110 «Lustrín», 1994: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    s150          => 'Renault Camiva S-150 «El Guayo», 1999: fotografía del material mayor histórico de la Quinta Compañía de Bomberos de Talcahuano.',
    capacitaciones => 'Capacitación y perfeccionamiento continuo en la Quinta Compañía de Bomberos de Talcahuano: Bombero I y II (NFPA 1001), PHTLS y formación internacional de sus voluntarios.',
    cooperador    => 'Hazte socio cooperador de la Quinta Compañía de Bomberos de Talcahuano: con tu aporte mensual ayudas a mantener sus máquinas, equipos y capacitación.',
    holmatro      => 'Holmatro Rescue Xperience Talcahuano 2027: jornada internacional de rescate técnico del 15 al 17 de enero de 2027. Concurso por un cupo y bases oficiales.',
    contacto      => 'Contacto de la Quinta Compañía de Bomberos de Talcahuano: Río Maule 5383, Villa Independencia. Correo, formulario de contacto y mapa.',
    error404      => 'La página que buscas no existe o cambió de dirección.',
);

# clave => ruta, titulo, seccion del menu.
# El contenido de cada pagina esta en herramientas/contenido/<clave>.html; portada
# y acceso quintino tienen su contenido en este archivo.
sub rutas_paginas {
    my %p = (
        inicio        => ['',                          'Inicio',              ''],
        laquinta      => ['la-quinta/',                'La Quinta',           'La Quinta'],
        historia      => ['historia/',                 'Historia',            'La Quinta'],
        emergencias   => ['historia/emergencias/',     'Emergencias',         'La Quinta'],
        fundadores    => ['historia/fundadores/',      'Fundadores',          'La Quinta'],
        historicos    => ['historia/voluntarios-historicos/', 'Voluntarios históricos', 'La Quinta'],
        estandarte    => ['historia/estandarte/',      'Estandarte',          'La Quinta'],
        recuerdos     => ['historia/recuerdos/',       'Recuerdos',           'La Quinta'],
        cuartel       => ['cuartel/',                  'Nuestros cuarteles',  'La Quinta'],
        brigada       => ['brigada-juvenil/',          'Brigada Juvenil',     'La Quinta'],
        cbt           => ['cuerpo-de-bomberos/',        'Cuerpo de Bomberos',  'La Quinta'],
        confederacion => ['confederacion/',            'Confederación',       'La Quinta'],
        oficialidad   => ['oficialidad/',              'Oficialidad',         'Voluntarios'],
        dotacion      => ['dotacion/',                 'Lista de compañía',   'Voluntarios'],
        # Paginas fuera del menu: solo se llega a ellas desde el enlace ARCHIVO del pie. Las de
        # seccion Archivo estan retiradas; las de Desarrollo estan en preparacion.
        archivo       => ['archivo/',                  'Archivo',             ''],
        trabajo       => ['archivo/nuestro-trabajo/',  'Nuestro Trabajo',     'Archivo'],
        capacitacion  => ['archivo/capacitacion/',     'Capacitación',        'Archivo'],
        guardia       => ['archivo/guardia-nocturna/', 'Guardia Nocturna',    'Archivo'],
        redes         => ['archivo/redes-sociales/',   'Redes Sociales',      'Archivo'],
        directorio    => ['archivo/directorio/',       'Directorio',          'Archivo'],
        socios        => ['archivo/socios-colaboradores/', 'Socios Colaboradores', 'Archivo'],
        fotos         => ['archivo/dotacion-con-fotos/', 'Dotación con fotos',  'Desarrollo'],
        oficialidadhist => ['historia/oficialidad-historica/', 'Oficialidad histórica', 'La Quinta'],
        capacitaciones => ['archivo/capacitaciones/',  'Capacitación y perfeccionamiento continuo', 'Desarrollo'],
        compresor     => ['archivo/compresor/',        'Simulador de compresor', 'Desarrollo'],
        historiaant   => ['archivo/historia-anterior/', 'Historia anterior', 'Archivo'],
        acceso        => ['acceso-quintino/',          'Acceso Quintino',     ''],
        calendario    => ['acceso-quintino/calendario/', 'Calendario de actividades', 'Acceso Quintino'],
        enviado       => ['contacto/gracias/',          '¡Mensaje enviado!',  ''],
        material      => ['material-mayor/',           'Material Mayor',      'La Quinta'],
        insignias     => ['insignias/',                'Insignias',           'La Quinta'],
        bx5           => ['material-mayor/bx-5/',      'Unidad BX-5',         'La Quinta'],
        b5            => ['material-mayor/b-5/',       'Unidad B-5',          'La Quinta'],
        mx5           => ['material-mayor/mx-5/',      'Unidad MX-5',         'La Quinta'],
        rx5           => ['material-mayor/rx-5/',      'Unidad RX-5',         'La Quinta'],
        harbor        => ['material-mayor/harbor-28/', 'Unidad Mauricio II / Harbor 28', 'La Quinta'],
        gallo         => ['material-mayor/gallo-1908/', 'Gallo porta mangueras, 1908', 'La Quinta'],
        beduwe        => ['material-mayor/usines-beduwe-1911/', 'Bomba a vapor Usines Beduwé «Bomba Chile», 1911', 'La Quinta'],
        hansa         => ['material-mayor/hansa-lloyd-1927/', 'Autobomba Hansa Lloyd, 1927', 'La Quinta'],
        ford          => ['material-mayor/ford-champion-1941/', 'Autobomba Ford, 1941', 'La Quinta'],
        magirus       => ['material-mayor/magirus-deutz-1954/', 'Magirus Deutz con escalera mecánica, 1954', 'La Quinta'],
        berliet       => ['material-mayor/berliet-camiva-1973/', 'Berliet-Camiva «Lili Marlen», 1973', 'La Quinta'],
        s170          => ['material-mayor/renault-camiva-s-170-1990/', 'Renault Camiva S-170 «Panzer», 1990', 'La Quinta'],
        b110          => ['material-mayor/renault-camiva-b-110-1994/', 'Renault Camiva B-110 «Lustrín», 1994', 'La Quinta'],
        s150          => ['material-mayor/renault-camiva-s-150-1999/', 'Renault Camiva S-150 «El Guayo», 1999', 'La Quinta'],
        cooperador    => ['socio-cooperador/',         'Hazte socio cooperador', ''],
        holmatro      => ['holmatro-rescue-xperience/', 'Holmatro Rescue Xperience Talcahuano 2027', ''],
        contacto      => ['contacto/',                 'Contacto',            'Contacto'],
    );
    # una ficha por cada quintino historico (ver quintinos())
    $p{$_->{clave}} = ["historia/voluntarios-historicos/$_->{archivo}/", $_->{nombre}, 'La Quinta'] for quintinos();
    my %q = map { $_->{clave} => $_ } quintinos();
    return map { $_ => { ruta => $p{$_}[0], titulo => $p{$_}[1], seccion => $p{$_}[2],
                         descripcion => $DESCRIPCIONES{$_} // ($q{$_} ? descripcion_quintino($q{$_}) : $DESCRIPCION) } } keys %p;
}

# Nombre de archivo o carpeta desde un nombre: minusculas, sin tildes y con guiones
sub nombre_archivo {
    (my $s = lc NFD($_[0])) =~ s/\p{Mn}//g;
    $s =~ s/[^a-z0-9]+/-/g;
    $s =~ s/^-|-$//g;
    return $s;
}

# Quintinos historicos: cada <li> de la lista de historicos.html (foto, <h3> con el nombre y
# <p> con la reseña) es una tarjeta en esa pagina y una ficha propia en
# historia/voluntarios-historicos/<nombre>/. Las fotos del carrusel «Fotografías» cuyo
# data-nota nombra al quintino (nombre completo o sus dos primeras palabras) van tambien a
# su ficha.
my @QUINTINOS;
sub quintinos {
    return @QUINTINOS if @QUINTINOS;
    my $html = leer_contenido('historicos');
    my ($lista) = $html =~ m{<ul class="proceres[^"]*">(.*?)</ul>}s;
    my @fotos = $html =~ m{<div class="carrusel-pista">(.*?)</div>}s ? ($1 =~ /(<img\b[^>]*>)/g) : ();
    while (($lista // '') =~ m{<li>(.*?)</li>}sg) {
        my $li = $1;
        my ($foto) = $li =~ /(<img\b[^>]*>)/;
        my ($nombre) = $li =~ m{<h3>(.*?)</h3>};
        my ($texto) = $li =~ m{</h3>\s*(.*?)\s*$}s;
        my $corto = join ' ', (split ' ', $nombre)[0, 1];
        push @QUINTINOS, { clave => 'q-' . nombre_archivo($nombre), archivo => nombre_archivo($nombre), nombre => $nombre,
                           foto => $foto, texto => $texto // '',
                           fotos => [grep { /data-nota="([^"]*)"/ && ($1 =~ /\Q$nombre\E/ || $1 =~ /\Q$corto\E/) } @fotos] };
    }
    return @QUINTINOS;
}
my %QUINTINO = map { $_->{clave} => $_ } quintinos();

# Descripcion para buscadores y al compartir: el nombre y el comienzo de la reseña
sub descripcion_quintino {
    my ($q) = @_;
    (my $t = $q->{texto}) =~ s/<[^>]+>//g;
    $t = "$q->{nombre}, quintino histórico de la Quinta Compañía de Bomberos de Talcahuano." . ($t ? " $t" : '');
    $t =~ s/^(.{0,155})\s.*$/$1/s and $t =~ s/[\s.,;:]+$// and $t .= "…" if length $t > 160;
    return $t;
}

my $WEBMAIL = 'https://mail.google.com/a/funfte.cl/';
my $COOPERADORES = 'https://5thno.cooperadores.cl/enrolamiento';
my $SOAP    = 'https://soapbomberos.cl/donacion/5-cia-talcahuano';
my $ANB     = 'https://www.anb.cl';

# Pagina "Acceso Quintino": [titulo, detalle, enlace, icono] (sin enlace = pronto).
# @ACCESOS son las plataformas internas; @SITIOS, sitios institucionales de interes.
my @ACCESOS = (
    ['Webmail',                          'Correo electrónico institucional @funfte.cl mediante la plataforma de Google.', $WEBMAIL, 'correo'],
    ['SISPAR',                           'Plataforma de registro y control: administración y gestión interna de bomberos.', 'https://sispar.sisparnovenacbt.com/login.php', 'sisab'],
    ['Registro Nacional de Bomberos',    'Acceso RNB a los sistemas de la Junta Nacional de Bomberos.', 'https://www.bomberos.cl/sist/escritorio_virtual/', 'documento'],
    ['Central CBT',                      'Despachos de la Central de Alarmas del Cuerpo de Bomberos de Talcahuano, en su cuenta de X.', 'https://x.com/central_cbt', 'llama'],
    ['Estadísticas de voluntarios (SIB)', 'Sistema de Información Bomberil de Bomberos de Chile: voluntarios por región y cuerpo, género, edad y años de servicio.', 'https://app.bomberos.cl/sib/', 'grafico'],
    ['Calendario de actividades',        'Aniversarios y actividades de cada año, con filtros y vista de lista, para mostrar en pantalla completa en el cuartel.', 'acceso-quintino/calendario/', 'calendario'],
);
my @SITIOS = (
    ['Cuerpo de Bomberos de Talcahuano', 'Sitio oficial del Cuerpo de Bomberos de Talcahuano.', 'https://cbt.cl', 'web'],
    ['Bomberos de Chile',                'Sitio de la Junta Nacional de Cuerpos de Bomberos de Chile.', 'https://www.bomberos.cl', 'web'],
);

# Material Mayor: datos de cada unidad para su tarjeta y su ficha (grilla_maquinas y
# ficha_unidad). La foto principal, el resumen y el carrusel salen de su archivo de contenido.
# grupo 'servicio' o 'historica', en el orden en que se muestran (las historicas por año);
# apodo y tipo pueden ir vacios.
my @UNIDADES = (
    { clave => 'b5',      grupo => 'servicio',  nombre => 'B-5',            tipo => 'Incendio',
      datos => [Marca => 'Iveco Magirus', Modelo => 'FF160E30', 'Año' => 2017, 'Tracción' => '4×4', 'Carrocería' => 'TLF 30/40', Motor => '300 HP', 'Transmisión' => 'ZF 6 velocidades', Bomba => 'Magirus MPH 230', Estanque => '3.000 litros', Espuma => '200 litros', Cabina => '1+9'] },
    { clave => 'rx5',     grupo => 'servicio',  nombre => 'RX-5',           tipo => 'Rescate pesado',
      datos => [Marca => 'MAN-Magirus', Modelo => 'TGM 18.320', 'Año' => 2024, 'Carrocería' => 'LF 30/20'] },
    { clave => 'mx5',     grupo => 'servicio',  nombre => 'MX-5',           tipo => 'Plataforma aérea',
      datos => [Marca => 'Scania', Modelo => 'P410', 'Año' => 2025, 'Carrocería' => 'Ziegler/Cela TLF 40/12 + ALP 330X'] },
    { clave => 'gallo',   grupo => 'historica', nombre => 'Gallo',          tipo => 'Carrete porta mangueras',
      datos => ['Año' => 1908] },
    { clave => 'beduwe',  grupo => 'historica', nombre => 'Usines Beduwé',  tipo => 'Bomba a vapor', apodo => 'Bomba Chile',
      datos => [Marca => 'Usines Beduwé', 'Año' => 1911] },
    { clave => 'hansa',   grupo => 'historica', nombre => 'Hansa Lloyd',    tipo => 'Autobomba',
      datos => [Marca => 'Hansa Lloyd', 'Año' => 1927, Bomba => 'Flanders'] },
    { clave => 'ford',    grupo => 'historica', nombre => 'Ford',           tipo => 'Autobomba',
      datos => [Marca => 'Ford', 'Año' => 1941, Bomba => 'Champion'] },
    { clave => 'magirus', grupo => 'historica', nombre => 'Magirus Deutz',  tipo => 'Escalera mecánica',
      datos => [Marca => 'Magirus Deutz', 'Año' => 1954] },
    { clave => 'berliet', grupo => 'historica', nombre => 'Berliet-Camiva', tipo => '', apodo => 'Lili Marlen',
      datos => [Marca => 'Berliet-Camiva', 'Año' => 1973] },
    { clave => 's170',    grupo => 'historica', nombre => 'S-170',          tipo => '', apodo => 'Panzer',
      datos => [Marca => 'Renault Camiva', Modelo => 'S-170', 'Año' => 1990] },
    { clave => 'b110',    grupo => 'historica', nombre => 'B-110',          tipo => 'Rescate', apodo => 'Lustrín',
      datos => [Marca => 'Renault Camiva', Modelo => 'B-110', 'Año' => 1994] },
    { clave => 's150',    grupo => 'historica', nombre => 'S-150',          tipo => '', apodo => 'El Guayo',
      datos => [Marca => 'Renault Camiva', Modelo => 'S-150', 'Año' => 1999] },
    { clave => 'harbor',  grupo => 'historica', nombre => 'Harbor 28',      tipo => 'Rescate medioambiental', apodo => 'Mauricio II',
      datos => [Marca => 'Astilleros Marco', Modelo => 'Harbor 28', 'Año' => 2001] },
    { clave => 'bx5',     grupo => 'historica', nombre => 'BX-5',           tipo => 'Incendio y rescate', apodo => 'Kaiser',
      datos => [Marca => 'Iveco Magirus', Modelo => 'FF150E30W', 'Año' => 2012, 'Tracción' => '4×4', 'Carrocería' => 'HLF 30/25', Motor => '299 HP', Estanque => '2.500 litros', Cabina => '1+8'] },
);
my %UNIDAD = map { $_->{clave} => $_ } @UNIDADES;

# Menu lateral de Historia: sale a la izquierda en cada una de estas paginas, para pasar de una a otra
my @HISTORIA = (['Línea de tiempo', 'historia'], ['Emergencias', 'emergencias'], ['Fundadores', 'fundadores'], ['Quintinos históricos', 'historicos'], ['Oficialidad histórica', 'oficialidadhist'],
                ['Estandarte', 'estandarte'], ['Insignias', 'insignias'], ['Recuerdos', 'recuerdos']);

my @MENU = (
    ['Inicio', ''],
    ['La Quinta', 'la-quinta/', [['Historia','historia/','historia-formacion-estandarte-1911.jpg'], ['Cuartel','cuartel/','cuartel-recreacion.jpg'], ['Material Mayor','material-mayor/','material-mayor-unidades.jpg'], ['Brigada Juvenil','brigada-juvenil/'], ['Cuerpo de Bomberos','cuerpo-de-bomberos/'], ['Confederación','confederacion/']]],
    ['Voluntarios', 'dotacion/', [['Oficialidad','oficialidad/'], ['Lista de compañía','dotacion/']]],
    ['Contacto', 'contacto/'],
);

my %ICONOS = (
    redes    => 'M18 16a3 3 0 0 0-2.4 1.2l-6.7-3.4a3 3 0 0 0 0-1.6l6.7-3.4A3 3 0 1 0 15 7l-6.7 3.4a3 3 0 1 0 0 3.2L15 17a3 3 0 1 0 3-1z',
    sisab    => 'M12 2 4 5v6c0 5 3.4 9.7 8 11 4.6-1.3 8-6 8-11V5l-8-3zm-1 14-4-4 1.4-1.4L11 13.2l4.6-4.6L17 10l-6 6z',
    correo   => 'M3 5h18v14H3V5zm2 2v.5l7 4.5 7-4.5V7H5zm14 2.9-7 4.5-7-4.5V17h14V9.9z',
    libro    => 'M5 3h11a3 3 0 0 1 3 3v15H7a2 2 0 0 1-2-2V3zm2 14v2h10v-2H7zm0-12v10h10V6a1 1 0 0 0-1-1H7z',
    corazon  => 'M12 21s-7.5-4.6-9.5-9.3C1.2 8.6 3.2 5 6.7 5c2 0 3.4 1 4.3 2.4h2C13.9 6 15.3 5 17.3 5c3.5 0 5.5 3.6 4.2 6.7C19.5 16.4 12 21 12 21z',
    auto     => 'M18.9 6c-.2-.6-.8-1-1.4-1h-11c-.7 0-1.2.4-1.4 1L3 12v8c0 .6.4 1 1 1h1c.6 0 1-.4 1-1v-1h12v1c0 .6.4 1 1 1h1c.6 0 1-.4 1-1v-8l-2.1-6zM6.5 16c-.8 0-1.5-.7-1.5-1.5S5.7 13 6.5 13s1.5.7 1.5 1.5S7.3 16 6.5 16zm11 0c-.8 0-1.5-.7-1.5-1.5s.7-1.5 1.5-1.5 1.5.7 1.5 1.5-.7 1.5-1.5 1.5zM5 11l1.5-4.5h11L19 11H5z',
    birrete  => 'M12 3 1 9l11 6 9-4.9V17h2V9L12 3zM5 13.2V17c0 1.7 3.1 3 7 3s7-1.3 7-3v-3.8l-7 3.8-7-3.8z',
    convoca  => 'M7 2h2v2h6V2h2v2h3v18H4V4h3V2zm-1 8v10h12V10H6zm2 2h3v3H8v-3z',
    documento=> 'M6 2h8l6 6v14H6V2zm7 1.5V9h5.5L13 3.5zM8 12v2h8v-2H8zm0 4v2h8v-2H8z',
    web      => 'M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20zm6.9 6h-3a15 15 0 0 0-1.3-3.9A8 8 0 0 1 18.9 8zM12 4c.8 1.1 1.5 2.5 1.9 4h-3.8c.4-1.5 1.1-2.9 1.9-4zM4.3 14a8 8 0 0 1 0-4h3.4a16 16 0 0 0 0 4H4.3zm.8 2h3a15 15 0 0 0 1.3 3.9A8 8 0 0 1 5.1 16zm3-8h-3a8 8 0 0 1 4.3-3.9C8.7 5.3 8.3 6.6 8.1 8zM12 20c-.8-1.1-1.5-2.5-1.9-4h3.8c-.4 1.5-1.1 2.9-1.9 4zm2.3-6H9.7a14 14 0 0 1 0-4h4.6a14 14 0 0 1 0 4zm.3 5.9a15 15 0 0 0 1.3-3.9h3a8 8 0 0 1-4.3 3.9zM16.3 14a16 16 0 0 0 0-4h3.4a8 8 0 0 1 0 4h-3.4z',
    torta    => 'M12 2c1 1.3 1.5 2.3 1.5 3a1.5 1.5 0 0 1-3 0c0-.7.5-1.7 1.5-3zm-1 5h2v3h5a2 2 0 0 1 2 2v2.5c-1 0-1.5-.8-2.5-.8s-1.5.8-2.5.8-1.5-.8-2.5-.8-1.5.8-2.5.8-1.5-.8-2.5-.8-1.5.8-2.5.8V12a2 2 0 0 1 2-2h5V7zm-7 9c1 0 1.5-.8 2.5-.8s1.5.8 2.5.8 1.5-.8 2.5-.8 1.5.8 2.5.8 1.5-.8 2.5-.8 1.5.8 2.5.8V22H4v-6z',
    candado  =>'M12 2a5 5 0 0 1 5 5v3h2v12H5V10h2V7a5 5 0 0 1 5-5zm0 2a3 3 0 0 0-3 3v3h6V7a3 3 0 0 0-3-3zm0 9a2 2 0 0 0-1 3.7V19h2v-2.3A2 2 0 0 0 12 13z',
    grupo    => 'M16 11a3 3 0 1 0 0-6 3 3 0 0 0 0 6zm-8 0a3 3 0 1 0 0-6 3 3 0 0 0 0 6zm0 2c-2.3 0-7 1.2-7 3.5V19h14v-2.5C15 14.2 10.3 13 8 13zm8 0-1 .1c1.2.8 2 2 2 3.4V19h6v-2.5c0-2.3-4.7-3.5-7-3.5z',
    grafico  => 'M4 20h16v1.5H4zM5 10h3v9H5zM10.5 5h3v14h-3zM16 13h3v6h-3z',
    calendario => 'M19 4h-1V2h-2v2H8V2H6v2H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2zm0 16H5V10h14v10zM7 12h2v2H7v-2zm4 0h2v2h-2v-2zm4 0h2v2h-2v-2zm-8 4h2v2H7v-2zm4 0h2v2h-2v-2z',
    llama    => 'M12 12.9l-2.1 2.1a2.9 2.9 0 0 0-.9 2.1C9 18.7 10.3 20 12 20s3-1.3 3-2.9c0-.8-.3-1.5-.9-2.1L12 12.9zM16 6l-.4.6C14.4 8 12 7.2 12 5.3V2S4 6 4 13c0 2.9 1.6 5.5 3.9 6.9a4.9 4.9 0 0 1 .6-6.3l3.5-3.5 3.5 3.5a4.9 4.9 0 0 1 .6 6.3c1.9-1.2 3.3-3.1 3.7-5.3.7-3.5-1-6.8-3.8-8.6z',
    camion   => 'M1 4.5h14v1H1zM1 7h14v1H1zM2 5.5h1V7H2zM5.5 5.5h1V7h-1zM9 5.5h1V7H9zM12.5 5.5h1V7h-1zM16.5 7h2v1.5h-2zM1 9h14v8H1zM15 9h4l3.5 4.5V17H15zM16.3 10.2v3.3h4.4l-2.4-3.3zM2.5 18a2.5 2.5 0 1 1 5 0a2.5 2.5 0 1 1-5 0zM4.2 18a.8.8 0 1 0 1.6 0a.8.8 0 1 0-1.6 0zM15.5 18a2.5 2.5 0 1 1 5 0a2.5 2.5 0 1 1-5 0zM17.2 18a.8.8 0 1 0 1.6 0a.8.8 0 1 0-1.6 0zM3 8h1v1H3zM12 8h1v1h-1z',
);

sub icono { qq(<svg viewBox="0 0 24 24" aria-hidden="true"><path d="$ICONOS{$_[0]}"/></svg>) }

sub externo { $_[0] =~ /^https?:/ }

sub enlace {
    my ($p, $ruta) = @_;
    return externo($ruta)        ? qq(href="$ruta" target="_blank" rel="noopener")
         : $ruta =~ /^mailto:/   ? qq(href="$ruta")
         :                         qq(href="$p$ruta");
}

# Tarjeta con icono; sin enlace muestra "Pronto"
sub tarjeta {
    my ($p, $icono, $titulo, $texto, $href, $boton) = @_;
    my $pie = $href ? '<a class="boton" ' . enlace($p, $href) . ">$boton</a>" : '<span class="pronto">Pronto</span>';
    return qq(<article class="tarjeta">) . icono($icono) . qq(<h3>$titulo</h3><p>$texto</p>$pie</article>\n);
}

sub menu {
    my ($p, $actual, $seccion) = @_;
    my $h = '';
    my $n = 0;
    for my $m (@MENU) {
        my ($texto, $ruta, $sub) = @$m;
        my $activo = ($texto eq $seccion || ($ruta eq '' && $actual eq '')) ? ' class="activo"' : '';
        my $cur = $ruta eq $actual ? ' aria-current="page"' : '';
        if ($sub) {
            $n++;
            $h .= qq(<li$activo><a ) . enlace($p, $ruta) . qq($cur>$texto</a><button class="abrir-sub" aria-expanded="false" aria-controls="sub$n" aria-label="Ver submenú de $texto"></button>\n<ul class="submenu" id="sub$n">\n);
            for my $s (@$sub) {
                my $c = $s->[1] eq $actual ? ' aria-current="page"' : '';
                $h .= qq(<li><a ) . enlace($p, $s->[1]) . qq($c>$s->[0]</a></li>\n);
            }
            $h .= "</ul></li>\n";
        } else {
            $h .= qq(<li$activo><a ) . enlace($p, $ruta) . qq($cur>$texto</a></li>\n);
        }
    }
    return $h;
}

sub acceso_personal {
    my ($p) = @_;
    # La intranet aun no existe: un espacio reservado sin formulario (nada de campos de RUT o
    # contraseña que no funcionan). Cuando exista, aqui va el enlace a su ingreso.
    my $h = qq(<section class="wrap bloque">
<div class="intranet">
<div class="intranet-texto">
) . icono('candado') . qq(
<h2>Intranet Quintina</h2>
<p class="aviso">Próximamente</p>
</div>
<div class="intranet-pronto">
<p>Aquí estará el ingreso a la intranet de la compañía, con usuario para cada voluntario.</p>
<p>Mientras tanto, usa los accesos de abajo.</p>
</div>
</div>
</section>
<section class="wrap bloque">
<h2 class="titulo-seccion">Accesos administrativos</h2>
<div class="grilla-tarjetas">
);
    $h .= tarjeta($p, $_->[3], $_->[0], $_->[1], $_->[2], 'Ingresar') for @ACCESOS;
    $h .= qq(</div>\n</section>\n<section class="wrap bloque">\n<h2 class="titulo-seccion">Academia Nacional de Bomberos</h2>\n<div class="grilla-tarjetas">\n) . tarjetas_anb($p);
    $h .= qq(</div>\n</section>\n<section class="wrap bloque">\n<h2 class="titulo-seccion">Sitios de interés</h2>\n<div class="grilla-tarjetas tres">\n);
    $h .= tarjeta($p, $_->[3], $_->[0], $_->[1], $_->[2], 'Visitar') for @SITIOS;
    # Origen del emblema del boton Acceso Quintino (Feuerwehr-Signet, marca del DFV)
    return $h . qq(</div>\n<p class="credito-emblema">El botón Acceso Quintino usa el <a href="https://www.feuerwehrverband.de/service/feuerwehr-signet/" target="_blank" rel="noopener">Feuerwehr-Signet</a> del Deutscher Feuerwehrverband (Bernd Rösel, 1973).</p>\n</section>);
}

# Aniversarios de las companias del Cuerpo y de la Confederacion, sacados de sus tarjetas
# (h4, «Fundada el ...» y escudo). La portada los incluye y menu.js muestra el saludo del dia.
my %MESES = (enero => 1, febrero => 2, marzo => 3, abril => 4, mayo => 5, junio => 6, julio => 7,
             agosto => 8, septiembre => 9, octubre => 10, noviembre => 11, diciembre => 12);
sub lista_aniversarios {
    my ($p) = @_;
    my (@lista, %visto);
    for my $archivo ('cbt', 'confederacion') {
        open my $fh, '<:utf8', "$FindBin::Bin/contenido/$archivo.html" or next;
        local $/;
        my $html = <$fh>;
        while ($html =~ m{<article class="cia"[^>]*>(.*?)</article>}gs) {
            my $t = $1;
            my ($nombre) = $t =~ m{<h4>(.*?)</h4>} or next;
            my ($dia, $mes, $anio) = $t =~ /Fundada el (\d+) de (\w+) de (\d{4})/ or next;
            next if $nombre =~ /«Bomba Chile»/ || $visto{$nombre}++;    # la Quinta: es nuestro propio aniversario
            $nombre =~ s/^(\d+ª) /$1 Compañía /;
            $nombre .= ' de Talcahuano' if $archivo eq 'cbt';
            my ($escudo) = $t =~ m{<img src="\.\./(assets/img/[^"]+)"};
            my ($enlace) = $t =~ m{<a href="(https://www\.instagram\.com/[^"]+)"};
            ($enlace) = $t =~ m{<a href="(https?://[^"]+)"} unless $enlace;
            push @lista, { nombre => $nombre, dia => $dia, mes => $MESES{$mes}, anio => $anio, categoria => $archivo,
                           escudo => $p . ($escudo // 'assets/img/escudo-desconocido.svg'), ($enlace ? (enlace => $enlace) : ()) };
        }
    }
    my @quinta = (1908, 1, 29);
    push @lista, { nombre => 'la Quinta', propia => 1, anio => $quinta[0], mes => $quinta[1], dia => $quinta[2],
                   categoria => 'quinta', escudo => "${p}assets/img/escudo-quinta.png" };
    return [ sort { $a->{mes} <=> $b->{mes} || $a->{dia} <=> $b->{dia} } @lista ];
}
sub aniversarios { json(lista_aniversarios($_[0])) }

# Calendario de actividades (Acceso Quintino): los aniversarios de arriba, la fundacion del
# Cuerpo (la misma de la 1ª Compañia, sacada de cbt.html) y estas actividades de cada año.
# Fecha fija con mes y dia, o el ultimo <dia de la semana> del mes con «ultimo» (0 domingo ...
# 6 sabado). Con «siguiente» la fecha se corre al primer <dia de la semana> desde mes y dia
# (ese mismo dia si ya cae en el). Con «anio» se cuenta como aniversario y muestra los años;
# «nota» sale junto a la fecha. Categorias: quinta, cbt, confederacion u otros (son los filtros
# del calendario).
my @ACTIVIDADES = (
    { nombre => 'Brigada de Cadetes «Comandante Juan Guillermo Sosa Severino»', mes => 11, dia => 26, anio => 1994,
      categoria => 'quinta', escudo => 'assets/img/brigada-juvenil-insignia.png' },
    { nombre => 'Romería de la Quinta', mes => 10, ultimo => 5, categoria => 'quinta', escudo => 'assets/img/escudo-quinta.png' },
    { nombre => 'Día del Bombero', mes => 6, dia => 30, categoria => 'otros', escudo => 'assets/img/bomberos-de-chile.png' },
    { nombre => 'Armada de Chile: Captura de la fragata María Isabel', mes => 10, dia => 28, anio => 1818,
      categoria => 'otros', escudo => 'assets/img/armada-de-chile.png' },
    { nombre => 'Día del Carabinero', mes => 4, dia => 27, anio => 1927, categoria => 'otros', escudo => 'assets/img/carabineros-de-chile.png' },
    { nombre => 'Talcahuano', mes => 11, dia => 5, siguiente => 0, anio => 1764, categoria => 'otros', escudo => 'assets/img/escudo-talcahuano.png',
      nota => 'se celebra el domingo siguiente al 5 de noviembre' },
    { nombre => 'Desafío Bomberos Concepción (CBC)', mes => 10, dia => 15, siguiente => 6, categoria => 'otros', escudo => 'assets/img/desafio-cbc.png',
      nota => 'sábado y domingo, el primer fin de semana desde el 15 de octubre' },
);
sub actividades {
    my ($p) = @_;
    my @lista = @{ lista_aniversarios($p) };
    my ($primera) = grep { $_->{categoria} eq 'cbt' && $_->{nombre} =~ /^1ª / } @lista;
    push @lista, { nombre => 'Cuerpo de Bomberos de Talcahuano', categoria => 'cbt', escudo => "${p}assets/img/cbt-emblema.png",
                   map { $_ => $primera->{$_} } qw(anio mes dia) } if $primera;
    push @lista, map { +{ %$_, escudo => $p . $_->{escudo} } } @ACTIVIDADES;
    return json(\@lista);
}

# Franja de datos bajo la portada. Los numeros se calculan al generar: los años desde
# $FUNDACION, los voluntarios con el mismo total de Dotacion y las maquinas contando las
# unidades en servicio de @UNIDADES.
sub leer_contenido {
    open my $fh, '<:utf8', "$FindBin::Bin/contenido/$_[0].html" or return '';
    local $/;
    return scalar <$fh>;
}

sub datos_portada {
    my ($p) = @_;
    my ($anio, $mes, $dia) = split /-/, $FUNDACION;
    my @hoy = localtime;
    my $anios = $hoy[5] + 1900 - $anio - (($hoy[4] + 1) * 100 + $hoy[3] < $mes * 100 + $dia ? 1 : 0);
    my ($voluntarios) = contar_dotacion(leer_contenido('dotacion'));
    my $maquinas = grep { $_->{grupo} eq 'servicio' } @UNIDADES;
    my @datos = (
        ['calendario', $anios,       'Años de historia',     'historia/'],
        ['grupo',      $voluntarios, 'Voluntarios',          'dotacion/'],
        ['llama',      'Agua y Rescate Técnico', 'Especialidad', 'la-quinta/'],
        ['camion',     $maquinas,    'Máquinas en servicio', 'material-mayor/'],
    );
    my $h = qq(<section class="datos-portada" aria-label="La Quinta en cifras">\n<ul class="wrap">\n);
    for (@datos) {
        my ($icono, $valor, $etiqueta, $ruta) = @$_;
        my $clase = $valor =~ /^\d+$/ ? 'numero' : 'texto';
        $h .= qq(<li class="$clase"><a href="$p$ruta">) . icono($icono) . qq(<strong>$valor</strong><span>$etiqueta</span></a></li>\n);
    }
    return $h . qq(</ul>\n</section>\n);
}

sub inicio {
    my ($p) = @_;
    my $aniversarios = aniversarios($p);
    # foto de portada en dos versiones: el celular baja un recorte vertical del centro del grupo
    my ($portada, $portada_celular) = ('portada-compania-2026-escritorio-b.jpg', 'portada-compania-2026-celular-b.jpg');
    my $escudo  = 'aguila-quinta.png';
    return
qq(<section class="portada carrusel-portada" aria-roledescription="carrusel" aria-label="Destacados">
<div class="diapo diapo-evento activa" id="diapo-1" aria-roledescription="diapositiva" aria-label="1 de 2">
<picture class="portada-foto"><source media="(max-width: 600px)" srcset="${p}assets/img/portada-holmatro-celular.jpg"><img src="${p}assets/img/portada-holmatro-escritorio.jpg" alt="" fetchpriority="high"></picture>
<div class="wrap">
<img class="portada-logo-evento" src="${p}assets/img/holmatro-rescue-xperience-logo.png" alt="Holmatro Rescue Xperience Talcahuano" width="800" height="534">
<p class="antetitulo">Jornada internacional de rescate técnico</p>
<p class="titulo-evento">15, 16 y 17 de enero de 2027</p>
<p class="bajada">Concurso: gana un cupo para participar. Inscríbete hasta el 4 de enero.</p>
<div class="acciones"><a class="boton evento" href="${p}holmatro-rescue-xperience/">Ver bases y participar</a></div>
</div>
</div>
<div class="diapo" id="diapo-2" aria-roledescription="diapositiva" aria-label="2 de 2">
<picture class="portada-foto"><source media="(max-width: 600px)" srcset="${p}assets/img/$portada_celular"><img src="${p}assets/img/$portada" alt="" loading="lazy"></picture>
<div class="wrap">
<p class="antetitulo">Fünfte Deutsche Feuerwehrkompanie Talcahuano</p>
<h1><span>Quinta Compañía de Bomberos</span> <span>«Bomba Chile» de Talcahuano</span></h1>
<p class="bajada">Fundada el 29 de enero de 1908. Especialidad en agua y rescate técnico al servicio de Talcahuano.</p>
<div class="acciones"><a class="boton" href="${p}la-quinta/">Conoce la Quinta</a><a class="boton secundario" href="$REDES[0][1]" target="_blank" rel="noopener">Síguenos en Instagram</a></div>
</div>
</div>
<div class="puntos-carrusel"><button type="button" aria-controls="diapo-1" aria-label="Ver diapositiva 1" aria-current="true"></button><button type="button" aria-controls="diapo-2" aria-label="Ver diapositiva 2"></button></div>
</section>
) . datos_portada($p) . qq(<section class="wrap bloque">
<a class="aviso-evento" href="${p}holmatro-rescue-xperience/">
<img src="${p}assets/img/holmatro-rescue-xperience-logo.png" alt="Holmatro Rescue Xperience Talcahuano">
<span class="aviso-texto"><strong>Concurso: gana un cupo para el Holmatro Rescue Xperience</strong><span>15 al 17 de enero de 2027 en Talcahuano. Participa hasta el 4 de enero.</span><span class="boton">Ver bases y participar</span></span>
</a>
</section>
<section class="wrap bloque">
<h2 class="titulo-seccion">Tu apoyo hace la diferencia</h2>
<div class="grilla-tarjetas dos">
) . tarjeta($p, 'corazon', 'Hazte socio cooperador', 'Súmate y colabora con la Quinta. Con tu ayuda continuaremos salvando vidas.', $COOPERADORES, 'Inscríbete')
  . tarjeta($p, 'auto', 'Compra tu SOAP', 'Compra tu SOAP con Bomberos de Chile y elige a la Quinta: tu donación va directamente a nuestra compañía.', $SOAP, 'Comprar SOAP')
  . qq(</div>
</section>
<section class="wrap saludos" id="saludos" hidden></section>
<script type="application/json" id="aniversarios">$aniversarios</script>
<section class="lema">
<div class="wrap">
<img src="${p}assets/img/$escudo" alt="" loading="lazy">
<blockquote><p lang="de">«Gott zur Ehr, dem Nächsten zur Wehr»</p><p>«En honor a Dios y en ayuda del prójimo»</p></blockquote>
<p class="anios">29 · 01 · 1908</p>
</div>
</section>);
}

# Calendario de actividades para la pantalla del cuartel (Acceso Quintino). calendario.js lo
# arma con actividades() (filtros por categoria y vista de lista) y lo actualiza solo.
sub calendario {
    my ($p) = @_;
    my $actividades = actividades($p);
    return qq(<section class="wrap bloque">
<p class="intro">Aniversarios y actividades de cada año de la Quinta, del Cuerpo de Bomberos de Talcahuano y de la Confederación. Para mostrarlo en una pantalla del cuartel, presiona <strong>Pantalla completa</strong>; se actualiza solo cada día. Los filtros y la vista quedan en la dirección de la página, para guardarla así.</p>
<div class="calendario-controles">
<div class="calendario-grupo" role="group" aria-labelledby="etiqueta-filtrar">
<span class="calendario-etiqueta" id="etiqueta-filtrar">Filtrar</span>
<button type="button" aria-pressed="false" data-categoria="quinta">Quinta</button>
<button type="button" aria-pressed="false" data-categoria="cbt">CBT</button>
<button type="button" aria-pressed="false" data-categoria="confederacion">Confederación</button>
<button type="button" aria-pressed="false" data-categoria="otros">Otros</button>
</div>
<div class="calendario-grupo" role="group" aria-labelledby="etiqueta-ver">
<span class="calendario-etiqueta" id="etiqueta-ver">Ver</span>
<button type="button" aria-pressed="true" data-vista="pantalla">Pantalla</button>
<button type="button" aria-pressed="false" data-vista="lista">Lista</button>
</div>
<button class="boton" type="button" id="pantalla-completa">Pantalla completa</button>
</div>
</section>
<section class="wrap bloque">
<div class="calendario-lista" id="calendario-lista" hidden></div>
<div class="pantalla" id="pantalla">
<header class="pantalla-cabecera">
<img src="${p}assets/img/escudo-quinta.png" alt="">
<div><p class="pantalla-titulo">Actividades</p><p class="pantalla-fecha" id="pantalla-fecha"></p></div>
<p class="pantalla-hora" id="pantalla-hora"></p>
</header>
<div class="pantalla-cuerpo">
<section class="pantalla-hoy" id="pantalla-hoy" aria-live="polite"></section>
<section class="pantalla-proximos"><h2>Próximos</h2><ol id="pantalla-proximos"></ol></section>
</div>
</div>
</section>
<script type="application/json" id="actividades">$actividades</script>
<script src="${p}assets/js/calendario.js$V_CAL" defer></script>);
}

# Accesos a las plataformas y documentos de la Academia Nacional de Bomberos
sub tarjetas_anb {
    my ($p) = @_;
    return tarjeta($p, 'convoca', 'Convocatorias para Bomberos', 'Cursos abiertos y fechas de postulación de la Academia Nacional de Bomberos.', "$ANB/convocatorias-para-bomberos", 'Ver convocatorias')
  . tarjeta($p, 'birrete', 'Malla curricular', 'Malla curricular 2025–2028 de la Academia Nacional de Bomberos (PDF).', "$ANB/documentos_sitio/43775_Malla_curricular_2025_2028.pdf", 'Ver malla')
  . tarjeta($p, 'documento', 'Material académico', 'Manuales y material de apoyo para los cursos de la Academia.', "$ANB/material-academico", 'Ver material')
  . tarjeta($p, 'libro', 'Guías de autoinstrucción', 'Guías para estudiar de forma autónoma antes de cada curso.', "$ANB/guias-de-autoinstruccion", 'Ver guías');
}

# Formulario de Contacto. El sitio es estatico: FormSubmit (formsubmit.co) recibe
# los datos y los envia por correo a funfteit@gmail.com con copia a correo@funfte.cl.
# FormSubmit pide activar una vez la direccion principal (correo a funfteit@gmail.com).
# Los formularios con data-envio se mandan en segundo plano desde menu.js (sin salir del sitio
# ni pasar por el captcha de FormSubmit; el campo _honey frena el spam). Sin JavaScript, o si
# FormSubmit no responde, se envian de la forma normal.
my $FORMULARIOS_PARA = 'funfteit@gmail.com';

sub gracias {
    my ($p, $texto) = @_;
    return qq(<section class="wrap bloque">
<p class="intro">$texto</p>
<p><a class="boton" href="$p">Volver a la portada</a></p>
</section>);
}

# Se inserta en herramientas/contenido/contacto.html donde esta <!--FORMULARIO_CONTACTO-->.
# Para que el correo diga de donde viene: el asunto lleva «[funfte.cl · Contacto]» y, al enviar,
# menu.js le suma el nombre de quien escribe (data-asunto); los campos «Formulario» y «Enviado
# desde» (la direccion real de la pagina, que muestra si viene de una vista previa) van en la tabla.
my $CONTACTO_CC = 'correo@funfte.cl';

sub formulario_contacto {
    return qq(<form class="formulario" action="https://formsubmit.co/$FORMULARIOS_PARA" method="POST" data-envio>
<input type="hidden" name="_subject" value="[funfte.cl · Contacto] Nuevo mensaje" data-asunto="[funfte.cl · Contacto] Mensaje de ">
<input type="hidden" name="Formulario" value="Contacto (funfte.cl/contacto/)">
<input type="hidden" name="Enviado desde" value="${SITIO}contacto/" data-pagina>
<input type="hidden" name="_captcha" value="false">
<input type="hidden" name="_cc" value="$CONTACTO_CC">
<input type="hidden" name="_template" value="table">
<input type="hidden" name="_next" value="${SITIO}contacto/gracias/">
<input type="text" name="_honey" class="oculto" tabindex="-1" autocomplete="off" aria-hidden="true">
<label for="c-nombre">Nombre</label>
<input id="c-nombre" name="Nombre" type="text" autocomplete="name" required>
<label for="c-correo">Correo electrónico</label>
<input id="c-correo" name="email" type="email" autocomplete="email" required>
<label for="c-telefono">Teléfono</label>
<div class="telefono"><span aria-hidden="true">+56</span><input id="c-telefono" name="Teléfono (+56)" type="tel" inputmode="numeric" autocomplete="tel-national" maxlength="11" pattern="[0-9] [0-9]{4} [0-9]{4}" placeholder="9 1234 5678" title="9 dígitos, sin el +56. Por ejemplo: 9 1234 5678" data-telefono aria-describedby="c-telefono-ayuda"></div>
<p id="c-telefono-ayuda" class="campo-ayuda">9 dígitos.</p>
<label for="c-mensaje">Mensaje</label>
<textarea id="c-mensaje" name="Mensaje" rows="5" required></textarea>
<button class="boton" type="submit">Enviar mensaje</button>
<p class="formulario-estado" role="status" aria-live="polite" hidden></p>
</form>);
}

sub archivo {
    my ($p) = @_;
    my %pg = rutas_paginas();
    my $lista = sub {
        my ($seccion) = @_;
        # por titulo; Dotacion con fotos va al final de la lista
        my $ultima = sub { $_[0]{ruta} eq 'archivo/dotacion-con-fotos/' ? 1 : 0 };
        my @paginas = sort { $ultima->($a) <=> $ultima->($b) || $a->{titulo} cmp $b->{titulo} } grep { $_->{seccion} eq $seccion } values %pg;
        return qq(<ul>\n) . join('', map { qq(<li><a href="$p$_->{ruta}">$_->{titulo}</a></li>\n) } @paginas) . qq(</ul>\n);
    };
    return qq(<article class="wrap contenido">\n)
        . qq(<h2>Desarrollo</h2>\n<p>Páginas en preparación, que todavía no forman parte del menú.</p>\n) . $lista->('Desarrollo')
        . qq(<h2>Web antigua</h2>\n<p>Páginas del sitio anterior, retiradas del menú. Se conservan aquí como referencia.</p>\n) . $lista->('Archivo')
        . "</article>";
}

# Resumen de la dotacion en cifras: cuenta los nombres de cada lista "Voluntarios ..." y la del cuartelero
# de la pagina y la dotacion total, asi el resumen nunca queda desactualizado al agregar o
# quitar voluntarios. contar_dotacion() da ademas el total sin confederados ni cuartelero (la portada).
sub contar_dotacion {
    my ($html) = @_;
    my (@tipos, $total);
    while ($html =~ m{<h3>(?:Voluntarios )?(\w+)</h3>\s*<ol[^>]*>(.*?)</ol>}gs) {
        my ($tipo, $lista) = (ucfirst $1, $2);
        my $n = () = $lista =~ /<li\b/g;
        push @tipos, [$tipo, $n];
        # los confederados son de otras compañías y el cuartelero no es voluntario: no suman a los voluntarios
        # de la portada (sí a la dotación total de Dotación)
        $total += $n unless $tipo =~ /^(?:Confederados|Cuartelero)$/;
    }
    return ($total // 0, @tipos);
}

# En Dotacion el total cuenta a toda la nomina, confederados incluidos, y va a la derecha.
sub cifras_dotacion {
    my (undef, @tipos) = contar_dotacion($_[0]);
    my $total = 0;
    my $h = qq(<ul class="cifras">\n);
    for (@tipos) {
        $h .= qq(<li><strong>$_->[1]</strong>$_->[0]</li>\n);
        $total += $_->[1];
    }
    return $h . qq(<li class="cifra-total"><strong>$total</strong>Dotación total</li>\n</ul>);
}

# Tarjetas de acceso a las subsecciones de una pagina del menu (por ejemplo La Quinta), donde
# su contenido tiene <!--SECCIONES-->. Salen del submenu de @MENU, con la descripcion de cada
# pagina y la primera imagen de su contenido; un logo (PNG) se muestra entero y una pagina sin
# imagen muestra imagen-pendiente.svg, para que se note. Un tercer valor en el submenu (foto) reemplaza esa imagen
# solo en la tarjeta, sin mostrarla en la pagina. %SECCIONES_EXTRA agrega al comienzo paginas que no estan
# en ese submenu, con una foto elegida si su contenido no tiene.
my %SECCIONES_EXTRA = (
    'la-quinta/' => [['Voluntarios', 'dotacion/', 'dotacion-voluntarios-carros.jpg']],
);
sub secciones {
    my ($p, $ruta) = @_;
    my %rutas = rutas_paginas();
    my %clave = map { $rutas{$_}{ruta} => $_ } keys %rutas;
    my ($menu) = grep { $_->[1] eq $ruta && $_->[2] } @MENU or return '';
    my $h = qq(<div class="grilla-unidades grilla-secciones">\n);
    for my $s (@{ $SECCIONES_EXTRA{$ruta} // [] }, @{ $menu->[2] }) {
        my ($titulo, $destino, $foto) = @$s;
        my $c = $clave{$destino} // next;
        ($foto) = leer_contenido($c) =~ m{assets/img/([^"']+\.(?:jpe?g|png))}i unless $foto;
        $foto //= 'imagen-pendiente.svg';
        my $clase = $foto =~ /\.png$/i ? ' class="logo"' : '';
        $h .= qq(<a class="tarjeta-unidad" href="$p$destino"><img$clase src="${p}assets/img/$foto" alt="" loading="lazy">)
            . qq(<span class="tarjeta-texto"><strong>$titulo</strong><span>$DESCRIPCIONES{$c}</span></span></a>\n);
    }
    return $h . '</div>';
}

# Datos de una unidad (marca, modelo, año...) en pares titulo/valor; la tarjeta muestra solo
# los titulos que se le pasan y la ficha todos.
sub datos_unidad {
    my ($u, @solo) = @_;
    my %solo = map { $_ => 1 } @solo;
    my @d = @{ $u->{datos} };
    my $h = qq(<dl class="datos-unidad">);
    while (my ($titulo, $valor) = splice @d, 0, 2) {
        $h .= qq(<div><dt>$titulo</dt><dd>$valor</dd></div>) if !@solo || $solo{$titulo};
    }
    return "$h</dl>";
}

sub apodo { $_[0]{apodo} ? qq(<span class="apodo">$_[0]{apodo}</span>) : '' }

# Foto de la tarjeta de una unidad: la primera de su archivo de contenido.
sub foto_tarjeta {
    my ($u) = @_;
    my ($foto) = leer_contenido($u->{clave}) =~ m{assets/img/([^"']+)};
    return $foto // 'imagen-pendiente.svg';
}

# Fotos de las tarjetas de todas las unidades, para herramientas/miniaturas.pl.
sub fotos_tarjetas { return map { foto_tarjeta($_) } @UNIDADES }

# Tarjeta de una unidad: apodo sobre la foto, nombre, tipo, primer parrafo, marca, modelo y año.
sub tarjeta_maquina {
    my ($p, $u, $actual) = @_;
    my %rutas = rutas_paginas();
    my $html = leer_contenido($u->{clave});
    my $foto = foto_tarjeta($u);
    # miniatura de 640 px (herramientas/miniaturas.pl); si aun no existe, la foto completa
    $foto = "mini/$foto" if -e "$FindBin::Bin/../assets/img/mini/$foto";
    my ($resumen) = $html =~ m{<p>(.*?)</p>}s;
    $resumen =~ s/<[^>]+>//g;
    my $marca = $actual ? q( actual" aria-current="page) : '';
    my ($ancla) = $rutas{$u->{clave}}{ruta} =~ m{([^/]+)/$};   # id para volver desde la ficha (material-mayor/#bx-5)
    return qq(<a class="tarjeta-maquina $u->{grupo}$marca" id="$ancla" href="$p$rutas{$u->{clave}}{ruta}"><span class="foto">) . apodo($u)
        . qq(<img src="${p}assets/img/$foto" alt="" loading="lazy"></span><span class="cuerpo">)
        . qq(<span class="titulo"><strong) . ($u->{nombre} =~ /^\S{1,6}$/ ? q( class="codigo") : q()) . qq(>$u->{nombre}</strong><span class="tipo">$u->{tipo}</span></span>)
        . qq(<span class="resumen">$resumen</span>) . datos_unidad($u, 'Marca', 'Modelo', 'Año') . '</span></a>';
}

# Grilla de tarjetas de un grupo de @UNIDADES; en material.html va con <!--UNIDADES_SERVICIO-->
# o <!--UNIDADES_HISTORICAS-->.
sub grilla_maquinas {
    my ($p, $grupo, @unidades) = @_;
    @unidades = grep { $_->{grupo} eq $grupo } @UNIDADES unless @unidades;
    return qq(<div class="grilla-maquinas $grupo">\n) . join('', map { tarjeta_maquina($p, $_) . "\n" } @unidades) . '</div>';
}

# Ficha de una unidad: texto y datos a la izquierda, la primera foto a la derecha y las demas
# en un carrusel. Lo que viene desde el primer <h3> del contenido (caracteristicas) va debajo,
# a todo el ancho. Al final, todas las unidades en un carrusel centrado en la actual.
sub ficha_unidad {
    my ($p, $u, $html) = @_;
    my @fotos = $html =~ /(<img\b[^>]*>)/g;
    $html =~ s/<img\b[^>]*>\s*//g;
    my ($texto, $resto) = split /(?=<h3>)/, $html, 2;
    my $principal = (shift @fotos // qq(<img src="${p}assets/img/imagen-pendiente.svg" alt="Imagen pendiente de la unidad">)) =~ s/loading="lazy"/loading="eager"/r;
    my $h = qq(<div class="ficha-unidad $u->{grupo}">\n<div class="ficha-texto">\n)
        . ($u->{tipo} ? qq(<p class="ficha-tipo">$u->{tipo}</p>\n) : '')
        . $texto . datos_unidad($u) . qq(\n</div>\n<div class="ficha-foto">) . apodo($u) . qq($principal</div>\n</div>\n);
    $h .= qq(<div class="carrusel">\n<div class="carrusel-pista">\n) . join("\n", @fotos) . qq(\n</div>\n)
        . qq(<button type="button" class="carrusel-boton anterior" aria-label="Fotos anteriores" hidden>‹</button>)
        . qq(<button type="button" class="carrusel-boton siguiente" aria-label="Fotos siguientes" hidden>›</button>\n</div>\n) if @fotos;
    $h .= $resto // '';
    # todas las unidades, de la mas nueva a la mas antigua; menu.js centra el carrusel en la actual
    my %anio = map { $_ => { @{ $_->{datos} } }->{'Año'} // 0 } @UNIDADES;
    my @todas = sort { $anio{$b} <=> $anio{$a} } @UNIDADES;
    return $h . qq(<h2 class="otras">Otras unidades</h2>\n<div class="carrusel carrusel-unidades">\n<div class="carrusel-pista">\n)
        . join('', map { tarjeta_maquina($p, $_, $_ == $u) . "\n" } @todas) . qq(</div>\n)
        . qq(<button type="button" class="carrusel-boton anterior" aria-label="Unidades más nuevas" hidden>‹</button>)
        . qq(<button type="button" class="carrusel-boton siguiente" aria-label="Unidades más antiguas" hidden>›</button>\n</div>\n)
        . qq(<p><a href="${p}material-mayor/">Ver todo el material mayor</a></p>);
}

# Tarjeta de un quintino historico: foto, nombre, comienzo de la reseña y «Leer más»
sub tarjeta_quintino {
    my ($p, $q, $actual) = @_;
    my %rutas = rutas_paginas();
    (my $foto = $q->{foto} // qq(<img src="${p}assets/img/imagen-pendiente.svg" alt="">))
        =~ s{src="(?:\.\./)*assets/}{src="${p}assets/};
    $foto =~ s/\s(?:class|data-nota)="[^"]*"//g;
    $foto =~ s/\salt="[^"]*"/ alt=""/;
    (my $resumen = $q->{texto}) =~ s/<[^>]+>//g;
    my $marca = $actual ? q( actual" aria-current="page) : '';
    return qq(<a class="tarjeta-maquina tarjeta-quintino$marca" href="$p$rutas{$q->{clave}}{ruta}"><span class="foto">$foto</span><span class="cuerpo">)
        . qq(<span class="titulo"><strong>$q->{nombre}</strong></span>)
        . ($resumen ? qq(<span class="resumen">$resumen</span>) : '') . qq(<span class="leer">Leer más</span></span></a>);
}

# En historicos.html, la lista de quintinos pasa a ser una grilla de tarjetas
sub grilla_quintinos {
    my ($p) = @_;
    return qq(<div class="grilla-maquinas grilla-quintinos">\n) . join('', map { tarjeta_quintino($p, $_) . "\n" } quintinos()) . '</div>';
}

# Ficha de un quintino historico: reseña a la izquierda y su foto a la derecha; sus otras
# fotos en un carrusel y, al final, todos los quintinos en un carrusel centrado en el actual.
sub ficha_quintino {
    my ($p, $q) = @_;
    my $rel = sub { $_[0] =~ s{src="(?:\.\./)*assets/}{src="${p}assets/}gr };
    my $principal = $rel->($q->{foto} // qq(<img src="${p}assets/img/imagen-pendiente.svg" alt="Imagen pendiente de $q->{nombre}">));
    $principal =~ s/\sclass="[^"]*"//;
    $principal =~ s/loading="lazy"/loading="eager"/;
    # en la tarjeta la reseña va sin punto final; en la ficha, con punto
    (my $texto = $q->{texto} || '<p>Reseña pendiente.</p>') =~ s{([^.])</p>}{$1.</p>}g;
    my $h = qq(<div class="ficha-unidad ficha-quintino">\n<div class="ficha-texto">\n$texto\n</div>\n<div class="ficha-foto">$principal</div>\n</div>\n);
    my @fotos = map { $rel->($_) } @{ $q->{fotos} };
    $h .= qq(<div class="carrusel carrusel-retratos">\n<div class="carrusel-pista">\n) . join("\n", @fotos) . qq(\n</div>\n)
        . qq(<button type="button" class="carrusel-boton anterior" aria-label="Fotos anteriores" hidden>‹</button>)
        . qq(<button type="button" class="carrusel-boton siguiente" aria-label="Fotos siguientes" hidden>›</button>\n</div>\n) if @fotos;
    return $h . qq(<h2 class="otras">Otros quintinos históricos</h2>\n<div class="carrusel carrusel-unidades">\n<div class="carrusel-pista">\n)
        . join('', map { tarjeta_quintino($p, $_, $_ == $q) . "\n" } quintinos()) . qq(</div>\n)
        . qq(<button type="button" class="carrusel-boton anterior" aria-label="Quintinos anteriores" hidden>‹</button>)
        . qq(<button type="button" class="carrusel-boton siguiente" aria-label="Quintinos siguientes" hidden>›</button>\n</div>\n)
        . qq(<p><a href="${p}historia/voluntarios-historicos/">Ver todos los quintinos históricos</a></p>);
}

# Dotacion con fotos (Desarrollo): la misma nomina de dotacion.html en tarjetas con el numero de
# antiguedad, el nombre y la foto de cada voluntario: assets/img/voluntario-<nombre>.jpg, en
# minusculas, sin tildes y con guiones (por ejemplo voluntario-fernando-vera-torres.jpg); si aun
# no hay, una silueta. La generacion y el numero de registro son privados: van cifrados en
# contenido/privados.cifrado (ver cifrar_privados.pl) y privados.js los muestra con la contraseña.
sub foto_voluntario {
    my $archivo = nombre_archivo($_[0]);
    return -e "$FindBin::Bin/../assets/img/voluntario-$archivo.jpg" ? "voluntario-$archivo.jpg" : 'voluntario-sin-foto.svg';
}

# Cargos de oficialidad de los voluntarios de la nomina (Director, Capitan, Secretario, Tesorero,
# Teniente de cualquier numero y Ayudante) con sus años, segun la oficialidad de cada año de la
# historia de la Quinta (1908–2026). Los periodos que llegan a 2026 se muestran hasta 2027, el fin
# de la oficialidad vigente (2026–2027). Se muestran bajo cada nombre en Dotacion con fotos.
my %CARGOS = (
    'Juan Uriarte Parra'             => [['Director', '1972–1975, 1992'], ['Secretario', '1969–1971']],
    'Lientur Grandón Inda'           => [['Director', '1989–1991'], ['Tesorero', '1970–1988']],
    'Patricio Retamales Leiva'       => [['Capitán', '1987–1989, 1996, 2006'], ['Teniente', '1984, 1986, 1991'], ['Ayudante', '1982–1983']],
    'Anselmo Villagra Cabello'       => [['Director', '2004–2008'], ['Teniente', '1986–1991']],
    'Jaime Athens Moscoso'           => [['Capitán', '1997–1998'], ['Teniente', '1999–2001']],
    'Jorge Ogalde Gómez'             => [['Director', '2009–2027'], ['Capitán', '1992–1995'], ['Secretario', '1984'], ['Teniente', '1985–1988']],
    'Renato Barrueto Decap'          => [['Secretario', '1986–1988, 2013–2014'], ['Tesorero', '2024–2025'], ['Teniente', '1990, 1995, 1997'], ['Ayudante', '1985']],
    'Gustavo Lamig Fritz'            => [['Capitán', '2007–2009, 2013–2017'], ['Teniente', '1982–1987, 1989'], ['Ayudante', '1980–1981']],
    'Jorge Retamales Leiva'          => [['Tesorero', '2006–2007']],
    'Nelson Salgado Ríos'            => [['Capitán', '2018–2019, 2022–2023'], ['Teniente', '1992–1997, 2006, 2011–2012']],
    'Francisco Castro Herrera'       => [['Capitán', '1990'], ['Teniente', '1988'], ['Ayudante', '1986']],
    'Pablo Castro Herrera'           => [['Teniente', '1996, 1998'], ['Ayudante', '1988, 1990–1991']],
    'Reinaldo Pedrero Tejo'          => [['Teniente', '2014–2017']],
    'Mauricio Arredondo Sandoval'    => [['Teniente', '1999–2001'], ['Ayudante', '1989']],
    'Juan Carlos Vallejos Torres'    => [['Teniente', '1997'], ['Ayudante', '1992']],
    'Mario Saldes Sosa'              => [['Tesorero', '1999–2005'], ['Teniente', '1997']],
    'Pablo Cerliani Mococain'        => [['Teniente', '1996, 1998–2001, 2005–2009'], ['Ayudante', '1993']],
    'Luis Vera Donoso'               => [['Tesorero', '2008–2016']],
    'Pedro Luengo Ortiz'             => [['Secretario', '1996–1997'], ['Ayudante', '1995']],
    'Mario Villagra Vega'            => [['Director', '1996'], ['Teniente', '1989, 1992–1994']],
    'Claudio Ceballos Arias'         => [['Teniente', '2007–2012'], ['Ayudante', '1998']],
    'Leonardo Mello Melo'            => [['Secretario', '2012']],
    'Nelson Duffau Gálvez'           => [['Teniente', '1970–1976']],
    'Gabriel Aguilera Riquelme'      => [['Teniente', '2005–2006']],
    'Fernando Muñoz Madrid'          => [['Secretario', '2002–2003']],
    'Felipe Hernández Zúñiga'        => [['Teniente', '2011–2014'], ['Ayudante', '2007–2008']],
    'Patricio Albornoz Llanos'       => [['Teniente', '2020–2025']],
    'Jorge González Silva'           => [['Teniente', '2009–2010, 2015']],
    'Jaime Sandoval Velásquez'       => [['Tesorero', '2017–2023, 2026–2027']],
    'Mauricio Oliveros Henríquez'    => [['Capitán', '2020–2021, 2024–2025'], ['Teniente', '2010–2011, 2013, 2018–2019']],
    'Luis Sepúlveda Carrillo'        => [['Secretario', '2008–2011']],
    'Rodrigo Pedrero Tejo'           => [['Teniente', '2018–2019'], ['Ayudante', '2006']],
    'Iván Chávez Galcerán'           => [['Teniente', '2013–2014, 2022–2023'], ['Ayudante', '2012']],
    'Rodolfo Garrido Retamal'        => [['Teniente', '2017'], ['Ayudante', '2016']],
    'Mario Miranda Sandoval'         => [['Ayudante', '2011']],
    'Felipe Bastías Tejos'           => [['Secretario', '2023–2027'], ['Teniente', '2018–2020']],
    'Abner Clavería Jaramillo'       => [['Ayudante', '2018–2023']],
    'Fernando Vera Torres'           => [['Teniente', '2021–2027']],
    'Nicolás Obregón Sandoval'       => [['Teniente', '2014–2018'], ['Ayudante', '2013']],
    'Matías Hernández Zúñiga'        => [['Teniente', '2015–2016']],
    'Matías Villegas Bustos'         => [['Capitán', '2026–2027'], ['Teniente', '2017, 2019–2021']],
    'César Aguilera Durán'           => [['Ayudante', '2017']],
    'Marcelo Quezada Quijón'         => [['Teniente', '2012–2013'], ['Ayudante', '2010']],
    'Klaus Lamig Carrión'            => [['Teniente', '2020–2021']],
    'Emilio Ayala Parada'            => [['Teniente', '2024–2027']],
    'Joaquín Hernández Zúñiga'       => [['Teniente', '2022–2023']],
    'Benjamín Pedrero Sánchez'       => [['Teniente', '2024']],
    'Francisco Vega Lara'            => [['Secretario', '2019–2022'], ['Ayudante', '2014–2015']],
    'Francisco Oyarzún Springer'     => [['Teniente', '2026–2027']],
    'Juan Sosa Hidalgo'              => [['Teniente', '2025–2027']],
    'Edgardo Pradenas Varela'        => [['Teniente', '1980'], ['Ayudante', '1978–1979']],
    'Ignacio Delgado Cisterna'       => [['Ayudante', '2026–2027']],
    'Daniel Lagos Lagos'             => [['Ayudante', '2024–2025']],
);

sub dotacion_fotos {
    my ($p) = @_;
    open my $fh, '<:utf8', "$FindBin::Bin/contenido/dotacion.html" or return '';
    local $/;
    my $html = <$fh>;
    my $h = qq(<article class="wrap contenido">\n);
    if (open my $c, '<', "$FindBin::Bin/contenido/privados.cifrado") {
        chomp(my $cifrado = <$c>);
        $h .= qq(<input class="truco" id="truco" type="password" autocomplete="off" aria-hidden="true" tabindex="-1">
<script type="application/json" id="privados">$cifrado</script>
<script src="${p}assets/js/privados.js$V_PRIV" defer></script>
);
    }
    while ($html =~ m{(<h3>[^<]+</h3>)\s*<ol class="nomina">(.*?)</ol>}gs) {
        my ($titulo, $lista) = ($1, $2);
        $lista =~ s{<li>((?:<span>[^<]+</span>)?)([^<]+)}{
            my ($antiguedad, $nombre) = ($1, $2);
            my $limpio = $nombre =~ s/\s+$//r;
            my $cargos = join '', map { qq(<small class="cargo">$_->[0] $_->[1]</small>) } @{ $CARGOS{$limpio} // [] };
            qq(<li><img class="foto" src="${p}assets/img/) . foto_voluntario($limpio) . qq(" alt="" width="120" height="120" loading="lazy">$antiguedad$nombre$cargos);
        }ge;
        $h .= qq($titulo\n<ol class="nomina fotos">$lista</ol>\n);
    }
    return $h . '</article>';
}

# Enlace canonico, Open Graph y Twitter Card: titulo, texto e imagen que muestran
# Google, WhatsApp y Facebook. La imagen es la primera foto del contenido o la portada.
sub meta_compartir {
    my %a = @_;
    my $url = $SITIO . $a{ruta};
    my $contenido = $a{contenido} || ($QUINTINO{$a{clave}} ? $QUINTINO{$a{clave}}{foto} // '' : '');
    my ($foto) = $contenido =~ m{assets/img/([^"']+\.(?:jpe?g|png))}i;
    my $imagen = $SITIO . 'assets/img/' . ($foto // '2011-12-DSC0103-1030x688.jpg');
    my $titulo = $a{clave} eq 'inicio' ? $NOMBRE : $a{titulo_completo};
    return qq(
<link rel="canonical" href="$url">
<meta property="og:type" content="website">
<meta property="og:site_name" content="$NOMBRE">
<meta property="og:locale" content="es_CL">
<meta property="og:title" content="$titulo">
<meta property="og:description" content="$a{descripcion}">
<meta property="og:url" content="$url">
<meta property="og:image" content="$imagen">
<meta property="og:image:alt" content="$titulo">
<meta name="twitter:card" content="summary_large_image">);
}

# JSON sin modulos externos; claves ordenadas para que la salida no cambie entre generaciones
sub json {
    my ($v) = @_;
    return '{' . join(',', map { json_texto($_) . ':' . json($v->{$_}) } sort keys %$v) . '}' if ref $v eq 'HASH';
    return '[' . join(',', map { json($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return $v =~ /^-?\d+(?:\.\d+)?$/ ? $v : json_texto($v);
}
sub json_texto { my $t = shift; $t =~ s/(["\\])/\\$1/g; $t =~ s{</}{<\\/}g; return qq("$t") }

# Datos estructurados (schema.org) para Google: la compania en portada y Contacto, y la
# ruta de migas (Inicio > La Quinta > Historia) en el resto de las paginas publicas.
sub datos_estructurados {
    my %a = @_;
    my $org = "${SITIO}#organizacion";
    my @datos;
    if ($a{clave} eq 'inicio' || $a{clave} eq 'contacto') {
        push @datos, {
            '@type' => 'FireStation', '@id' => $org, name => $NOMBRE,
            alternateName => ['Bomba Chile', 'Fünfte Deutsche Feuerwehrkompanie Talcahuano'],
            url => $SITIO, logo => "${SITIO}assets/img/escudo-quinta.png",
            image => "${SITIO}assets/img/2011-12-DSC0103-1030x688.jpg",
            description => $DESCRIPCIONES{inicio}, foundingDate => $FUNDACION, email => $CORREO,
            address => { '@type' => 'PostalAddress', streetAddress => $DIRECCION{calle},
                         addressLocality => $DIRECCION{comuna}, addressRegion => $DIRECCION{region},
                         addressCountry => $DIRECCION{pais} },
            geo => { '@type' => 'GeoCoordinates', latitude => $COORDENADAS[0], longitude => $COORDENADAS[1] },
            sameAs => [map { $_->[1] } @REDES],
            parentOrganization => { '@type' => 'Organization', name => 'Cuerpo de Bomberos de Talcahuano', url => 'https://cbt.cl' },
            memberOf => { '@type' => 'Organization', name => 'Confederación de Compañías Chileno-Alemanas de Bomberos',
                          url => "${SITIO}confederacion/" },
        };
    }
    if ($a{clave} eq 'inicio') {
        push @datos, { '@type' => 'WebSite', name => $NOMBRE, url => $SITIO, inLanguage => 'es-CL',
                       publisher => { '@id' => $org } };
    } else {
        # migas: la seccion del menu y cada carpeta de la ruta que sea una pagina
        my %pg = rutas_paginas();
        my %por_ruta = map { $_->{ruta} => $_ } values %pg;
        my ($seccion) = grep { $_->{titulo} eq ($a{seccion} // '') } values %pg;
        my @rutas = ('', $seccion ? $seccion->{ruta} : ());
        my $acumulada = '';
        push @rutas, $acumulada .= $_ for $a{ruta} =~ m{([^/]+/)}g;
        my %visto;
        my @migas = grep { !$visto{$_->{ruta}}++ } map { $por_ruta{$_} // () } @rutas;
        my $n = 0;
        push @datos, { '@type' => 'BreadcrumbList', itemListElement => [ map { {
            '@type' => 'ListItem', position => ++$n, name => $_->{titulo}, item => $SITIO . $_->{ruta} } } @migas ] };
    }
    return join '', map { qq(\n<script type="application/ld+json">) . json({ '@context' => 'https://schema.org', %$_ }) . '</script>' } @datos;
}

# Hitos de Historia con 3 fotos o mas: la primera queda como foto principal y debajo van
# todas en un carrusel de miniaturas; menu.js cambia la principal al tocar una miniatura.
sub galeria_hito {
    my ($fotos) = @_;
    my @fotos = $fotos =~ /(<img[^>]*>)/g;
    (my $principal = $fotos[0]) =~ s/<img /<img class="galeria-principal" /;
    my $n = 0;
    my $miniaturas = join "\n", map { '<button type="button" class="miniatura' . ($n++ ? '' : ' actual') . qq(">$_</button>) } @fotos;
    return qq(<div class="hito-galeria">\n$principal\n<div class="carrusel carrusel-miniaturas">\n<div class="carrusel-pista">\n$miniaturas\n</div>\n)
        . qq(<button type="button" class="carrusel-boton anterior" aria-label="Fotos anteriores" hidden>‹</button>)
        . qq(<button type="button" class="carrusel-boton siguiente" aria-label="Fotos siguientes" hidden>›</button>\n</div>\n</div>);
}

# El contenido con el menu lateral de Historia a la izquierda (en celular, arriba)
sub con_lateral {
    my ($p, $clave, $cuerpo) = @_;
    my %pg = rutas_paginas();
    my $items = join "\n", map {
        my $actual = $_->[1] eq $clave ? ' aria-current="page"' : '';
        qq(<li><a href="$p$pg{$_->[1]}{ruta}"$actual>$_->[0]</a></li>)
    } @HISTORIA;
    return $cuerpo =~ s{<article class="wrap contenido">(.*)</article>}{<div class="wrap con-lateral">\n<nav class="lateral" aria-label="Historia">\n<p>Historia</p>\n<ul>\n$items\n</ul>\n</nav>\n<article class="contenido">$1</article>\n</div>}sr;
}

sub pagina {
    my %a = @_;
    # la pagina 404 se sirve en cualquier direccion: usa rutas absolutas
    my $p = $a{prefijo} // '../' x ($a{ruta} =~ tr{/}{});
    my $es_inicio = $a{clave} eq 'inicio';
    my $titulo = $es_inicio ? "$NOMBRE | Fünfte Deutsche Feuerwehrkompanie" : "$a{titulo} | $NOMBRE";
    my $cabecera = qq(<section class="cabecera-pagina"><div class="wrap">)
        # en la ficha de una unidad, el antetitulo es un enlace de vuelta a Material Mayor
        . ($a{ruta} =~ m{^material-mayor/([^/]+)/} ? qq(<p class="antetitulo"><a class="volver" href="${p}material-mayor/#$1">← Material Mayor</a></p>)
           : $a{seccion} && $a{seccion} ne $a{titulo} ? qq(<p class="antetitulo">$a{seccion}</p>) : '')
        . qq(<h1>$a{titulo}</h1></div></section>\n);
    my $cuerpo = $es_inicio                 ? inicio($p)
               : $a{clave} eq 'acceso'      ? $cabecera . acceso_personal($p)
               : $a{clave} eq 'calendario'  ? $cabecera . calendario($p)
               : $a{clave} eq 'archivo'     ? $cabecera . archivo($p)
               : $a{clave} eq 'fotos'       ? $cabecera . dotacion_fotos($p)
               : $a{clave} eq 'enviado'     ? $cabecera . gracias($p, 'Recibimos tu mensaje. Te responderemos a la brevedad por correo.')
               : $UNIDAD{$a{clave}}         ? $cabecera . qq(<article class="wrap contenido">\n) . ficha_unidad($p, $UNIDAD{$a{clave}}, $a{contenido}) . qq(\n</article>)
               : $QUINTINO{$a{clave}}       ? $cabecera . qq(<article class="wrap contenido">\n) . ficha_quintino($p, $QUINTINO{$a{clave}}) . qq(\n</article>)
               : $cabecera . qq(<article class="wrap contenido">\n) . ($a{contenido} =~ s/<!--FORMULARIO_CONTACTO-->/formulario_contacto()/er
                                                                        =~ s/<!--CIFRAS_DOTACION-->/cifras_dotacion($a{contenido})/er
                                                                        =~ s/<!--SECCIONES-->/secciones($p, $a{ruta})/er
                                                                        =~ s/<!--UNIDADES_SERVICIO-->/grilla_maquinas($p, 'servicio')/er
                                                                        =~ s/<!--UNIDADES_HISTORICAS-->/grilla_maquinas($p, 'historica')/er
                                                                        =~ s{<ul class="proceres parejas">.*?</ul>}{grilla_quintinos($p)}ser
                                                                        =~ s{<div class="hito-fotos">\s*((?:<img[^>]*>\s*){3,})</div>}{galeria_hito($1)}ger) . qq(\n</article>);
    # las fichas de los quintinos historicos llevan el menu de Historia, con Quintinos históricos marcado
    my $lateral = $QUINTINO{$a{clave}} ? 'historicos' : $a{clave};
    $cuerpo = con_lateral($p, $lateral, $cuerpo) if grep { $_->[1] eq $lateral } @HISTORIA;
    # en la 404 ningun item del menu queda marcado como actual
    my $menu = menu($p, $a{clave} eq 'error404' ? '-' : $a{ruta}, $a{seccion});
    my $acceso_actual = $a{clave} eq 'acceso' ? ' aria-current="page"' : '';
    my $candado = icono('candado');
    my $anio = (localtime)[5] + 1900;
    my $descripcion = $a{descripcion} // $DESCRIPCION;
    # el archivo y la pagina 404 no deben aparecer en buscadores
    my $indexable = $a{ruta} !~ m{^archivo/} && $a{clave} !~ /^(?:error404|enviado|calendario)$/;
    my $meta = $indexable ? meta_compartir(%a, titulo_completo => $titulo, descripcion => $descripcion) . datos_estructurados(%a)
                          : qq(\n<meta name="robots" content="noindex">);
    my $redes = join "\n", map { qq(<li><a href="$_->[1]" target="_blank" rel="noopener">$_->[0]</a></li>) } @REDES;
    return <<"HTML";
<!doctype html>
<html lang="es-CL">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$titulo</title>
<meta name="description" content="$descripcion">$meta
<link rel="icon" href="${p}favicon.ico$V_ICO">
<link rel="icon" type="image/png" sizes="192x192" href="${p}assets/img/icono-192.png">
<link rel="apple-touch-icon" href="${p}assets/img/icono-180.png">
<link rel="stylesheet" href="${p}assets/css/estilos.css$V_CSS">
<script src="${p}assets/js/menu.js$V_JS" defer></script>
</head>
<body>
<a class="saltar" href="#principal">Saltar al contenido</a>
<header class="cabecera">
<div class="wrap cabecera-fila">
<a class="marca" href="$p"><img src="${p}assets/img/escudo-quinta.png" alt="Escudo de la Fünfte – Quinta Compañía de Bomberos de Talcahuano"></a>
<nav aria-label="Principal">
<ul class="menu" id="menu-principal">
$menu</ul>
</nav>
<a class="boton-acceso boton-emblema" href="${p}acceso-quintino/" title="Acceso Quintino"$acceso_actual><img src="${p}assets/img/emblema-feuerwehr.png" alt="" width="256" height="256"><span class="candadito"><svg viewBox="0 0 24 24" aria-hidden="true"><path class="arco" d="M8 11V7a4 4 0 0 1 8 0v8"/><path class="cuerpo" fill-rule="evenodd" d="M5 10h14v12H5zm7 3a2 2 0 0 0-1 3.7V19h2v-2.3A2 2 0 0 0 12 13z"/></svg></span><span class="texto-oculto">Acceso Quintino</span></a>
<button class="abrir-menu" aria-expanded="false" aria-controls="menu-principal">Menú</button>
</div>
</header>
<main id="principal">
$cuerpo
</main>
<footer class="pie">
<div class="wrap pie-grilla">
<div>
<h2>Contacto</h2>
<p><strong>Quinta Compañía de Bomberos de Talcahuano</strong><br>Fünfte Deutsche Feuerwehrkompanie Stadt Talcahuano</p>
<p>Río Maule 5383, Villa Independencia<br>Sector Denavi Sur, Talcahuano, Chile</p>
</div>
<div>
<h2>Comunícate</h2>
<p><a href="mailto:$CORREO">$CORREO</a></p>
<ul class="pie-enlaces">
$redes
</ul>
</div>
<div>
<h2>Enlaces</h2>
<ul class="pie-enlaces">
<li><a href="${p}contacto/">Contacto</a></li>
<li><a href="https://cbt.cl" target="_blank" rel="noopener">Cuerpo de Bomberos de Talcahuano</a></li>
<li><a href="${p}archivo/">Archivo</a></li>
</ul>
</div>
</div>
<p class="wrap derechos">© $anio Fünfte Deutsche Feuerwehrkompanie Talcahuano – Quinta Compañía de Bomberos de Talcahuano</p>
</footer>
</body>
</html>
HTML
}

1;
