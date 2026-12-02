# Capítulo IV: Product Design

En este capítulo se presenta la propuesta de diseño de EasyPark, tomando como base las User Stories y el Impact Map del Capítulo III. La sección inicia con las decisiones visuales y de interacción comunes a todos los productos digitales de la solución, continúa con la arquitectura de información, los wireframes, mock-ups y flujos del Landing Page y de la Web Application, y cierra con la arquitectura de software orientada al dominio, el diseño orientado a objetos y el diseño de la base de datos.

La solución está compuesta por tres productos que comparten un mismo lenguaje visual: el **Landing Page**, que comunica el modelo de negocio a los dos segmentos objetivo; la **Web Application**, que soporta los procesos de conductores y administradores; y el **RESTful API** de elaboración interna, que concentra la lógica de negocio. La consistencia entre el Landing Page y la Web Application es un requisito del proyecto: los call-to-action del sitio informativo dirigen a cada segmento a la vista correspondiente de la aplicación.

## 4.1. Style Guidelines

El equipo definió un repositorio central de decisiones visuales que se aplica de forma idéntica en el Landing Page y en la Web Application. El punto de partida es **Material Design**, adaptado a las necesidades del dominio y materializado con **PrimeVue** como biblioteca de componentes de interfaz. La adaptación consistió en conservar los principios de Material Design (jerarquía por elevación y color, retroalimentación inmediata de las acciones y áreas de toque generosas) y sustituir la paleta y la tipografía por un sistema propio de EasyPark, más sobrio y con mayor densidad de información, porque las vistas del administrador muestran tablas, indicadores y mapas de espacios en una misma pantalla.

### 4.1.1. General Style Guidelines

**Branding.** EasyPark se presenta como una plataforma de gestión de estacionamientos en tiempo real. El logotipo combina un isotipo cuadrado de esquinas redondeadas (radio de 8 px) en el azul de marca con el logotipo tipográfico "EasyPark" en peso 700. En las vistas del segmento administrador el logotipo se acompaña del descriptor "· Admin", que identifica el contexto de trabajo sin necesidad de una marca distinta. La promesa de marca, presente en el hero del Landing Page, es *"Menos vueltas buscando, más control al administrar"*, y resume los beneficios de los dos segmentos objetivo en una sola frase.

**Tono de comunicación y lenguaje.** El tono se definió sobre las cuatro dimensiones propuestas por Nielsen Norman Group:

| Dimensión | Posición adoptada | Sustento |
|---|---|---|
| Divertido ↔ Serio | Serio con matices cercanos | El producto administra dinero, capacidad y control de accesos; la interfaz debe transmitir confianza, pero sin sonar burocrática. |
| Formal ↔ Casual | Neutro, ligeramente casual | Se utiliza el tuteo ("Encuentra disponibilidad cerca de tu destino") para acercarse al conductor, conservando precisión en los datos operativos. |
| Respetuoso ↔ Irreverente | Respetuoso | Los mensajes de error y las alertas describen la situación y la acción siguiente, sin culpar a la persona usuaria. |
| Entusiasta ↔ Sereno | Sereno | En situaciones críticas (capacidad al 98 %, permanencia excedida) la interfaz informa con calma y jerarquiza por color y severidad. |

El lenguaje de la interfaz emplea verbos en infinitivo para las acciones ("Reservar espacio", "Cancelar reserva", "Exportar reporte") y sustantivos breves para las etiquetas de navegación. El idioma por defecto de la solución es inglés (en-US) y se ofrece español latinoamericano (es-PE) mediante internacionalización; las capturas de este informe corresponden a la versión en es-PE.

**Colores.** La paleta se organiza en tres grupos: color de marca e interacción, texto y superficies, y estados semánticos. El patrón semántico es consistente en todo el sistema: cada estado (disponibilidad de espacio, estado de reserva, estado de alerta, estado de movimiento) usa siempre el mismo par de color de texto y fondo, sin importar la vista en la que aparece.

![Paleta de color de EasyPark](../assets/images/style-color-palette.png)

**Figura 4.1.** Muestras de color del sistema de diseño de EasyPark.

| Rol | Color | Hex | Uso |
|---|---|---|---|
| Primario / marca | Azul | `#2563EB` | Logotipo, botones primarios, enlaces activos y elementos interactivos |
| Fondo de marca (tint) | Azul claro | `#EFF6FF` / `#DBEAFE` | Badges informativos, hero y chips |
| Texto principal | Gris casi negro | `#111827` | Títulos y texto de alto contraste |
| Texto secundario | Gris medio | `#6B7280` | Subtítulos, descripciones y metadatos |
| Texto terciario | Gris claro | `#9CA3AF` | Placeholders, marcas de tiempo y texto deshabilitado |
| Bordes / divisores | Gris muy claro | `#E5E7EB` | Bordes de tarjetas, campos y separadores de tabla |
| Fondo de página | Gris hielo | `#F9FAFB` | Fondo general de las vistas de la aplicación |
| Superficie | Blanco | `#FFFFFF` | Tarjetas, paneles y barra de navegación |
| Éxito / disponible | Verde | `#16A34A` (texto) / `#DCFCE7` (fondo) | Estados Disponible, Activa, Finalizada y Resuelta |
| Error / ocupado | Rojo | `#DC2626` (texto) / `#FEE2E2` (fondo) | Estados Ocupado, Llena y Cancelada; alertas críticas |
| Advertencia | Ámbar | `#F59E0B` (texto) / `#FEF3C7` (fondo) | Estados Mantenimiento y En revisión; alertas medias |
| Información | Azul | `#2563EB` (texto) / `#DBEAFE` (fondo) | Estados Reservada y En curso |

**Tipografía.** La familia tipográfica es **Inter**, con `system-ui` como alternativa. Se emplean cinco pesos: 400 (regular), 500 (medium), 600 (semibold), 700 (bold) y 800 (extrabold), este último reservado para el hero del Landing Page. La escala tipográfica distingue con claridad la comunicación del sitio informativo, de mayor tamaño, de la densidad de datos de la aplicación.

| Estilo | Tamaño | Peso | Uso |
|---|---|---|---|
| Display (hero del Landing Page) | 48 px | 800 | Titular principal del sitio informativo |
| Título de sección (Landing Page) | 32 px | 800 | Encabezados de cada sección |
| Título de vista (aplicación) | 24 px | 700 | "Panel de control", "Mis reservas", "Alertas" |
| Título de panel o tarjeta | 15 px | 700 | Encabezados de tarjetas y paneles |
| Valor destacado (KPI) | 26 px | 700 | Cifras de los indicadores clave |
| Cuerpo | 13 px | 400–500 | Texto general, descripciones y navegación |
| Cuerpo pequeño | 12 px | 400–500 | Texto de tabla, metadatos y filtros |
| Micro / etiqueta | 11 px | 600–700 | Encabezados de tabla en mayúsculas (letter-spacing 0.02em), badges y eyebrows |

**Espaciado y grid.** El lienzo de trabajo es de 1440 px de ancho para escritorio, con un contenedor centrado de 1320 px en el Landing Page. La unidad base es de 4 px y todos los espacios son múltiplos de ella (4, 8, 12, 16, 20, 24, 28, 32, 40, 48, 60 y 80).

| Elemento | Espaciado |
|---|---|
| Barra de navegación | 16 px vertical / 40 px lateral |
| Cuerpo de página de la aplicación | 28 px superior, 40 px lateral, 48 px inferior |
| Secciones del Landing Page | 80 px vertical / 60 px lateral |
| Separación entre filtros | 12 px |
| Separación entre tarjetas o indicadores de una fila | 20 px |
| Separación entre columnas del Landing Page | 60 px |

Los radios de borde también responden a una escala fija: 8 px para botones, campos y badges de filtro; de 10 a 14 px para tarjetas, paneles y tarjetas de indicadores; de 16 a 20 px para los bloques grandes del Landing Page; y 999 px (pastilla) para badges de estado, chips y avatares.

**Iconografía.** Los iconos son vectores SVG lineales con trazo de 2 px, sin relleno sólido. No se emplean emoji ni tipografías de iconos: la decisión permite que cada icono se importe a Figma como forma editable y que herede el color semántico del contexto donde aparece; por ejemplo, el icono dentro de un chip de alerta crítica se dibuja en `#DC2626`. Cada icono se acompaña siempre de una etiqueta de texto, de modo que el significado no dependa únicamente de la forma ni del color.

**Accesibilidad del color.** Se verificaron las relaciones de contraste de las combinaciones del sistema frente al criterio 1.4.3 de las WCAG 2.1 (nivel AA):

| Combinación | Relación | Resultado |
|---|---|---|
| `#111827` sobre `#FFFFFF` | 17.74:1 | Cumple AAA |
| `#2563EB` sobre `#FFFFFF` | 5.17:1 | Cumple AA |
| `#FFFFFF` sobre `#2563EB` (botón primario) | 5.17:1 | Cumple AA |
| `#6B7280` sobre `#FFFFFF` | 4.83:1 | Cumple AA |
| `#2563EB` sobre `#DBEAFE` (badge informativo) | 4.24:1 | Cumple AA solo en texto de 11 px con peso 700 |
| `#16A34A` sobre `#DCFCE7` | 3.00:1 | No cumple para texto pequeño |
| `#DC2626` sobre `#FEE2E2` | 3.95:1 | No cumple para texto pequeño |
| `#F59E0B` sobre `#FEF3C7` | 1.93:1 | No cumple |
| `#9CA3AF` sobre `#FFFFFF` | 2.54:1 | Solo para texto deshabilitado |

A partir de esta verificación se adoptó una regla explícita: el color 600 de cada estado (`#16A34A`, `#DC2626`, `#F59E0B`) se reserva para elementos gráficos (iconos, barras de ocupación, puntos del mapa), donde el criterio aplicable es 1.4.11 con un mínimo de 3:1, mientras que el **texto** de los badges sobre fondo tintado usa la variante 700 del mismo matiz: `#15803D` sobre `#DCFCE7` (4.57:1), `#B91C1C` sobre `#FEE2E2` (5.33:1) y `#B45309` sobre `#FEF3C7` (4.51:1). El gris `#9CA3AF` se limita a placeholders y controles deshabilitados, exentos del requisito de contraste.

### 4.1.2. Web Style Guidelines

Las decisiones anteriores se materializan en estándares visuales y de interacción para interfaces web responsivas.

**Estructura y grid.** El Landing Page usa un grid de 12 columnas dentro de un contenedor de 1320 px con separación de 24 px, y alterna bloques de dos columnas (texto a la izquierda, elemento visual a la derecha) con bloques centrados de tres o cuatro tarjetas. La Web Application emplea un ancho fluido con un máximo de 1440 px y 40 px de espacio lateral; su patrón dominante es una fila superior de cuatro tarjetas de indicadores seguida de un área de contenido de dos columnas (2/3 y 1/3) que sostiene, por ejemplo, la tabla de movimientos junto al panel de alertas de acceso.

**Puntos de quiebre.** La interfaz se adapta a las dimensiones del dispositivo con cuatro puntos de quiebre:

| Punto de quiebre | Ancho | Comportamiento |
|---|---|---|
| Escritorio | ≥ 1280 px | Diseño completo: cuatro indicadores por fila y contenido a dos columnas. |
| Portátil | 1024–1279 px | Se conservan las dos columnas y se reduce el espacio lateral a 24 px. |
| Tableta | 768–1023 px | Los indicadores pasan a dos por fila y las columnas se apilan; el mapa se ubica debajo de los resultados. |
| Teléfono | < 768 px | Una sola columna, navegación colapsada en menú, filtros a ancho completo y tablas convertidas en tarjetas con pares etiqueta-valor. |

**Componentes.** El sistema define un conjunto reducido de componentes reutilizables, todos construidos sobre PrimeVue:

| Componente | Especificación |
|---|---|
| Botón primario | Fondo `#2563EB`, texto blanco 13 px peso 600, radio 8 px, relleno 12 px × 20 px. |
| Botón secundario | Fondo blanco, borde `#E5E7EB`, texto `#111827`; se usa para acciones reversibles como "Comparar" o "Cancelar reserva". |
| Campo de formulario | Altura 40 px, borde `#E5E7EB`, radio 8 px, placeholder en `#9CA3AF`, etiqueta superior de 12 px peso 600. |
| Tarjeta / panel | Superficie blanca, borde `#E5E7EB`, radio de 10 a 14 px, relleno de 20 a 24 px. |
| Tarjeta de indicador (KPI) | Etiqueta de 12 px en `#6B7280` y valor de 26 px peso 700, coloreado según la semántica del dato. |
| Tabla de datos | Encabezado de 11 px en mayúsculas sobre `#F9FAFB`, filas de 13 px separadas por líneas de 1 px en `#E5E7EB`. |
| Badge de estado | Pastilla de 999 px con el par de color semántico y texto de 11 px peso 700. |
| Chip de filtro | Pastilla con borde, etiqueta y valor seleccionado visible ("Zona: Todas", "Ordenar: Más cercano"). |
| Barra de ocupación | Riel de 6 px en `#E5E7EB` con relleno verde, ámbar o rojo según el umbral de ocupación. |

**Estados de interacción.** Cada elemento interactivo define cinco estados: normal; *hover*, que oscurece el fondo un 8 %; *focus*, con un anillo de 2 px en `#2563EB` separado 2 px del elemento, siempre visible para la navegación con teclado; *active*, con desplazamiento de 1 px; y *disabled*, con opacidad de 50 % y cursor no permitido. Las acciones que modifican datos muestran un estado de carga en el propio botón y confirman el resultado con un mensaje breve.

**Retroalimentación y estados vacíos.** Las confirmaciones se comunican con un mensaje flotante de 4 segundos ubicado en la esquina superior derecha; los errores de formulario se muestran bajo el campo afectado, en `#B91C1C`, acompañados de un icono y de la indicación de cómo corregirlos. Toda vista con contenido variable define su estado vacío con un texto que explica la situación y propone la acción siguiente, por ejemplo "Aún no tienes reservas registradas".

**Accesibilidad (a11y) e internacionalización (i18n).** La interfaz se construye con HTML semántico y se refuerza con atributos ARIA: `aria-label` en los controles que solo muestran icono, `aria-live="polite"` en los indicadores del panel de control y en la bandeja de notificaciones, `role="status"` en los mensajes de confirmación y `aria-sort` en las columnas ordenables. Toda la funcionalidad es accesible mediante teclado, con un orden de tabulación que sigue el orden visual y un enlace para saltar al contenido principal. Los textos residen en archivos de traducción para en-US y es-PE, el atributo `lang` del documento cambia con el idioma seleccionado, y los formatos de fecha, hora y moneda (S/) se resuelven con la configuración regional activa, de modo que ninguna cadena queda escrita directamente en las vistas.

## 4.2. Information Architecture

La arquitectura de información define cómo se organiza, se nombra, se busca y se recorre el contenido en los dos productos de cara al usuario. El criterio rector es que cada segmento encuentre lo que necesita sin esfuerzo: el conductor resuelve una tarea puntual y urgente (encontrar un espacio antes de salir o al llegar a la zona), mientras que el administrador supervisa una operación completa y regresa varias veces al día a las mismas vistas.

### 4.2.1. Organization Systems

**Esquemas de organización visual.** Se aplican los tres esquemas según el tipo de contenido:

| Esquema | Dónde se aplica | Sustento |
|---|---|---|
| Jerárquico (visual hierarchy) | Landing Page y panel de control del administrador | En el Landing Page, el hero concentra la propuesta de valor y los call-to-action, y las secciones descienden en importancia hasta el contacto. En el panel de control, los cuatro indicadores encabezan la vista y debajo se despliega el detalle por zona. |
| Secuencial (step-by-step) | Registro de la cuenta, flujo de reserva y registro de acceso | La reserva avanza en pasos definidos: elegir estacionamiento, programar fecha, hora y duración, revisar el total estimado y confirmar. La sección "Reservas" del Landing Page anticipa esos mismos cuatro pasos numerados. |
| Matricial | Resultados de búsqueda, mapa de espacios, tablas de movimientos y reportes | Permiten recorrer el contenido por varios criterios a la vez: distancia, tarifa o disponibilidad en la búsqueda; fila y columna en el mapa de espacios; hora, zona, método y estado en el registro de accesos. |

**Esquemas de categorización del contenido.**

| Esquema | Aplicación |
|---|---|
| Por audiencia | Es el esquema principal. El Landing Page separa los bloques "Para conductores" y "Para administradores", y ofrece planes por rol; la Web Application presenta dos conjuntos de vistas distintos según el rol autenticado. |
| Por tópicos | La navegación de cada segmento agrupa el contenido por tema: Buscar, Mis reservas, Notificaciones y Perfil en el conductor; Dashboard, Accesos, Zonas y espacios, Alertas y Reportes en el administrador. |
| Cronológico | El historial de reservas, el registro de entradas y salidas, la bandeja de notificaciones (agrupada en "Hoy" y "Ayer") y el reporte de ingresos por día ordenan del evento más reciente al más antiguo. |
| Alfabético | Se reserva para listas auxiliares extensas y de valor equivalente, como el selector de distrito en los filtros de zonas. |

Adicionalmente, la información operativa se ordena por **severidad**: las alertas activas preceden a las resueltas y, dentro de las activas, las de severidad alta encabezan la lista.

### 4.2.2. Labeling Systems

Las etiquetas se redactan con el mínimo número de palabras, emplean el vocabulario del dominio definido en el Ubiquitous Language y se mantienen idénticas en todos los productos, de modo que el visitante que leyó "Reservas anticipadas" en el Landing Page encuentre "Mis reservas" en la aplicación sin ambigüedad.

| Etiqueta | Producto | Contenido que representa y asociación que produce |
|---|---|---|
| Buscar | Web Application (conductor) | Buscador por dirección o zona, resultados y mapa de disponibilidad. |
| Mis reservas | Web Application (conductor) | Reserva vigente en la parte superior e historial con sus estados. |
| Notificaciones | Web Application (conductor) | Avisos de confirmación, recordatorio, tiempo restante, ingreso y salida. |
| Perfil | Web Application (ambos) | Datos personales, rol, antigüedad y acciones de cuenta. |
| Dashboard | Web Application (administrador) | Indicadores del día y ocupación en vivo por zona. |
| Accesos | Web Application (administrador) | Registro digital de entradas y salidas y alertas de acceso. |
| Zonas y espacios | Web Application (administrador) | Alta y edición de zonas y mapa de estado de cada espacio. |
| Alertas | Web Application (administrador) | Situaciones que requieren atención y su resolución. |
| Reportes | Web Application (administrador) | Ocupación, ingresos, reservas completadas y exportación. |
| Zona | Ambos | Área de estacionamiento operada por un administrador, con dirección, tarifa y espacios propios (por ejemplo, "Zona A — Miraflores"). |
| Espacio | Ambos | Plaza individual identificada con un código ("P-14"). |
| Disponible / Ocupado / Mantenimiento | Web Application | Estado de un espacio en el mapa. |
| Activa / Llena / Mantenimiento | Web Application | Estado operativo de una zona. |
| Reservada / Finalizada / Cancelada | Web Application | Estado de una reserva. |
| Completado / En curso / Revisión / Rechazado | Web Application | Estado de un movimiento de acceso. |
| Quiénes somos, Beneficios, Funcionalidades, Precios, Testimonios, FAQ, Contacto | Landing Page | Secciones del sitio informativo, ancladas desde la barra superior. |
| Buscar estacionamiento / Soy administrador | Landing Page | Call-to-action que derivan a cada segmento a su vista inicial en la aplicación. |

Se evitan de forma deliberada los términos genéricos y las abreviaturas ambiguas; por ejemplo, se usa "Tiempo prom. de resolución" solo cuando la restricción de espacio lo exige y siempre acompañado del valor con su unidad ("6 min").

### 4.2.3. SEO Tags and Meta Tags

El Landing Page es el producto orientado a la captación, por lo que concentra el trabajo de posicionamiento; las vistas de la Web Application son privadas y se marcan como no indexables, conservando los metadatos necesarios para la correcta presentación en el navegador.

**Landing Page (`index.html`):**

```html
<title>EasyPark | Gestión de estacionamientos en tiempo real</title>
<meta name="description" content="EasyPark conecta a conductores que buscan espacio con administradores que necesitan controlar su ocupación, ingresos y reportes desde un solo lugar.">
<meta name="keywords" content="estacionamiento, parking, reserva de estacionamiento, disponibilidad en tiempo real, gestión de estacionamientos, control de accesos, Lima">
<meta name="author" content="ApexCode - EasyPark">
<meta name="robots" content="index, follow">
<meta property="og:title" content="EasyPark | Menos vueltas buscando, más control al administrar">
<meta property="og:description" content="Encuentra y reserva estacionamiento en segundos, o digitaliza la operación de tu estacionamiento con ocupación en vivo, alertas y reportes.">
<meta property="og:type" content="website">
<meta property="og:locale" content="es_PE">
<meta property="og:image" content="https://easypark.pe/assets/og-cover.png">
<meta name="twitter:card" content="summary_large_image">
<link rel="canonical" href="https://easypark.pe/">
```

| Página / vista | Title | Description | Keywords | Robots |
|---|---|---|---|---|
| Landing Page (inicio) | EasyPark \| Gestión de estacionamientos en tiempo real | EasyPark conecta a conductores que buscan espacio con administradores que necesitan controlar su ocupación, ingresos y reportes desde un solo lugar. | estacionamiento, reserva de estacionamiento, disponibilidad en tiempo real, gestión de estacionamientos | index, follow |
| Landing Page — Para conductores | Reserva tu estacionamiento en segundos \| EasyPark | Compara zonas cercanas por precio y disponibilidad, y asegura tu espacio con anticipación desde el navegador. | reservar estacionamiento, estacionamiento cerca de mí, tarifas de estacionamiento | index, follow |
| Landing Page — Para administradores | Digitaliza la gestión de tu estacionamiento \| EasyPark | Controla la ocupación en vivo, registra accesos sin papeleo y recibe alertas automáticas de capacidad y permanencia. | software de estacionamiento, control de accesos, reportes de ocupación | index, follow |
| Landing Page — Precios | Planes de EasyPark para conductores y administradores | La cuenta de conductor es gratuita; los administradores eligen el plan según el tamaño de su operación. | precios estacionamiento, plan starter, plan pro | index, follow |
| Web Application — Inicio de sesión | Iniciar sesión \| EasyPark | Accede a tu cuenta de conductor o administrador de EasyPark. | — | noindex, nofollow |
| Web Application — Buscar | Buscar estacionamientos \| EasyPark | Encuentra disponibilidad cerca de tu destino. | — | noindex, nofollow |
| Web Application — Mis reservas | Mis reservas \| EasyPark | Consulta tu reserva activa e historial. | — | noindex, nofollow |
| Web Application — Panel de control | Panel de control \| EasyPark Admin | Visión general de tu estacionamiento en tiempo real. | — | noindex, nofollow |
| Web Application — Reportes | Reportes y analítica \| EasyPark Admin | Desempeño de tus zonas de estacionamiento en el período seleccionado. | — | noindex, nofollow |

Complementan estas decisiones el atributo `lang` del documento, que acompaña al idioma activo (en-US o es-PE), las etiquetas `hreflang` entre ambas versiones, el uso de un único `<h1>` por página y la incorporación de datos estructurados `schema.org/SoftwareApplication` en el Landing Page.

### 4.2.4. Searching Systems

La búsqueda es el corazón de la experiencia del conductor y un apoyo operativo para el administrador; en ambos casos el objetivo es evitar que la persona se pierda entre el volumen de información.

| Vista | Campo de búsqueda | Filtros | Presentación de resultados |
|---|---|---|---|
| Buscar estacionamientos (conductor) | "Buscar dirección o zona… (Ej. Miraflores)" | Disponibilidad, Tarifa y Ordenar (Más cercano, Menor tarifa, Mejor calificación) | Lista de tarjetas con nombre, distancia, espacios libres, calificación y tarifa por hora, sincronizada con los marcadores del mapa; el encabezado informa el total ("12 estacionamientos encontrados"). |
| Mis reservas (conductor) | — | Estado de la reserva y rango de fechas | Reserva activa destacada en la parte superior e historial en tabla ordenada de la más reciente a la más antigua. |
| Accesos (administrador) | "Buscar por placa o usuario…" | Zona y rango de fechas (con "Hoy" por defecto) | Tabla de movimientos con hora, tipo, zona y espacio, usuario y placa, método y estado. |
| Zonas y espacios (administrador) | "Buscar zona por nombre o distrito…" | Estado y Distrito | Tabla de zonas con capacidad, ocupados, estado y acciones, más el mapa de espacios de la zona seleccionada. |
| Alertas (administrador) | — | Estado, Zona y Tipo | Lista ordenada por severidad y antigüedad, con la acción "Resolver" en cada fila. |
| Reportes (administrador) | — | Rango de fechas y Zona | Indicadores del período, gráficos de ocupación e ingresos y resumen por zona. |

El comportamiento común a todas las búsquedas es el siguiente: los filtros se aplican de inmediato y muestran el valor seleccionado en el propio chip; la combinación de filtros y término de búsqueda se refleja en la URL, de modo que un resultado pueda compartirse o recuperarse al volver; cuando no existen coincidencias se presenta un estado vacío que explica el motivo y ofrece la acción de limpiar los filtros; y la búsqueda del conductor tolera errores menores de escritura y acentuación en los nombres de zona y distrito.

### 4.2.5. Navigation Systems

**Landing Page.** La navegación es horizontal y persistente. La barra superior fija contiene el logotipo, las anclas a las siete secciones del sitio y dos acciones de cuenta: "Iniciar sesión" (secundaria) y "Regístrate gratis" (primaria). El recorrido está diseñado para descender desde la propuesta de valor general hacia el contenido específico de cada segmento y cerrar en la conversión: hero, quiénes somos, beneficios comunes, bloque para conductores, bloque para administradores, funcionalidades, flujo de reserva, gestión para administradores, tecnología, testimonios, precios, preguntas frecuentes, contacto y llamado final a la acción. El pie de página repite los enlaces agrupados en Producto, Compañía y Cuenta, e incluye los términos y la política de privacidad.

**Vínculo entre productos.** Todos los call-to-action dirigen al usuario a la vista correspondiente de la Web Application según su segmento: "Buscar estacionamiento" y el plan Conductor conducen a la vista Buscar; "Soy administrador", "Empezar ahora" y "Hablar con ventas" conducen al Panel de control o al registro del plan elegido; "Iniciar sesión" y "Acceder a la aplicación" conducen al inicio de sesión. Tras autenticarse, la aplicación resuelve la vista inicial según el rol de la cuenta.

**Web Application.** La navegación principal también es horizontal y se mantiene fija en la parte superior, con un máximo de cinco elementos por segmento para reducir la carga cognitiva. El elemento activo se distingue por color primario y peso 600. A la derecha aparece la identidad de la persona autenticada y su avatar, que da acceso al perfil y al cierre de sesión.

| Segmento | Elementos de navegación | Vista inicial |
|---|---|---|
| Conductor | Buscar · Mis reservas · Notificaciones · Perfil | Buscar estacionamientos |
| Administrador y personal operativo | Dashboard · Accesos · Zonas y espacios · Alertas · Reportes | Panel de control |

Complementan la navegación principal tres mecanismos: la **navegación contextual**, que enlaza elementos relacionados entre vistas (una alerta del panel abre la vista Alertas filtrada por esa zona; una zona del mapa abre su detalle); la **navegación de retorno**, con el control "← Volver a resultados" en el detalle del estacionamiento, que preserva los filtros aplicados; y los **atajos de acción** situados en el encabezado de cada vista ("Escanear código", "+ Nueva zona", "Exportar reporte", "Marcar todas como leídas"), que anticipan la tarea más frecuente. En teléfono, la navegación principal se colapsa en un menú desplegable y las acciones del encabezado se mantienen visibles por ser el objetivo principal de la visita.

## 4.3. Landing Page UI Design

El Landing Page traduce las decisiones de estilo y de arquitectura de información en una página única de catorce secciones. La estructura responde a dos necesidades simultáneas: explicar el modelo de negocio a un visitante que no conoce el producto y separar con claridad la propuesta para cada segmento objetivo, de modo que el call-to-action correcto esté siempre a la vista. Por eso el recorrido alterna secciones comunes (beneficios, funcionalidades, testimonios) con secciones dirigidas a un solo segmento ("Para conductores", "Para administradores"), y ofrece dos acciones distintas desde el hero.

### 4.3.1. Landing Page Wireframe

El wireframe de baja fidelidad define la retícula, el orden de lectura y la jerarquía de cada sección antes de introducir color y tipografía definitivos.

![Wireframe del Landing Page para navegador de escritorio](../assets/images/landing-wireframe%202.png)

**Figura 4.2.** Wireframe del Landing Page (escritorio, 1440 px).

La propuesta se apoya en los principios y elementos de diseño de la siguiente manera:

- **Jerarquía visual.** El hero ocupa la primera pantalla completa con un titular de dos líneas, un párrafo de apoyo, dos botones de distinto peso visual y tres cifras de respaldo. La acción primaria ("Buscar estacionamiento") se distingue de la secundaria ("Soy administrador") por relleno sólido frente a contorno, no solo por color.
- **Proximidad y agrupación.** Cada bloque de beneficio agrupa icono, título y descripción a menos de 12 px de separación interna, mientras que las secciones se separan 80 px entre sí, lo que permite reconocer los grupos sin recurrir a líneas divisorias.
- **Alineación y retícula.** Todo el contenido se alinea a un grid de 12 columnas dentro de un contenedor de 1320 px. Las secciones de dos columnas mantienen el texto a la izquierda y el elemento visual a la derecha, y alternan el orden en "Para administradores" para evitar la monotonía sin romper la retícula.
- **Repetición.** Las secciones comparten la misma estructura: eyebrow en pastilla, título, subtítulo y contenido. Esa repetición permite que el visitante anticipe dónde encontrar la información en cada bloque.
- **Contraste y ritmo.** Los fondos alternan entre blanco y gris hielo, y las secciones de tecnología y del llamado final utilizan fondo oscuro y fondo azul de marca respectivamente, marcando el cierre del recorrido.
- **Diseño inclusivo.** El wireframe reserva espacio para textos alternativos y descripciones visibles junto a cada elemento gráfico, define un solo `<h1>` y un orden de encabezados descendente, evita transmitir información únicamente por color (los planes se distinguen además por la etiqueta "Más elegido" y por el borde) y contempla áreas de toque de al menos 44 × 44 px en los controles.
- **Arquitectura de información.** El orden de las secciones refleja el esquema jerárquico descrito en 4.2.1 y la barra superior repite las mismas etiquetas definidas en 4.2.2, de modo que el ancla y la sección de destino coincidan siempre en su denominación.

En anchos menores a 768 px, el mismo wireframe se resuelve en una sola columna: la navegación se colapsa en un menú desplegable, el elemento visual de cada bloque de dos columnas se ubica debajo del texto, las tarjetas de beneficios y funcionalidades pasan a una por fila, el comparativo de planes se apila comenzando por el plan destacado, y los dos call-to-action del hero ocupan el ancho completo, apilados y separados 12 px.

### 4.3.2. Landing Page Mock-up

El mock-up incorpora el sistema de diseño completo: paleta, tipografía Inter, escala de espaciado, radios e iconografía lineal.

![Mock-up del Landing Page para navegador de escritorio](../assets/images/landing-mockup.png)

**Figura 4.3.** Mock-up del Landing Page (escritorio, 1440 px).

Las decisiones visibles en la propuesta de alta fidelidad son las siguientes:

- **Hero.** El titular combina el peso 800 a 48 px con un cambio de color en la segunda línea (`#111827` y `#2563EB`), que separa visualmente la promesa dirigida al conductor de la dirigida al administrador. A la derecha, una representación del producto sobre el azul de marca muestra una tarjeta de zona y un indicador de ocupación, anticipando la interfaz real de la aplicación.
- **Prueba de valor.** Las cifras "120+ estacionamientos activos", "18,400+ reservas completadas" y "4.8 de calificación promedio" se presentan bajo los botones, en tamaño 26 px con descriptor en gris secundario.
- **Secciones por segmento.** El bloque "Para conductores" utiliza tintes verdes para su elemento visual y el bloque "Para administradores" tintes azules, reforzando la separación de audiencias sin introducir colores ajenos al sistema.
- **Funcionalidades y flujo de reserva.** Seis tarjetas resumen las capacidades reales del producto, y una secuencia de cuatro pasos numerados explica el flujo de reserva con la misma redacción que después encuentra el usuario en la aplicación.
- **Transparencia sobre la tecnología.** La sección "Integración progresiva con sensores IoT", sobre fondo oscuro, aclara que la solución opera al 100 % con registro manual desde el primer día y que los sensores son opcionales. Esta decisión responde directamente a una de las objeciones detectadas en las entrevistas con administradores.
- **Testimonios y planes.** Los testimonios identifican el segmento de cada persona; el comparativo de planes marca el plan recomendado con la etiqueta "Más elegido", borde azul y botón primario, mientras que los otros dos usan botones secundarios.
- **Preguntas frecuentes y contacto.** El acordeón resuelve las dudas más frecuentes (necesidad de sensores, costo para conductores, cancelación de reservas y cálculo de alertas) y el formulario de contacto pide únicamente nombre, correo y mensaje.
- **Cierre y pie de página.** El bloque final, sobre azul de marca, repite las dos acciones de conversión, y el pie agrupa los enlaces en Producto, Compañía y Cuenta, con los datos de contacto y los enlaces a términos y privacidad.

## 4.4. Web Applications UX/UI Design

Esta sección presenta la propuesta visual y de interacción de la Web Application. La aplicación es única y resuelve los dos segmentos mediante rutas protegidas por rol: al autenticarse, el conductor llega a "Buscar estacionamientos" y el administrador al "Panel de control". Ambas experiencias comparten el mismo sistema de diseño, la misma barra de navegación superior y los mismos patrones de tabla, tarjeta y badge de estado; cambian las tareas, no el lenguaje visual.

### 4.4.1. Web Applications Wireframes

Los wireframes de baja fidelidad definen la estructura de once vistas. Se presentan primero las vistas comunes y del segmento conductor, y luego las del segmento administrador.

![Wireframe de la vista de inicio de sesión](../assets/images/login-wireframe%203.png)

**Figura 4.4.** Wireframe — Inicio de sesión (vista compartida).

Tarjeta centrada de 380 px con marca, título, campos de correo y contraseña, opción de recordar sesión, recuperación de contraseña y acceso al registro. Al ser el punto de entrada para los dos segmentos, no anticipa ninguna navegación de rol.

![Wireframe de la vista Buscar estacionamientos](../assets/images/C1-conductor-home-wireframe%202.png)

**Figura 4.5.** Wireframe — Buscar estacionamientos (conductor).

Encabezado con título y descriptor, buscador a ancho completo y tres filtros alineados a la derecha. El contenido se divide en dos columnas: resultados en lista a la izquierda y mapa a la derecha, ambos a la misma altura para que la persona relacione cada resultado con su ubicación.

![Wireframe de la vista Programar reserva](../assets/images/conductor-reservar-wireframe%202.png)

**Figura 4.6.** Wireframe — Programar reserva (conductor).

Formulario a la izquierda con la zona seleccionada, fecha, hora de inicio, duración y placa; resumen de la reserva a la derecha con el total estimado y la confirmación. La disposición mantiene visible el costo mientras la persona modifica los datos.

![Wireframe de la vista Mis reservas](../assets/images/conductor-misreservas-wireframe%201.png)

**Figura 4.7.** Wireframe — Mis reservas (conductor).

Panel superior destacado para la reserva vigente, con su acción de cancelación, y tabla inferior con el historial. La separación evita confundir lo que está en curso con lo ya ocurrido.

![Wireframe de la vista Notificaciones](../assets/images/conductor-notificaciones-wireframe%202.png)

**Figura 4.8.** Wireframe — Notificaciones (conductor).

Lista de avisos con icono, título, descripción y hora, agrupada por día, y acción "Marcar todas como leídas" en el encabezado.

![Wireframe de la vista Mi perfil](../assets/images/perfil-wireframe%202.png)

**Figura 4.9.** Wireframe — Mi perfil (vista compartida).

Tarjeta de identidad, panel de información personal en dos columnas y barra inferior de acciones. La vista es común a los dos segmentos y solo varía el contenido del rol.

![Wireframe del panel de control](../assets/images/admin-dashboard-wireframe%202.png)

**Figura 4.10.** Wireframe — Panel de control (administrador).

Fila de cuatro indicadores, panel de ocupación por zona con barras de progreso y panel lateral de alertas activas. Responde a la pregunta operativa inicial: qué tan lleno está, cuánto se ha recaudado y qué requiere atención.

![Wireframe de la vista Accesos y registro digital](../assets/images/admin-accesos-wireframe%202.png)

**Figura 4.11.** Wireframe — Accesos y registro digital (administrador).

Indicadores del día, buscador por placa o usuario con filtros de zona y fecha, tabla de entradas y salidas y panel lateral de alertas de acceso. La acción "Escanear código" se ubica en el encabezado por ser la tarea más frecuente.

![Wireframe de la vista Zonas y espacios](../assets/images/admin-zonas-wireframe%202.png)

**Figura 4.12.** Wireframe — Zonas y espacios (administrador).

Buscador y filtros, tabla de zonas con capacidad, ocupados, estado y acciones, y mapa de espacios de la zona seleccionada en una cuadrícula de diez columnas.

![Wireframe de la vista Alertas](../assets/images/admin-alertas-wireframe%202.png)

**Figura 4.13.** Wireframe — Alertas (administrador).

Tres indicadores de gestión, filtros por estado, zona y tipo, y lista de alertas con la acción "Resolver" en cada fila.

![Wireframe de la vista Reportes y analítica](../assets/images/A5-admin-reportes-wireframe%202.png)

**Figura 4.14.** Wireframe — Reportes y analítica (administrador).

Filtros de período y zona, cuatro indicadores del período, dos áreas reservadas para gráficos y tabla de resumen por zona, con la acción de exportación en el encabezado.

La vista "Detalle del estacionamiento" no cuenta con wireframe independiente porque reutiliza la estructura de dos columnas ya validada en "Programar reserva"; su especificación se resolvió directamente en alta fidelidad (Figura 4.24). En todos los wireframes se aplican los mismos criterios de diseño inclusivo descritos para el Landing Page: etiquetas visibles en cada campo, información de estado acompañada de texto, orden de lectura coincidente con el orden de tabulación y áreas de acción suficientemente amplias.

### 4.4.2. Web Applications Wireflow Diagrams

Los wireflows encadenan los wireframes de baja fidelidad siguiendo la ruta típica de cada objetivo de usuario. Cada paso corresponde a una pantalla y cada flecha indica la interacción que provoca la transición. Antes de construirlos, el equipo definió los *task flows* de cada objetivo para acordar la secuencia de pasos, y luego los representó con las pantallas ya diseñadas.

**WF-01. Reservar un espacio con anticipación.** *User goal:* como conductor, asegurar un espacio antes de salir hacia el destino.

![Wireflow de reserva anticipada](../assets/images/wireflow-01-reservar.png)

**Figura 4.15.** WF-01 — Conductor: reservar un espacio con anticipación.

El flujo parte de la búsqueda por zona con los filtros aplicados, continúa en el formulario de programación —donde el resumen recalcula el total estimado cada vez que cambia la duración— y termina en "Mis reservas", pantalla que refleja el nuevo estado con la reserva vigente en la parte superior. El cambio de estado se representa con una pantalla adicional, no con una anotación sobre la pantalla anterior.

**WF-02. Cancelar una reserva vigente.** *User goal:* como conductor, liberar el espacio que ya no se utilizará.

![Wireflow de cancelación de reserva](../assets/images/wireflow-02-cancelar.png)

**Figura 4.16.** WF-02 — Conductor: cancelar una reserva vigente.

La cancelación se confirma en un diálogo intermedio para evitar acciones accidentales; al aceptar, el espacio se libera, la reserva pasa al historial con estado "Cancelada" y el aviso correspondiente queda registrado en la bandeja de notificaciones.

**WF-03. Iniciar sesión y revisar la cuenta.** *User goal:* como conductor, entrar a la aplicación y verificar los datos del perfil.

![Wireflow de acceso y perfil](../assets/images/wireflow-03-acceso.png)

**Figura 4.17.** WF-03 — Conductor: iniciar sesión y revisar la cuenta.

El flujo evidencia la continuidad entre el Landing Page y la aplicación: el call-to-action del sitio informativo conduce al inicio de sesión y, una vez validadas las credenciales, la aplicación resuelve la vista inicial según el rol de la cuenta.

**WF-04. Registrar el ingreso de un vehículo.** *User goal:* como administrador o personal operativo, mantener actualizada la ocupación al recibir un vehículo.

![Wireflow de registro de acceso](../assets/images/wireflow-04-accesos.png)

**Figura 4.18.** WF-04 — Administrador: registrar el ingreso de un vehículo.

Desde el panel de control se accede a "Accesos", se escanea el código o se registra el movimiento de forma manual, y tanto la tabla como los indicadores del día y la ocupación de la zona quedan actualizados.

**WF-05. Administrar zonas y espacios.** *User goal:* como administrador, mantener al día la capacidad y la clasificación de los espacios.

![Wireflow de gestión de zonas](../assets/images/wireflow-05-zonas.png)

**Figura 4.19.** WF-05 — Administrador: administrar zonas y espacios.

**WF-06. Atender una alerta activa.** *User goal:* como administrador, resolver las situaciones que requieren atención.

![Wireflow de atención de alertas](../assets/images/wireflow-06-alertas.png)

**Figura 4.20.** WF-06 — Administrador: atender una alerta activa.

**WF-07. Analizar el desempeño y exportar el reporte.** *User goal:* como administrador, sustentar decisiones con datos históricos.

![Wireflow de reportes](../assets/images/wireflow-07-reportes.png)

**Figura 4.21.** WF-07 — Administrador: analizar el desempeño y exportar el reporte.

En los tres últimos flujos se repite un mismo patrón de navegación: el panel de control funciona como punto de partida y origen de la navegación contextual, y cada vista especializada resuelve la tarea completa sin exigir pasos adicionales fuera de ella.

### 4.4.3. Web Applications Mock-ups

Los mock-ups aplican el sistema de diseño a cada una de las vistas especificadas. Se conservan la estructura y la jerarquía definidas en los wireframes, y se incorporan color semántico, tipografía, iconografía lineal y datos representativos del dominio.

![Mock-up de la vista de inicio de sesión](../assets/images/login-mockup%202.png)

**Figura 4.22.** Mock-up — Inicio de sesión.

El descriptor "Accede a tu cuenta de conductor o administrador" anticipa que una sola puerta de entrada sirve a los dos segmentos. El botón primario ocupa el ancho de la tarjeta y el enlace de recuperación se diferencia por color y peso, no solo por subrayado.

![Mock-up de la vista Buscar estacionamientos](../assets/images/C1-conductor-home-mockup%202.png)

**Figura 4.23.** Mock-up — Buscar estacionamientos (conductor).

Cada resultado muestra distancia, espacios libres, calificación y tarifa por hora. La disponibilidad se codifica con un punto de color acompañado siempre de texto ("12 libres", "Zona llena"), y los marcadores del mapa replican ese mismo color, de modo que lista y mapa se leen como un solo conjunto.

![Mock-up del detalle del estacionamiento](../assets/images/C2-conductor-detalle-mockup%202.png)

**Figura 4.24.** Mock-up — Detalle del estacionamiento (conductor).

La vista resuelve la decisión de compra: precio, distancia y disponibilidad se presentan como tres datos destacados; las características se expresan en chips con icono y texto; y el panel derecho ofrece alternativas comparables antes de la acción principal "Reservar espacio".

![Mock-up de la vista Programar reserva](../assets/images/C3-conductor-reservar-mockup%202.png)

**Figura 4.25.** Mock-up — Programar reserva (conductor).

El resumen desglosa tarifa por hora, duración y total estimado con el valor en 26 px, y la leyenda "Recibirás una confirmación al instante" fija la expectativa del resultado antes de confirmar.

![Mock-up de la vista Mis reservas](../assets/images/conductor-misreservas-mockup%202.png)

**Figura 4.26.** Mock-up — Mis reservas (conductor).

La reserva vigente se distingue por una superficie con tinte azul y el badge "Reservada"; el historial emplea los badges "Finalizada" y "Cancelada" con el par de color semántico correspondiente, y los campos sin valor se representan con un guion en lugar de dejarse vacíos.

![Mock-up de la vista Notificaciones](../assets/images/conductor-notificaciones-mockup%202.png)

**Figura 4.27.** Mock-up — Notificaciones (conductor).

Los avisos se agrupan bajo los encabezados "Hoy" y "Ayer", y el icono de cada uno adopta el color del tipo de evento: ámbar para el tiempo restante, verde para las confirmaciones de ingreso y salida, y azul para la reserva y el recordatorio.

![Mock-up de la vista Mi perfil](../assets/images/perfil-mockup%202.png)

**Figura 4.28.** Mock-up — Mi perfil.

El rol se comunica con un badge azul junto al nombre y se repite como dato dentro de la información personal. Las acciones se ubican en una barra inferior, separadas del contenido de solo lectura.

![Mock-up del panel de control](../assets/images/admin-dashboard-mockup%202.png)

**Figura 4.29.** Mock-up — Panel de control (administrador).

Cada indicador adopta el color de su significado: la recaudación en color neutro de alto contraste, las alertas activas en rojo y los espacios libres en verde. Las barras de ocupación por zona cambian de verde a ámbar y a rojo según el umbral, y el porcentaje se muestra siempre en texto junto a la barra.

![Mock-up de la vista Accesos y registro digital](../assets/images/admin-accesos-mockup%202.png)

**Figura 4.30.** Mock-up — Accesos y registro digital (administrador).

La tabla distingue el método de registro con icono y etiqueta ("QR" o "Manual") y el estado con los badges "Completado", "En curso", "Revisión" y "Rechazado". El panel lateral describe cada incidencia y su antigüedad, con un punto de color que codifica la severidad.

![Mock-up de la vista Zonas y espacios](../assets/images/admin-zonas-mockup%203.png)

**Figura 4.31.** Mock-up — Zonas y espacios (administrador).

El mapa de espacios muestra el código de cada plaza sobre un fondo tintado según su estado y va acompañado de una leyenda explícita (Libre, Ocupado, Mantenimiento), de modo que el estado nunca dependa solo del color.

![Mock-up de la vista Alertas](../assets/images/admin-alertas-mockup%202.png)

**Figura 4.32.** Mock-up — Alertas (administrador).

Cada alerta presenta icono, título, zona y espacio afectados, antigüedad, badge de estado y la acción "Resolver". Las alertas ya resueltas permanecen en la lista con su badge verde y sin acción disponible, lo que deja constancia de la gestión realizada.

![Mock-up de la vista Reportes y analítica](../assets/images/admin-reportes-mockup%202.png)

**Figura 4.33.** Mock-up — Reportes y analítica (administrador).

El gráfico de barras reutiliza el color semántico de ocupación por zona y el gráfico de línea muestra la evolución de ingresos del período. La tabla inferior consolida espacios, ocupación promedio, ingresos e incidencias por zona, y el botón "Exportar reporte" se mantiene en el encabezado.

### 4.4.4. Web Applications User Flow Diagrams

Los user flows se derivan de los wireflows y los completan en dos aspectos: emplean los mock-ups de alta fidelidad y explicitan, junto a la ruta esperada (*happy path*), las rutas alternativas (*unhappy paths*) que el sistema debe resolver. Cada diagrama enuncia el objetivo de usuario, la secuencia de pantallas y la condición que desvía el flujo.

**UF-01. Buscar, comparar y elegir un estacionamiento.** *User goal:* como conductor, encontrar un espacio disponible cerca del destino y comparar alternativas antes de decidir.

![User flow de búsqueda y comparación](../assets/images/userflow-01-buscar.png)

**Figura 4.34.** UF-01 — Conductor: buscar, comparar y elegir un estacionamiento.

Ruta esperada: la persona ingresa la zona de destino, aplica los filtros de disponibilidad y tarifa, ordena por cercanía y abre el detalle de una zona. Rutas alternativas: si la búsqueda no arroja coincidencias, se muestra el estado vacío con la sugerencia de ampliar el radio o quitar filtros; si la zona elegida está llena, la acción de reserva se deshabilita y se ofrecen las alternativas comparables del panel derecho.

**UF-02. Reservar y confirmar un espacio.** *User goal:* como conductor, asegurar el espacio con anticipación y recibir la confirmación.

![User flow de reserva](../assets/images/userflow-02-reservar.png)

**Figura 4.35.** UF-02 — Conductor: reservar y confirmar un espacio.

Ruta esperada: detalle del estacionamiento, programación de fecha, hora, duración y placa, y confirmación con el total estimado. Rutas alternativas: datos incompletos o placa con formato inválido impiden habilitar la confirmación y marcan el campo afectado; si la disponibilidad se agota entre la consulta y la confirmación, la solicitud se rechaza y el sistema devuelve a la persona a la búsqueda con el aviso correspondiente.

**UF-03. Consultar, cancelar y seguir la reserva.** *User goal:* como conductor, verificar que la reserva sigue vigente, cancelarla si ya no la usará y mantenerse informado.

![User flow de seguimiento de la reserva](../assets/images/userflow-03-reserva-activa.png)

**Figura 4.36.** UF-03 — Conductor: consultar, cancelar y seguir la reserva.

Ruta esperada: consulta de la reserva vigente, cancelación con confirmación y revisión de los avisos de recordatorio, tiempo restante y vencimiento. Rutas alternativas: una reserva que ya inició no puede cancelarse y el sistema informa la restricción conservando el estado; si no existen avisos pendientes, la bandeja presenta su estado vacío.

**UF-04. Acceso a la aplicación y gestión de la cuenta.** *User goal:* como conductor, iniciar sesión y mantener actualizada su información.

![User flow de acceso y perfil](../assets/images/userflow-04-cuenta.png)

**Figura 4.37.** UF-04 — Conductor: acceso a la aplicación y gestión de la cuenta.

Ruta esperada: inicio de sesión, llegada a la vista inicial del rol y consulta o edición del perfil. Ruta alternativa: ante credenciales inválidas se informa el error sin precisar cuál de los dos datos falló, por seguridad, y se conserva el correo ingresado para no repetir el trabajo.

**UF-05. Supervisar la operación y registrar accesos.** *User goal:* como administrador o personal operativo, conocer el estado del estacionamiento y registrar el movimiento de los vehículos.

![User flow de supervisión y accesos](../assets/images/userflow-05-supervision.png)

**Figura 4.38.** UF-05 — Administrador: supervisar la operación y registrar accesos.

Ruta esperada: lectura de los indicadores del panel, ingreso a "Accesos" y registro del movimiento por código QR. Rutas alternativas: si la placa no coincide con ninguna registrada, o si el vehículo intenta ingresar sin reserva vigente, el movimiento queda en estado "Revisión" o "Rechazado" y se emite la alerta de acceso correspondiente.

**UF-06. Administrar la capacidad y atender alertas.** *User goal:* como administrador, mantener la configuración de zonas y espacios y resolver las incidencias.

![User flow de zonas y alertas](../assets/images/userflow-06-zonas-alertas.png)

**Figura 4.39.** UF-06 — Administrador: administrar la capacidad y atender alertas.

Ruta esperada: alta o edición de una zona, actualización del estado de los espacios y resolución de las alertas activas. Rutas alternativas: un código de espacio duplicado dentro de la misma zona se rechaza conservando la información previa; una alerta ya resuelta por otra persona mantiene su estado y el sistema informa el cambio.

**UF-07. Analizar el desempeño por período.** *User goal:* como administrador, evaluar la operación con datos históricos y exportar el resultado.

![User flow de reportes](../assets/images/userflow-07-reportes.png)

**Figura 4.40.** UF-07 — Administrador: analizar el desempeño por período.

Ruta esperada: selección del rango de fechas y de la zona, lectura de los indicadores y gráficos, y exportación del reporte. Ruta alternativa: un período sin registros presenta el estado vacío correspondiente y la exportación permanece deshabilitada.

## 4.5. Web Applications Prototyping

El prototipo de interfaz se construyó en Figma sobre los mock-ups descritos, con simulación de interacción y navegación para navegador de escritorio y de teléfono, siguiendo las rutas definidas en los user flows.

Los criterios que guiaron las decisiones de interacción fueron los siguientes:

- **Correspondencia con el sistema de navegación.** La barra superior se comporta como un componente persistente en todas las pantallas del prototipo; cada elemento conduce a la vista correspondiente del rol activo y refleja el estado activo, tal como se especificó en 4.2.5.
- **Transiciones que preservan el contexto.** El paso de la lista de resultados al detalle y el retorno mediante "← Volver a resultados" conservan los filtros aplicados, de modo que la comparación entre alternativas no obligue a rehacer la búsqueda.
- **Confirmación explícita de las acciones irreversibles.** La cancelación de una reserva y la eliminación de una zona se resuelven con un diálogo modal de confirmación; las demás acciones responden con un mensaje breve de resultado.
- **Retroalimentación inmediata.** Los cambios en la duración de la reserva actualizan el total estimado en el mismo momento, y el registro de un acceso actualiza la tabla y los indicadores sin recargar la vista.
- **Selección de tipos de interacción.** Se emplean desplegables para los filtros de valor único, entrada de texto con sugerencias para la búsqueda de zonas, cuadrícula seleccionable para el mapa de espacios y tablas con ordenamiento por columna para los registros históricos.
- **Equivalencia entre escritorio y teléfono.** El prototipo de teléfono conserva todas las tareas y reordena el contenido en una sola columna, con la navegación colapsada y las acciones principales fijas en el encabezado.

| Producto | Prototipo | Enlace |
|---|---|---|
| Landing Page (escritorio y teléfono) | Recorrido por las catorce secciones y verificación de los call-to-action hacia la aplicación | [Archivo de diseño del proyecto](https://www.figma.com/design/kNri7YrOA48AbqzttpgeZw/apex-code?node-id=48-3) |
| Web Application — segmento conductor | Búsqueda, detalle, reserva, cancelación, notificaciones y perfil | [Archivo de diseño del proyecto](https://www.figma.com/design/kNri7YrOA48AbqzttpgeZw/apex-code?node-id=48-3) |
| Web Application — segmento administrador | Panel de control, accesos, zonas y espacios, alertas y reportes | [Archivo de diseño del proyecto](https://www.figma.com/design/kNri7YrOA48AbqzttpgeZw/apex-code?node-id=48-3) |

El archivo de diseño reúne los artefactos de interfaz de la Landing Page y la Web Application. Los enlaces identifican el archivo compartido cuando no se dispone de un punto de inicio independiente del prototipo.

Link del video: [https://lix.li/gflIy](https://lix.li/gflIy)

![Web Prototyping.PNG](../assets/images/Web%20Prototyping.PNG)

El archivo de Figma enlazado reúne los artefactos de diseño del proyecto. El acceso a un archivo de diseño no acredita por sí mismo la existencia de un enlace independiente a cada recorrido interactivo.

## 4.6. Domain-Driven Software Architecture

Partiendo del Big Picture EventStorming del Capítulo II, el equipo profundizó el modelado del dominio hasta identificar agregados, comandos, eventos, políticas y modelos de lectura, y a partir de ellos delimitó los bounded contexts de la solución. El modelo identifica ocho bounded contexts —Identity and Access Management, Profiles and Vehicles, Parking Management, Reservations, Access Control, Monitoring and Alerts, Analytics and Reporting y Notifications— implementados en el RESTful API como un monolito modular organizado en seis módulos físicos: `Iam`, `Profiles`, `ParkingManagement`, `Reservations`, `AccessControl` y `ExtendedFeatures`, este último dedicado a los contextos de soporte y al almacén de sesiones del contexto IAM. Cada bounded context conserva su propio vocabulario, sus tablas de persistencia y sus endpoints REST. Sobre esta base se elaboró la representación de la arquitectura de software aplicando el C4 Model. Los diagramas C4 se elaboraron como *diagram-as-code* con Structurizr DSL y se renderizaron con Structurizr; la fuente unica del modelo reside en `assets/diagrams/workspace.dsl` y de ella se derivan los cinco niveles (contexto, contenedores y los tres diagramas de componentes), de modo que todos se mantienen coherentes entre si. Los diagramas de clases y de base de datos de las secciones 4.7 y 4.8 se elaboraron con Mermaid.

### 4.6.1. Design-Level EventStorming

El equipo realizó una sesión colaborativa de dos horas, organizada en cuatro momentos: revisión de la línea de tiempo de eventos obtenida en el Big Picture, incorporación de los comandos y actores que los provocan, identificación de los agregados que protegen las reglas de negocio, y descubrimiento de las políticas y los modelos de lectura que conectan un evento con el siguiente comando. Al cerrar la sesión se agruparon los elementos por afinidad de lenguaje y de reglas, y esa agrupación dio origen a los bounded contexts.

Los tableros de la sesión se presentan a continuación, uno por bounded context.

![EventStorming de nivel de diseño del bounded context Identity and Access Management](../assets/images/Identity%26Access.jpg)

**Figura 4.41.** Design-Level EventStorming — Identity and Access Management.

![EventStorming de nivel de diseño del bounded context Reservations](../assets/images/Reservations.jpg)

**Figura 4.42.** Design-Level EventStorming — Reservations.

![EventStorming de nivel de diseño del bounded context Parking Management](../assets/images/Parking%20Management.jpg)

**Figura 4.43.** Design-Level EventStorming — Parking Management.

![EventStorming de nivel de diseño del bounded context Profiles and Vehicles](../assets/images/Profiles%20%26%20Vehicles.jpg)

**Figura 4.44.** Design-Level EventStorming — Profiles and Vehicles.

![EventStorming de nivel de diseño del bounded context Access Control](../assets/images/Access%20Control.jpg)

**Figura 4.45.** Design-Level EventStorming — Access Control.

![EventStorming de nivel de diseño del bounded context Monitoring and Alerts](../assets/images/Monitoring%20Alerts.jpg)

**Figura 4.46.** Design-Level EventStorming — Monitoring and Alerts.

![EventStorming de nivel de diseño del bounded context Notifications](../assets/images/Notification.jpg)

**Figura 4.47.** Design-Level EventStorming — Notifications.

![EventStorming de nivel de diseño del bounded context Analytics and Reporting](../assets/images/Analytics.jpg)

**Figura 4.48.** Design-Level EventStorming — Analytics and Reporting.

El tablero completo de la sesión está disponible en Miro: [EasyPark — Design-Level EventStorming](https://miro.com/welcomeonboard/dUN5cGFFVHVQcnNRMmFUeE05QWZScHIydkJBNDNTRlpZRFVDNjhYenJ1emsyK09oTnBYUXJmSHI5TmRrZ0wwc1U2Tm16Yzg3VDFaWHNIMmVocjNhNHI1Z0ZQR29HMUhwVWhhTVltSTV5NGYxZEtHMDg4YVo0QW9GdVB1enl1aGxQdGo1ZEV3bUdPQWRZUHQzSGl6V2NBPT0hdjE=?share_link_id=931450657251).

A partir de esos tableros se consolidaron los dos flujos de extremo a extremo de la solución.

**Flujo del segmento conductor.** Cubre desde la búsqueda hasta la cancelación de la reserva.

![EventStorming de nivel de diseño del flujo del conductor](../assets/images/es-01-conductor.png)

**Figura 4.49.** Design-Level EventStorming — flujo del conductor.

**Flujo del segmento administrador.** Cubre la configuración de zonas, el registro de accesos, la detección de alertas y la generación de reportes.

![EventStorming de nivel de diseño del flujo del administrador](../assets/images/es-02-admin.png)

**Figura 4.50.** Design-Level EventStorming — flujo del administrador y del personal operativo.

Las políticas identificadas son el elemento que articula la solución y explican por qué la ocupación puede mantenerse en tiempo real sin sensores: cada movimiento de acceso actualiza el estado del espacio y de la zona; toda estancia que supera el tiempo permitido configurado por el administrador genera una alerta de permanencia; y toda ocupación que supera el umbral de la zona genera una alerta de capacidad. A su vez, las alertas y los cambios de estado de la reserva disparan las notificaciones dirigidas al conductor.

El siguiente cuadro resume, para cada bounded context, el módulo físico que lo implementa, el agregado principal (y el secundario cuando aplica), los comandos que acepta, los eventos de dominio que publica y los modelos de lectura que alimenta.

| Bounded context | Módulo físico | Agregado(s) | Comandos | Eventos de dominio | Modelos de lectura |
|---|---|---|---|---|---|
| Identity and Access Management | `Iam` + sesiones en `ExtendedFeatures` | `UserAccount` | `SignUpCommand`, `SignInCommand`, `ChangePasswordCommand` | Cuenta registrada, Sesión iniciada, Sesión cerrada | Sesión vigente y rol |
| Profiles and Vehicles | `Profiles` | `Profile`, `Vehicle` | `CreateProfileCommand`, `UpdateProfileCommand`, `RegisterVehicleCommand`, `UpdateVehicleCommand` | Perfil actualizado, Vehículo registrado, Dueño asignado al vehículo | Ficha de perfil, Lista de vehículos del conductor |
| Parking Management | `ParkingManagement` | `ParkingFacility`, `ParkingSpot` | `CreateParkingFacilityCommand`, `UpdateParkingFacilityCommand`, `CreateParkingSpotCommand`, `UpdateParkingSpotCommand` | Estacionamiento registrado, Espacio registrado, Estado del espacio cambiado | Resultados de búsqueda de estacionamientos, Mapa de espacios de un estacionamiento |
| Reservations | `Reservations` | `Reservation` | `CreateReservationCommand`, `CancelReservationCommand`, `ExpireOverdueReservationsCommand` | Reserva confirmada, Reserva cancelada, Reserva expirada, Reserva activada, Reserva completada | Reserva vigente, Historial de reservas |
| Access Control | `AccessControl` | `AccessMovement`, `ParkingStay` | `RegisterAccessCommand`, `RejectAccessMovementCommand`, `ReassignParkingSpotCommand` | Vehículo ingresado, Vehículo retirado, Movimiento rechazado, Permanencia excedida | Registro de entradas y salidas, Estancias activas |
| Monitoring and Alerts | `ExtendedFeatures` | `Alert`, `AlertRule` | Configurar regla de alerta, Resolver alerta | Alerta emitida, Alerta resuelta | Alertas activas por estacionamiento |
| Analytics and Reporting | `ExtendedFeatures` | `Report`, `OccupancyMetric` | Generar reporte | Reporte generado, Métrica registrada | Panel de control, Resumen por estacionamiento |
| Notifications | `ExtendedFeatures` | `Notification`, `NotificationTemplate` | Enviar aviso, Marcar aviso como leído | Aviso enviado, Aviso leído | Bandeja de notificaciones del destinatario |

**Mapa de bounded contexts.** La agrupación resultante distingue los subdominios core, de soporte y genéricos, y explicita el patrón de relación entre ellos.

![Mapa de bounded contexts](../assets/images/es-03-context-map.png)

**Figura 4.51.** Mapa de bounded contexts y relaciones entre subdominios.

Los subdominios **core** concentran la ventaja competitiva de EasyPark: *Parking Management*, *Reservations* y *Access Control*. Los de **soporte** —*Monitoring and Alerts*, *Analytics and Reporting* y *Notifications*— se materializan dentro del módulo compartido `ExtendedFeatures` y reaccionan ante los hechos registrados por los contextos core. Los **genéricos** —*Identity and Access Management* y *Profiles and Vehicles*— resuelven necesidades comunes a cualquier plataforma de servicio. Las relaciones entre contextos siguen tres patrones y se materializan mediante *Anti-Corruption Layers* implementadas como facades: proveedor/cliente entre *Parking Management* y *Reservations* a través de `IParkingManagementContextFacade`, y entre *Parking Management* / *Profiles* y *Access Control* a través de las facades homónimas; consumo de los hechos del dominio por los contextos de soporte, que leen el estado compartido de `Reservations`, `AccessControl` y `ParkingManagement`; y modelo conforme en el caso de *Analytics and Reporting*, que consume la información de ocupación y movimientos tal como la registran los contextos core. La gestión de suscripciones y pagos de los planes comerciales, presente en el Landing Page, se reconoce como un subdominio de soporte previsto para una iteración posterior y por ello no forma parte del alcance modelado.

La arquitectura se organiza mediante límites lógicos del modelo de dominio dentro de una API modular, sin asumir que cada Bounded Context sea un microservicio independiente. El modelo C4 distingue contexto, contenedores y componentes ([Brown](https://c4model.com/diagrams)); los límites del dominio se definen por las responsabilidades y el significado de los términos del negocio ([Microsoft](https://learn.microsoft.com/en-us/azure/architecture/microservices/model/domain-analysis)).

| Área funcional | Responsabilidad |
| --- | --- |
| Identity & Access Management | Identidad, autenticación y autorización. |
| Profiles & Vehicles | Información de perfiles y vehículos. |
| Parking Management | Gestión de instalaciones y espacios. |
| Reservations | Ciclo de vida de las reservas. |
| Access Control | Registro de ingresos, salidas y permanencias. |
| Monitoring & Alerts | Evaluación y gestión de alertas. |
| Notifications | Comunicación de acontecimientos relevantes al usuario. |
| Analytics & Reporting | Consulta de métricas y reportes operativos. |

La organización física del backend incluye ExtendedFeatures para funcionalidades de soporte; la agrupación en código no implica que todos los conceptos tengan un modelo de dominio idéntico ni que existan tres servicios desplegados de manera independiente.

La descomposición de seis a ocho contextos refina el alcance del diseño para distinguir responsabilidades de soporte. Esta evolución no implica por sí sola una separación física de aplicaciones o bases de datos.

### 4.6.2. Software Architecture Context Diagram

El diagrama de contexto presenta EasyPark como una sola caja, rodeada por las personas que lo utilizan y los sistemas con los que intercambia información.

![Diagrama de contexto del sistema EasyPark](../assets/images/c4-01-context.png)

**Figura 4.52.** Diagrama de Contexto (C4, nivel 1).

Interactúan tres tipos de personas: el **conductor**, que busca, compara, reserva y consulta sus avisos; el **administrador de estacionamiento**, que configura zonas y espacios, supervisa la ocupación y consulta reportes; y el **personal operativo**, que registra ingresos y salidas en el punto de control. EasyPark se apoya en un único sistema externo de terceros: **OpenStreetMap**, cuyas teselas de mapa consume la Web Application mediante la biblioteca Leaflet para visualizar la ubicación de las zonas; el cálculo de distancia al destino se resuelve de forma interna en el dominio (`ParkingFacility.DistanceInKilometresTo`) mediante la fórmula de Haversine, sin dependencia de un servicio externo. Las notificaciones al usuario son exclusivamente **in-app** (almacenadas en la base de datos y despachadas por `NotificationDispatcher`), sin servicio de correo transaccional. Se contempla, además, la integración opcional con **sensores IoT de ocupación** para las zonas que adopten esa tecnología; la solución opera de forma completa sin ellos, mediante registro digital manual o por código QR.

### 4.6.3. Software Architecture Container Diagrams

El diagrama de contenedores descompone el sistema en unidades desplegables de forma independiente y muestra las decisiones tecnológicas y los protocolos de comunicación.

![Diagrama de contenedores del sistema EasyPark](../assets/images/c4-02-container.png)

**Figura 4.53.** Diagrama de Contenedores (C4, nivel 2).

La solución se compone de cuatro contenedores:

| Contenedor | Tecnología | Responsabilidad |
|---|---|---|
| Landing Page | HTML5, CSS3 y JavaScript | Presentar el modelo de negocio a los dos segmentos y derivar a cada uno, mediante sus call-to-action, a la vista correspondiente de la aplicación. |
| Web Application | Vue 3, PrimeVue, Pinia, Vue Router y vue-i18n | Ofrecer la experiencia de usuario responsiva de los dos segmentos, resolviendo las rutas según el rol autenticado. |
| RESTful API | ASP.NET Core 10 con C# y Entity Framework Core | Concentrar la lógica de negocio de los ocho bounded contexts y exponerla como servicios REST documentados con OpenAPI y protegidos con JWT. |
| Base de Datos | MySQL 8 | Persistir la información de todos los bounded contexts. |

La comunicación entre la Web Application y el API se realiza mediante JSON sobre HTTPS; el API accede a la base de datos a través de Entity Framework Core con el proveedor MySql.EntityFrameworkCore y no consume servicios externos. La integración con OpenStreetMap ocurre en el frontend: la Web Application carga las teselas de mapa directamente mediante Leaflet. La separación entre el Landing Page y la Web Application responde a la naturaleza de cada producto: el primero es un sitio estático optimizado para posicionamiento y velocidad de carga, mientras que el segundo requiere estado de sesión y actualización frecuente de datos.

Las principales decisiones de arquitectura que se reflejan en los diagramas C4, junto con el estilo o patrón arquitectónico que materializan, son las siguientes:

| Decisión de arquitectura | Estilo o patrón | Justificación |
|---|---|---|
| Separar el Landing Page estático de la Web Application | Sitio estático + *Single-Page Application* | El sitio informativo prioriza SEO y tiempo de carga; la aplicación necesita sesión, enrutamiento por rol y actualización frecuente de datos. |
| Comunicar los clientes con el backend mediante servicios REST con JSON sobre HTTPS | Cliente-servidor, REST | Contrato uniforme y documentado con OpenAPI, independiente de la tecnología de cada cliente. |
| Construir el API como un único desplegable con un módulo por bounded context core y genérico, y agrupar los tres bounded contexts de soporte en un módulo común | Monolito modular guiado por DDD | Un equipo de cinco integrantes opera un solo despliegue, sin renunciar a límites de contexto claros que permitan extraer servicios en el futuro. |
| Organizar cada módulo en capas de presentación, aplicación, dominio e infraestructura | Arquitectura en capas (*Layered Architecture*) | Las reglas de negocio residen en el dominio y no dependen de frameworks, base de datos ni proveedores externos. |
| Acceder a la persistencia mediante interfaces de repositorio declaradas en el dominio | Puertos y adaptadores (repositorios) | Cambiar el motor de base de datos no afecta las reglas de negocio; el dominio depende de abstracciones, no de Entity Framework Core. |
| Propagar los cambios entre contextos mediante eventos de dominio y un motor de políticas en segundo plano | Arquitectura orientada a eventos (en proceso) | Alertas, notificaciones y métricas reaccionan a los movimientos y reservas sin acoplarse a los contextos que los originan. |
| Autenticar cada solicitud con JWT de corta duración y *refresh tokens* | Autenticación sin estado (*stateless*) | El API no mantiene sesión en memoria, lo que permite escalarlo horizontalmente. |
| Persistir todos los contextos en una sola base MySQL con tablas propias por contexto | Base de datos compartida con propiedad por contexto | Se conserva la integridad referencial y cada contexto sigue siendo dueño exclusivo de sus tablas. |

**Tecnologías identificadas en la implementación.**

| Componente | Tecnología | Evidencia de código |
| --- | --- | --- |
| RESTful API | ASP.NET Core 10 | Configuración documentada del backend |
| Persistencia | MySQL mediante MySql.EntityFrameworkCore | Configuración documentada del backend |
| Web Application | Vue 3 | Aplicación web |
| Mapas | Leaflet y OpenStreetMap | Aplicación web |

Fuentes: [easypark-backend](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/tree/main) y [easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/tree/main).

### 4.6.4. Software Architecture Components Diagrams

Cada contenedor se descompone en los bloques estructurales que lo conforman, con su responsabilidad y su tecnología.

![Diagrama de componentes del Landing Page](../assets/images/c4-03-components-landing.png)

**Figura 4.54.** Diagrama de Componentes (C4, nivel 3) — Landing Page.

Los componentes del sitio informativo se corresponden con sus secciones y con dos elementos transversales: el módulo de internacionalización, que alterna entre en-US y es-PE y fija el atributo `lang`, y la navegación global, que además de desplazar el contenido resuelve la derivación hacia la Web Application.

![Diagrama de componentes de la Web Application](../assets/images/c4-04-components-webapp.png)

**Figura 4.55.** Diagrama de Componentes (C4, nivel 3) — Web Application.

La aplicación organiza sus componentes en cuatro grupos: el **núcleo** (App Shell y Router, que aplica los guards por rol, y el módulo de autenticación IAM); los **módulos del segmento conductor** (Profiles, Parking Management, Reservations, Notifications y Monitoring & Alerts); los **módulos del segmento administrador** (Access Control y Analytics & Reporting); y los **servicios transversales** (cliente HTTP con Axios y su interceptor JWT, almacén de estado con Pinia 4, biblioteca de componentes de interfaz con PrimeVue 5 y PrimeFlex 4, y mapas interactivos con Leaflet sobre teselas de OpenStreetMap). Ningún módulo de vista accede directamente al API: todas las solicitudes pasan por el cliente HTTP, que adjunta el token y normaliza el tratamiento de errores.

![Diagrama de componentes del RESTful API](../assets/images/c4-05-components-api.png)

**Figura 4.56.** Diagrama de Componentes (C4, nivel 3) — RESTful API.

El API se estructura en cuatro capas que se repiten dentro de cada uno de los seis módulos físicos. La **capa de interfaces** (`Interfaces/REST`) agrupa quince controllers distribuidos entre los módulos de Iam (Authentication, Sessions), Profiles (Profiles, Vehicles), ParkingManagement (ParkingFacilities, ParkingSpots), Reservations (Reservations), AccessControl (AccessMovements, ParkingStays) y ExtendedFeatures (AlertRules, Alerts, NotificationTemplates, Notifications, OccupancyMetrics, Reports), acompañados por los *resources* de entrada y salida y los *assemblers* que traducen entre esos recursos y los objetos de dominio; la documentación OpenAPI se genera con Swashbuckle y se explora mediante Scalar. La **capa de aplicación** (`Application/Internal/CommandServices` y `QueryServices`) contiene los servicios que orquestan los comandos y consultas del bounded context y que coordinan cuatro Anti-Corruption Layers (`IAccessControlContextFacade`, `IParkingManagementContextFacade`, `IProfilesContextFacade`, `IReservationsContextFacade`) con otros contextos. La **capa de dominio** (`Domain/Model` y `Domain/Repositories`) concentra agregados, entidades, objetos de valor, enumeraciones y reglas de invariante, y no depende de ninguna otra capa; las interfaces de repositorio se declaran aquí para que la capa de aplicación trabaje contra abstracciones, y cálculos como la distancia geodésica entre instalaciones (`ParkingFacility.DistanceInKilometresTo`, Haversine) permanecen dentro del propio modelo de dominio sin recurrir a servicios externos. La **capa de infraestructura** (`Infrastructure/Persistence/EFC`) implementa esos repositorios con Entity Framework Core sobre MySQL 8, hospeda dos trabajos en segundo plano (`AlertEvaluationWorker` y `ReservationExpirationWorker`) y aloja el `NotificationDispatcher`, que persiste notificaciones exclusivamente in-app en la base de datos. Un middleware de seguridad autentica y autoriza cada solicitud con JWT y BCrypt antes de que llegue a los controllers.

## 4.7. Software Object-Oriented Design

Esta sección detalla la implementación de los componentes de cada bounded context. El diseño aplica los principios de Domain-Driven Design: cada contexto expone uno o dos agregados raíz que protegen sus invariantes; los conceptos sin identidad propia con reglas de validación se modelan como objetos de valor inmutables implementados como `record` de C# (`EmailAddress` en IAM, `PlateNumber` en Profiles and Vehicles); las enumeraciones (`UserRole`, `AccountStatus`, `VehicleType`, `FacilityStatus`, `SpotType`, `SpotStatus`, `ReservationStatus`, `MovementType`, `MovementStatus`, `RegistrationMethod`) representan los estados que se comunican en la interfaz mediante *badges*, de modo que el lenguaje del código coincida con el del producto. El acceso a la persistencia se declara mediante interfaces de repositorio en el dominio (`IUserAccountRepository`, `IProfileRepository`, `IVehicleRepository`, `IParkingFacilityRepository`, `IParkingSpotRepository`, `IReservationRepository`, `IAccessMovementRepository`, `IParkingStayRepository`), cuya implementación reside en la capa de infraestructura con Entity Framework Core.

La lógica de negocio reside dentro de los agregados (`UserAccount`, `Profile`, `Vehicle`, `ParkingFacility`, `ParkingSpot`, `Reservation`, `AccessMovement`, `ParkingStay`) y se orquesta en los *Application Command Services* cuando una operación requiere coordinar varios agregados o Anti-Corruption Layers; por ejemplo, `AccessControlCommandService` combina `IProfilesContextFacade` e `IParkingManagementContextFacade` para validar un ingreso. La propagación entre contextos se resuelve mediante esas mismas Anti-Corruption Layers, descritas en el detalle de cada bounded context.

Los diagramas de clases aplican las siguientes convenciones de idioma y nomenclatura, alineadas con las convenciones oficiales de C# y .NET, lenguaje y plataforma en que se implementa el RESTful API:

- **Idioma.** Todo el contenido de los diagramas (clases, atributos, métodos, parámetros, valores de enumeración y etiquetas de las relaciones) se escribe en inglés; la narrativa del informe se mantiene en español.
- **Tipos.** Clases, objetos de valor, enumeraciones y servicios en `PascalCase` y en singular (`ParkingFacility`, `ParkingSpot`, `PlateNumber`, `EmailAddress`). Las interfaces llevan el prefijo `I` (`IVehicleRepository`, `IParkingSpotRepository`) y los comandos el sufijo `Command` (`CreateReservationCommand`).
- **Miembros.** Atributos y parámetros en `camelCase`, privados (`-`) o protegidos (`#`) para preservar el encapsulamiento; métodos en `PascalCase` con verbo inicial (`RegisterEntry`, `Cancel`). Los valores de las enumeraciones se escriben en `UPPER_SNAKE_CASE`.
- **Referencias entre agregados.** Un agregado referencia a otro únicamente por su identificador, nombrado `<entidad>Id` (`vehicleId`, `parkingFacilityId`, `parkingSpotId`, `parkingStayId`, `reservationId`, `entryMovementId`, `exitMovementId`); cuando la referencia apunta a una cuenta o a un perfil que cumple un rol, se usa el rol (`driverProfileId`, `operatorProfileId`, `operatorId`, `recipientId`). Cada uno de estos atributos corresponde exactamente a una columna `<entidad>_id` del diagrama de base de datos.
- **Booleanos y fechas.** Los atributos booleanos inician con `is` (`isDefault`, `isEnabled`) y los instantes terminan en `At` (`createdAt`, `occurredAt`).

### 4.7.1. Class Diagrams

![Diagrama de clases del bounded context Identity and Access Management](../assets/images/class-01-iam.png)

**Figura 4.57.** Diagrama de clases — Identity and Access Management.

`UserAccount` es el agregado raíz del bounded context de IAM, implementado como clase ordinaria en `Iam/Domain/Model/Aggregates/UserAccount.cs`. Encapsula el email normalizado (como objeto de valor `EmailAddress`), el hash de la contraseña, el rol (`UserRole`: `Driver`, `OperatorAdmin`, `OperatorStaff`), el estado (`AccountStatus`: `Active`, `Inactive`), el instante de creación y la última fecha de inicio de sesión. Las operaciones expuestas son `RegisterSignIn`, `ChangePasswordHash` y `Deactivate`; la política de contraseñas (`EnsurePasswordPolicy`) y la autorización de auto-registro (`CanSelfRegisterAs`, limitada a los roles `Driver` y `OperatorAdmin`) se declaran como métodos estáticos. El rol determina la experiencia que resuelve la Web Application. El almacén de sesiones (`RefreshToken`) se persiste dentro del módulo compartido `ExtendedFeatures` y conserva la relación con `UserAccount` mediante `UserAccountId`, con hashing SHA-256 que impide exponer el token en texto plano.

![Diagrama de clases del bounded context Profiles and Vehicles](../assets/images/class-02-profiles.png)

**Figura 4.58.** Diagrama de clases — Profiles and Vehicles.

`Profile` es un agregado raíz concreto implementado como una sola clase (no abstracta): un mismo tipo representa tanto el perfil del conductor como el del operador, y los campos `CompanyName` y `JobTitle` se declaran opcionales para que solo apliquen cuando el perfil pertenece a un operador. Cada perfil referencia a su `UserAccountId` (uno a uno) y expone la operación `UpdateDetails` para los cambios de datos personales e `IsOwnedBy` para la verificación de titularidad. `Vehicle` es el segundo agregado raíz del contexto y el único lugar del modelo donde reside la placa: se identifica por el objeto de valor `PlateNumber`, implementado como `record` de C# que normaliza las placas a los formatos `ABC-123` (automóvil) o `1234-AB` (motocicleta) y valida su patrón mediante expresiones regulares. `IVehicleRepository` permite localizar un vehículo por su placa; las reservas y el control de accesos no copian la placa, sino que referencian al vehículo por su identificador. Un vehículo puede existir sin propietario (`HasOwner` devuelve falso) cuando el personal registra en el punto de control una placa que no pertenece a ningún conductor: `Vehicle.RegisterUnowned` crea el registro infiriendo el tipo (`Car` o `Motorcycle`) a partir del patrón de la placa, y `AssignOwner` lo vincula al perfil si ese conductor se registra después. Las operaciones complementarias `UpdateData`, `MarkAsDefault`, `UnmarkAsDefault` y `ReleaseOwner` completan el ciclo de vida del vehículo.

![Diagrama de clases del bounded context Parking Management](../assets/images/class-03-parking.png)

**Figura 4.59.** Diagrama de clases — Parking Management.

Parking Management expone dos agregados raíz independientes: `ParkingFacility`, que modela el estacionamiento como establecimiento (nombre, dirección, coordenadas opcionales de latitud y longitud, tarifa por hora, horario de apertura y cierre, y estado operativo `FacilityStatus`: `Active`, `Inactive`, `Maintenance`), y `ParkingSpot`, que modela cada cupo individual (código del espacio, nivel, tipo `SpotType`: `Car`, `Suv`, `Van`, `Motorcycle`, y estado `SpotStatus`: `Available`, `Occupied`, `Reserved`, `OutOfService`). La relación entre ambos es por identificador (`ParkingSpot.FacilityId`) y no por composición dentro de un mismo agregado; la decisión preserva la autonomía de cada espacio frente a cambios concurrentes de reserva y ocupación. `ParkingSpot` protege sus transiciones de estado con los métodos `Reserve`, `Occupy`, `Release`, `MarkOutOfService` y `ReturnToService`, y mantiene un contador `Version` que actúa como *optimistic concurrency token* para impedir que dos solicitudes reserven u ocupen el mismo cupo al mismo tiempo. El cálculo de distancia entre el conductor y un estacionamiento se resuelve directamente en el agregado (`ParkingFacility.DistanceInKilometresTo`) aplicando la fórmula del *haversine* sobre las coordenadas almacenadas; no se requiere un servicio externo de mapas en este Sprint. La búsqueda de estacionamientos (`SearchParkingFacilitiesQuery`) y la selección del primer cupo disponible por tipo (`FindFirstAvailableAsync`) se orquestan en la capa de aplicación, que combina las interfaces de repositorio `IParkingFacilityRepository` e `IParkingSpotRepository`.

![Diagrama de clases del bounded context Reservations](../assets/images/class-04-reservations.png)

**Figura 4.60.** Diagrama de clases — Reservations.

`Reservation` es el agregado raíz único del contexto y controla el ciclo de vida completo de la reserva mediante los estados `ReservationStatus`: `Pending`, `Confirmed`, `Active`, `Completed`, `Cancelled` y `Expired`. Los métodos `Activate`, `Complete`, `Cancel` y `Expire` aplican las reglas de transición válida; la regla de cancelación admite únicamente los estados `Pending` y `Confirmed` (una reserva que ya se convirtió en estancia no puede cancelarse). La reserva referencia al conductor (`DriverProfileId`), al vehículo (`VehicleId`), al estacionamiento (`ParkingFacilityId`) y al espacio asignado (`ParkingSpotId`); conservar el `ParkingFacilityId` además del `ParkingSpotId` permite filtrar y agrupar reservas por estacionamiento sin recorrer la tabla de espacios. El código de la reserva (`Code`) es una cadena legible generada por la clase estática `ReservationCode` con el patrón `EP-XXXXXXXX` a partir de un alfabeto sin caracteres ambiguos; este código es el que el conductor presenta en el punto de control y a partir del cual se produce el código QR en el frontend. Las invariantes de duración (`MinDurationMinutes = 15`, `MaxDurationMinutes = 1440`) y el cálculo del monto estimado (`CalculateAmount`) se declaran como constantes y métodos estáticos del propio agregado. La validación de disponibilidad del cupo se resuelve en la capa de aplicación mediante `IParkingManagementContextFacade`, que expone `FetchSpotAsync`, `FindAvailableSpotAsync` y `ReserveSpotAsync`: así el contexto de Reservas no depende de la implementación interna de Parking Management.

![Diagrama de clases del bounded context Access Control](../assets/images/class-05-access.png)

**Figura 4.61.** Diagrama de clases — Access Control.

Access Control expone dos agregados raíz. `AccessMovement` registra cada intento de ingreso o salida en el punto de control (campos `ParkingFacilityId`, `VehicleId`, `PlateNumber` como instantánea de la placa leída, `OperatorId` del usuario que lo registró, `MovementType`: `Entry` o `Exit`, `RegistrationMethod`: `QrCode`, `Manual` o `IotSensor`, `Status`: `InProgress`, `Completed`, `UnderReview` o `Rejected`, `OccurredAt` y `Note`). Los movimientos se crean mediante los métodos de fábrica `AccessMovement.Completed`, `AccessMovement.Rejected` y `AccessMovement.UnderReview`, lo que preserva la integridad del estado desde su origen. Las razones de rechazo se estandarizan en la clase estática `AccessRejectionReasons` (`vehicle-under-review`, `vehicle-already-inside`, `no-active-reservation`, `no-availability`, `no-active-stay`) para que la Web Application pueda internacionalizarlas. `ParkingStay` representa la permanencia de un vehículo en un espacio y se compone del movimiento de ingreso (`EntryMovementId`) y, al cerrarse, del de salida (`ExitMovementId`): el método `Close` recibe el movimiento de salida, el instante de cierre y la tarifa vigente, y persiste el monto cobrado (`ChargedAmount`) calculado por `CalculateCharge` sobre los minutos efectivos de permanencia. El método `ReassignSpot` permite al operador trasladar una estancia abierta a otro espacio en caso de contingencia. La validación de la placa leída —resolución de vehículo, verificación de reserva vigente y de estancia en curso— se orquesta en el servicio de aplicación `AccessControlCommandService`, que combina las facades `IProfilesContextFacade` (resolución de placa a vehículo mediante `FetchOrRegisterVehicleByPlateAsync`, que registra una placa desconocida como `Vehicle` sin propietario) y `IParkingManagementContextFacade` (verificación del estacionamiento y del espacio). Las reglas de "permanencia excedida" y "capacidad crítica" se evalúan sobre las tablas `parking_stays` y `occupancy_metrics` y disparan la creación de las `Alert` correspondientes.

![Diagrama de clases del bounded context Monitoring and Alerts](../assets/images/class-06-monitoring.png)

**Figura 4.62.** Diagrama de clases — Monitoring and Alerts.

El bounded context de Monitoring and Alerts se materializa dentro del módulo compartido `ExtendedFeatures`. `Alert` conserva, por cada alerta emitida, su `ParkingFacilityId`, el tipo de alerta (`AlertType` como código de contrato), la severidad (`Severity`, `HIGH` por defecto), el estado (`Status`, `ACTIVE` por defecto), un valor de contexto opcional (`ContextValue`, por ejemplo los minutos de exceso de una permanencia o el porcentaje de ocupación que disparó la alerta de capacidad), las referencias nulables a la estancia o al movimiento que la originaron (`ParkingStayId`, `AccessMovementId`), el instante de creación y, al cerrarse, el instante de resolución (`ResolvedAt`), el operador que la resolvió (`ResolvedBy`) y la nota asociada. El título legible se deriva del `AlertType` en el idioma del usuario desde la Web Application, de modo que una misma alerta se lea correctamente en castellano e inglés. `AlertRule` permite que cada administrador configure el umbral (`Threshold`) y la severidad por tipo de alerta y por estacionamiento, y habilitarla o deshabilitarla (`Enabled`) sin modificar el código. La orquestación de la detección y resolución reside en los servicios de aplicación del módulo `ExtendedFeatures`, protegida por la clase `ExtendedAccess`, que asegura que un operador solo lea y modifique alertas de los estacionamientos que administra.

![Diagrama de clases del bounded context Analytics and Reporting](../assets/images/class-07-analytics.png)

**Figura 4.63.** Diagrama de clases — Analytics and Reporting.

El bounded context de Analytics and Reporting se materializa también dentro de `ExtendedFeatures`. `OccupancyMetric` registra una muestra puntual de ocupación por estacionamiento y por instante (`MeasuredAt`, UTC) con el conteo de cupos totales, ocupados, reservados y fuera de servicio, el porcentaje y la tasa de ocupación, las entradas y salidas acumuladas del período, la permanencia promedio en minutos y el ingreso con su divisa (`Revenue`, `Currency`, `PEN` por defecto); constituye el modelo de lectura que alimenta el panel de control del administrador. `Report` guarda, por cada reporte generado, el `ReportType` (`OCCUPANCY` por defecto), el `OperatorId` solicitante, la ventana temporal (`PeriodStart` a `PeriodEnd`, con tope de 366 días que impone la validación estática `ExtendedRules.ValidPeriod`), el total de movimientos, el total de estancias completadas y la recaudación. La agregación y el cálculo residen en los servicios de aplicación del módulo `ExtendedFeatures`, que atienden las consultas del panel de control y las solicitudes de generación de reportes bajo demanda.

![Diagrama de clases del bounded context Notifications](../assets/images/class-08-notifications.png)

**Figura 4.64.** Diagrama de clases — Notifications.

Notifications completa el trío de contextos de soporte dentro de `ExtendedFeatures`. `Notification` registra, por cada aviso emitido al conductor o al administrador, el destinatario (`RecipientId`), la plantilla utilizada (`NotificationTemplateId`), el canal (`Channel`, `IN_APP` por defecto), el estado (`Status`, `SENT` por defecto), el instante de creación, el de envío (`SentAt`) y, cuando corresponde, el instante en que el usuario la marcó como leída (`ReadAt`). El hecho que originó la notificación se referencia mediante las columnas nulables `ReservationId`, `ParkingStayId` o `AlertId`, de modo que un mismo registro pueda derivar de distintos contextos core sin perder trazabilidad. El contenido efectivo (`Title`, `Message`) se almacena en el propio registro para preservar el texto tal como se entregó, aun cuando la plantilla cambie después. `NotificationTemplate` define el `TitleTemplate` y el `BodyTemplate` por tipo de evento (`Type`) y configuración regional (`Locale`, `es` por defecto), lo que permite entregar los avisos en `en-US` o `es-PE` sin duplicar la lógica de envío; el tipo semántico de cada notificación se deriva, por tanto, del tipo de su plantilla. La unicidad del par (`Type`, `Locale`) garantiza una sola plantilla por combinación de evento e idioma.

## 4.8. Database Design

La persistencia se resuelve sobre MySQL 8 mediante Entity Framework Core. El diseño mantiene la separación por bounded context: cada contexto es dueño de sus tablas y las referencias hacia otros contextos se establecen mediante llaves foráneas sobre el identificador, sin duplicar sus datos. El modelo consta de quince tablas, desplegadas por dos migraciones de Entity Framework Core: `20261025150000_InitialCreate` crea las ocho tablas de IAM, Profiles and Vehicles, Parking Management, Reservations y Access Control, y `20261102000000_ExtendedFeatures` agrega las siete tablas de Monitoring and Alerts, Analytics and Reporting, Notifications y el almacén de sesiones de IAM.

**Convenciones de nomenclatura.** El diseño de la base de datos aplica las siguientes convenciones:

- **Idioma y formato.** Tablas y columnas en inglés y en `snake_case`. Cada tabla lleva el nombre en plural de la clase que persiste (`UserAccount` → `user_accounts`, `ParkingStay` → `parking_stays`) y cada columna corresponde al atributo homónimo de la clase (`plateNumber` → `plate_number`), con dos reglas de correspondencia: el atributo `type` de una clase se almacena como `<concepto>_type` (`Vehicle.type` → `vehicle_type`, `Alert.type` → `alert_type`) para que el nombre no sea ambiguo en consultas que combinan tablas, y la ventana temporal de un reporte se descompone en `period_start` y `period_end`.
- **Llaves primarias.** Columna `id` de tipo `int` autoincremental en todas las tablas; este tipo coincide con el contrato de identificadores enteros que consume la Web Application.
- **Llaves foráneas.** Toda llave foránea termina en `_id` y se nombra con la entidad referenciada en singular (`vehicle_id`, `parking_facility_id`, `notification_template_id`). Cuando apunta a `user_accounts`, o cuando una tabla referencia dos veces a la misma, se nombra con el rol que cumple la fila referenciada (`operator_id`, `recipient_id`, `resolved_by`, `entry_movement_id`, `exit_movement_id`). Las referencias a `profiles` conservan el rol en el nombre (`driver_profile_id`, `operator_profile_id`).
- **Tipos de dato.** Instantes en `datetime(6)` almacenados en UTC y sufijo `_at` (`created_at`, `occurred_at`, `resolved_at`); booleanos con prefijo `is_` (`is_default`) o como `tinyint(1)` para banderas semánticas (`enabled`); montos en `decimal(10,2)` o `decimal(12,2)` acompañados de la columna `currency`.
- **Estados y clasificaciones.** Los estados se almacenan en una columna `status` y las clasificaciones en `<concepto>_type`, como cadenas controladas que replican las enumeraciones del dominio (`AVAILABLE`, `CONFIRMED`, `OPERATOR_ADMIN`, `HIGH`, `IN_APP`, entre otras).
- **Obligatoriedad.** Las columnas opcionales se señalan como *nullable* en los diagramas; las demás son obligatorias.

Se definen índices sobre las columnas de búsqueda frecuente y restricciones de unicidad sobre `user_accounts.email`, `vehicles.plate_number`, `reservations.code`, `refresh_tokens.token_hash`, el par (`facility_id`, `code`) en `parking_spots`, el par (`parking_facility_id`, `alert_type`) en `alert_rules`, el par (`parking_facility_id`, `measured_at`) en `occupancy_metrics` y el par (`type`, `locale`) en `notification_templates`. Los índices compuestos de consulta se definen sobre `reservations(vehicle_id, status)`, `reservations(parking_spot_id, status)`, `reservations(parking_facility_id, start_at)`, `access_movements(parking_facility_id, occurred_at)`, `parking_stays(vehicle_id, exit_movement_id)` y `notifications(recipient_id, created_at)`; y los índices únicos sobre `parking_stays(entry_movement_id)` y `parking_stays(exit_movement_id)` aseguran que un mismo movimiento no abra ni cierre dos estancias.

**La placa como dato central.** La placa es el dato con el que el personal identifica un vehículo en el punto de control, valida una reserva y consulta un vehículo estacionado. Por eso se almacena una sola vez, en `vehicles.plate_number`, con restricción de unicidad e índice, y las tablas que necesitan saber qué vehículo intervino —`reservations`, `access_movements` y `parking_stays`— lo referencian mediante `vehicle_id`. Si en el punto de control se lee una placa que no pertenece a ningún conductor, el vehículo se incorpora sin propietario (`profile_id` nulo), el movimiento queda registrado con su referencia y se emite la alerta correspondiente. Adicionalmente, `access_movements.plate_number` conserva la cadena leída en el acceso como instantánea histórica de la lectura, de modo que una modificación posterior de `vehicles.plate_number` no altere el registro de auditoría del movimiento.

**Normalización.** El modelo se normalizó hasta la tercera forma normal (3FN). El siguiente cuadro resume el criterio de cada forma normal y las decisiones del modelo en que se refleja:

| Forma normal | Criterio | Aplicación en el modelo |
|---|---|---|
| 1FN | Cada columna almacena un único valor atómico; no existen listas, valores compuestos ni grupos repetidos. | La ubicación del estacionamiento se descompone en `latitude` y `longitude`; su horario en `open_time` y `close_time`. El contenido del código QR no se almacena como texto compuesto: se genera a partir de `reservations.code`. |
| 2FN | En las tablas con llave compuesta, cada atributo depende de la llave completa. | Todas las tablas del esquema usan llave primaria simple (`id` autoincremental); la restricción se aplica trivialmente. |
| 3FN | Ningún atributo no clave depende de otro atributo no clave. | La placa reside solo en `vehicles` (el movimiento conserva una instantánea de la lectura). El estacionamiento de una reserva o de una estancia coincide con el del espacio asignado, pero se materializa como columna propia para evitar recorrer `parking_spots` en consultas de lectura frecuente. El vehículo de una estancia se obtiene del movimiento de ingreso. El rol de una persona se toma de `user_accounts.role`, sin repetirlo en `profiles`. El tipo de una notificación se obtiene de su plantilla y el título de una alerta, de su `alert_type`. Los totales de un reporte se calculan a partir de `occupancy_metrics` y no se almacenan como copia agregada. |

Algunos valores se conservan deliberadamente como dato histórico y no como copia: `reservations.estimated_amount` y `parking_stays.charged_amount` registran el monto vigente al momento de la operación, que no debe variar si la tarifa del estacionamiento cambia después, y `notifications.title` y `notifications.message` guardan el texto efectivamente entregado aun cuando la plantilla se modifique. `occupancy_metrics` es un modelo de lectura que consolida por estacionamiento y por instante los movimientos y estancias registrados, para que los reportes no recorran el historial completo; se recalcula a partir de `access_movements` y `parking_stays`. Las excepciones deliberadas a la 3FN son `reservations.parking_facility_id` y `parking_stays.parking_facility_id`, que se conservan junto con el espacio asignado para resolver con una sola búsqueda indexada las consultas por estacionamiento del panel del administrador, y `alerts.parking_facility_id`, que se mantiene aun cuando la alerta provenga de una estancia o de un movimiento, porque el estacionamiento es el criterio con el que se asignan y filtran las alertas activas.

### 4.8.1. Database Diagrams

![Diagrama de base de datos del bounded context Identity and Access Management](../assets/images/er-01-iam.png)

**Figura 4.65.** Diagrama de base de datos — Identity and Access Management.

`user_accounts` concentra las credenciales, el rol y el estado de cada cuenta, y conserva en `last_login_at` el último inicio de sesión exitoso. `refresh_tokens` registra los tokens de renovación emitidos como hash SHA-256 (`token_hash`, único) con su fecha de expiración y, cuando aplica, su `revoked_at`, de modo que cerrar sesión o suspender una cuenta permita invalidarlos sin exponer el valor original. La eliminación de una cuenta propaga en cascada la de sus `refresh_tokens`.

![Diagrama de base de datos del bounded context Profiles and Vehicles](../assets/images/er-02-profiles.png)

**Figura 4.66.** Diagrama de base de datos — Profiles and Vehicles.

`profiles` guarda los datos comunes a todas las personas usuarias (nombre, apellido, teléfono y foto opcional) junto con `company_name` y `job_title` como columnas opcionales que solo aplican al personal del estacionamiento, de modo que el perfil del conductor no arrastre campos vacíos ni requiera una tabla separada. La relación con `user_accounts` es uno a uno (`user_account_id` es único). `vehicles` es el registro único de placas descrito anteriormente: `plate_number` es único e indexado, y `profile_id` es nulable para habilitar el registro de vehículos leídos en el punto de control que todavía no tienen conductor asociado.

![Diagrama de base de datos del bounded context Parking Management](../assets/images/er-03-parking.png)

**Figura 4.67.** Diagrama de base de datos — Parking Management.

`parking_facilities` almacena la dirección en una columna (`address`) y las coordenadas opcionales (`latitude`, `longitude`) necesarias para el cálculo de distancia, junto con la tarifa por hora (`hourly_rate`), el horario de apertura y cierre, y el `status` operativo del estacionamiento. `operator_profile_id` identifica al administrador propietario. `parking_spots` conserva el estado reflejado en el mapa de espacios y el tipo de vehículo al que se destina cada cupo (`spot_type`), con una columna `version` que actúa como *optimistic concurrency token* para impedir que dos solicitudes reserven u ocupen el mismo cupo al mismo tiempo. El par (`facility_id`, `code`) garantiza que el código del espacio sea único dentro de cada estacionamiento.

![Diagrama de base de datos del bounded context Reservations](../assets/images/er-04-reservations.png)

**Figura 4.68.** Diagrama de base de datos — Reservations.

`reservations` vincula al conductor que reserva (`driver_profile_id`), el vehículo (`vehicle_id`), el estacionamiento (`parking_facility_id`) y el espacio asignado (`parking_spot_id`). El conductor se referencia a través de su `Profile` porque la propiedad de un vehículo puede cambiar con el tiempo, mientras que la autoría de una reserva pasada no. `code` es una cadena única legible (`EP-XXXXXXXX`) a partir de la cual el frontend produce el código QR que el conductor presenta en el punto de control; no se requiere una tabla adicional para la confirmación, porque la reserva se crea directamente en estado `CONFIRMED` y los estados posteriores (`ACTIVE`, `COMPLETED`, `CANCELLED`, `EXPIRED`) se registran en `status`.

![Diagrama de base de datos del bounded context Access Control](../assets/images/er-05-access.png)

**Figura 4.69.** Diagrama de base de datos — Access Control.

`access_movements` registra cada lectura en el punto de control, aceptada o rechazada, con el estacionamiento, el vehículo, el `operator_id` (`user_accounts`) y el `registration_method` empleado (`QR_CODE`, `MANUAL`, `IOT_SENSOR`); la columna `plate_number` conserva la cadena exacta leída como instantánea histórica de la lectura, incluso si la placa del vehículo se modifica después. `parking_stays` representa la permanencia en un espacio y referencia su movimiento de ingreso (`entry_movement_id`, único) y, al cerrarse, el de salida (`exit_movement_id`, único y nulable), de modo que la duración se obtiene de ambos sin duplicar los instantes. La reserva que respalda la estancia es opcional, porque el personal puede aprobar un ingreso que quedó en revisión, y el espacio asignado (`parking_spot_id`) se actualiza cuando el administrador reasigna el vehículo mediante `ReassignSpot`.

![Diagrama de base de datos del bounded context Monitoring and Alerts](../assets/images/er-06-monitoring.png)

**Figura 4.70.** Diagrama de base de datos — Monitoring and Alerts.

`alerts` referencia el estacionamiento donde se emitió y, según su `alert_type`, la estancia excedida (`parking_stay_id`) o el movimiento rechazado (`access_movement_id`) que la originó; el operador que la cierra queda registrado en `resolved_by` junto con `resolved_at` y la `note` opcional. `context_value` captura información numérica del evento (minutos de exceso, porcentaje de ocupación). `alert_rules` guarda el umbral (`threshold`) y la severidad (`severity`) por estacionamiento y por tipo de alerta, con una bandera `enabled` que permite habilitarlos o deshabilitarlos sin modificar código; el par (`parking_facility_id`, `alert_type`) es único.

![Diagrama de base de datos del bounded context Analytics and Reporting](../assets/images/er-07-analytics.png)

**Figura 4.71.** Diagrama de base de datos — Analytics and Reporting.

`reports` registra los parámetros y resultados de cada reporte generado: estacionamiento, operador solicitante, `report_type`, ventana temporal (`period_start`, `period_end`), `total_movements`, `completed_stays` y `revenue`. Sus totales se calculan sobre `occupancy_metrics`, que almacena las mediciones consolidadas por estacionamiento y por instante (`measured_at`) con los conteos de cupos totales, ocupados, reservados y fuera de servicio, el porcentaje y la tasa de ocupación, las entradas y salidas acumuladas, la permanencia promedio y el ingreso con su divisa. Este modelo de lectura evita recalcular los reportes sobre el historial completo de movimientos cada vez que se consulta un período.

![Diagrama de base de datos del bounded context Notifications](../assets/images/er-08-notifications.png)

**Figura 4.72.** Diagrama de base de datos — Notifications.

`notifications` referencia al destinatario en `user_accounts` (`recipient_id`) y la plantilla con la que se generó (`notification_template_id`); mediante llaves foráneas opcionales (`reservation_id`, `parking_stay_id`, `alert_id`) conserva el hecho que la originó, de modo que un mismo registro pueda derivar de distintos contextos core sin perder trazabilidad. El contenido efectivo (`title`, `message`) se almacena en el propio registro para preservar el texto tal como se entregó aun cuando la plantilla cambie después. `notification_templates` define el `title_template` y el `body_template` por tipo de evento (`type`) y configuración regional (`locale`); la unicidad del par (`type`, `locale`) garantiza una sola plantilla por combinación de evento e idioma y permite entregar avisos en `en-US` o `es-PE` sin duplicar la lógica de envío.

Finalmente, el siguiente diagrama integra las quince tablas de la solución y evidencia las relaciones entre los bounded contexts.

![Diagrama de base de datos integrado](../assets/images/er-09-global.png)

**Figura 4.73.** Diagrama de base de datos integrado de EasyPark.

El mismo esquema se declara a continuación en Mermaid, con las columnas clave de cada tabla y las relaciones entre contextos:

```mermaid
erDiagram
    user_accounts ||--o| profiles : "user_account_id"
    user_accounts ||--o{ refresh_tokens : "user_account_id"
    user_accounts ||--o{ access_movements : "operator_id"
    user_accounts ||--o{ notifications : "recipient_id"
    user_accounts ||--o{ reports : "operator_id"

    profiles ||--o{ vehicles : "profile_id (nullable)"
    profiles ||--o{ parking_facilities : "operator_profile_id"
    profiles ||--o{ reservations : "driver_profile_id"

    vehicles ||--o{ reservations : "vehicle_id"
    vehicles ||--o{ access_movements : "vehicle_id"
    vehicles ||--o{ parking_stays : "vehicle_id"

    parking_facilities ||--o{ parking_spots : "facility_id"
    parking_facilities ||--o{ reservations : "parking_facility_id"
    parking_facilities ||--o{ access_movements : "parking_facility_id"
    parking_facilities ||--o{ parking_stays : "parking_facility_id"
    parking_facilities ||--o{ alert_rules : "parking_facility_id"
    parking_facilities ||--o{ alerts : "parking_facility_id"
    parking_facilities ||--o{ occupancy_metrics : "parking_facility_id"
    parking_facilities ||--o{ reports : "parking_facility_id"

    parking_spots ||--o{ reservations : "parking_spot_id"
    parking_spots ||--o{ parking_stays : "parking_spot_id"

    reservations |o--o{ parking_stays : "reservation_id (nullable)"
    reservations ||--o{ notifications : "reservation_id (nullable)"

    access_movements ||--o| parking_stays : "entry_movement_id / exit_movement_id"
    access_movements ||--o{ alerts : "access_movement_id (nullable)"

    parking_stays ||--o{ alerts : "parking_stay_id (nullable)"
    parking_stays ||--o{ notifications : "parking_stay_id (nullable)"

    alerts ||--o{ notifications : "alert_id (nullable)"
    notification_templates ||--o{ notifications : "notification_template_id"

    user_accounts {
        int id PK
        varchar email UK
        varchar password_hash
        varchar role
        varchar status
        datetime created_at
        datetime last_login_at
    }
    refresh_tokens {
        int id PK
        int user_account_id FK
        varchar token_hash UK
        datetime created_at
        datetime expires_at
        datetime revoked_at
    }
    profiles {
        int id PK
        int user_account_id FK
        varchar first_name
        varchar last_name
        varchar phone
        varchar photo_url
        varchar company_name
        varchar job_title
        datetime created_at
    }
    vehicles {
        int id PK
        int profile_id FK
        varchar plate_number UK
        varchar vehicle_type
        varchar color
        tinyint is_default
        datetime created_at
    }
    parking_facilities {
        int id PK
        int operator_profile_id FK
        varchar name
        varchar address
        decimal latitude
        decimal longitude
        decimal hourly_rate
        varchar open_time
        varchar close_time
        varchar status
        datetime created_at
    }
    parking_spots {
        int id PK
        int facility_id FK
        varchar code
        int level
        varchar spot_type
        varchar status
        int version
        datetime created_at
    }
    reservations {
        int id PK
        varchar code UK
        int driver_profile_id FK
        int vehicle_id FK
        int parking_facility_id FK
        int parking_spot_id FK
        datetime start_at
        int duration_minutes
        decimal estimated_amount
        varchar currency
        varchar status
        datetime created_at
    }
    access_movements {
        int id PK
        int parking_facility_id FK
        int vehicle_id FK
        varchar plate_number
        int operator_id FK
        varchar movement_type
        varchar registration_method
        varchar status
        datetime occurred_at
        varchar note
    }
    parking_stays {
        int id PK
        int parking_facility_id FK
        int parking_spot_id FK
        int vehicle_id FK
        int reservation_id FK
        int entry_movement_id FK
        int exit_movement_id FK
        decimal charged_amount
        varchar currency
        datetime started_at
        datetime ended_at
    }
    alert_rules {
        int id PK
        int parking_facility_id FK
        varchar alert_type
        varchar severity
        int threshold
        tinyint enabled
        datetime updated_at
    }
    alerts {
        int id PK
        int parking_facility_id FK
        varchar alert_type
        varchar severity
        varchar status
        int context_value
        int parking_stay_id FK
        int access_movement_id FK
        datetime created_at
        datetime resolved_at
        int resolved_by
        varchar note
    }
    notification_templates {
        int id PK
        varchar type
        varchar locale
        varchar title_template
        varchar body_template
    }
    notifications {
        int id PK
        int recipient_id FK
        int notification_template_id FK
        int reservation_id FK
        int parking_stay_id FK
        int alert_id FK
        varchar title
        varchar message
        varchar channel
        varchar status
        datetime created_at
        datetime sent_at
        datetime read_at
    }
    occupancy_metrics {
        int id PK
        int parking_facility_id FK
        datetime measured_at
        int total_spots
        int occupied_spots
        int reserved_spots
        int out_of_service_spots
        decimal occupancy_percent
        decimal occupancy_rate
        int entry_count
        int exit_count
        decimal average_stay_minutes
        decimal revenue
        varchar currency
    }
    reports {
        int id PK
        int parking_facility_id FK
        int operator_id FK
        varchar report_type
        datetime period_start
        datetime period_end
        datetime generated_at
        int total_movements
        int completed_stays
        decimal revenue
    }
```
