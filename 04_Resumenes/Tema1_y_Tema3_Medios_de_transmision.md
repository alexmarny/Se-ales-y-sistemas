# Notas de estudio: Señales y Sistemas (2º Ing. Informática, USAL)

Fuentes:
- `01_Teoria/Tema1_Introduccion/tema1.pdf` (30 pp.)
- `01_Teoria/Tema3_Medios_de_transmision/tema3_a.pdf` (27 pp.): Medios de transmisión
- `01_Teoria/Tema3_Medios_de_transmision/tema3_b_problemas_cables.pdf` (23 pp.): Problemas en cables y fibras

Las páginas que se citan son las del PDF. Las fórmulas que el texto extraído no recogía bien se han comprobado en la imagen de la página.

---

## PDF 1: Tema 1 - Introducción (tema1.pdf)

### Índice de contenidos (tal como aparece)
1. Conceptos previos: Definiciones; Transmisión de datos; Componentes de un sistema de transmisión de datos
2. Redes de telecomunicaciones
3. Redes de ordenadores: Tipos de conexión (conmutación de mensajes, circuitos y paquetes); Clasificaciones (según topología y extensión); Niveles de red (modelo OSI y TCP/IP)
4. Elementos de un sistema de transmisión de datos
5. Evolución histórica

### Resumen por apartados

**Conceptos previos (pp. 3-5)**
- **Telecomunicación** (definición de la UIT): toda transmisión, emisión o recepción de signos, señales, escritos, imágenes, sonidos e informaciones de cualquier naturaleza por hilo, radioelectricidad, medios ópticos u otros sistemas electromagnéticos. Literalmente, "comunicación a distancia".
- **Señal**: variación temporal de una magnitud física (eléctrica, electromagnética, óptica, sonora...) a la que se puede asignar un significado o contenido de información. Se representa mediante una función del tiempo $x(t)$.
- **Sistema**: combinación de elementos o componentes relacionados entre sí y con el entorno, que actúan juntos para lograr un objetivo y que se pueden diferenciar, como conjunto, de su entorno.
- **Transmisión de datos (T.D.)**: "la acción de cursar datos a través de un medio de transmisión desde el lugar en que son originados a otro en que son recibidos". Intercambio de información entre dos dispositivos a través de un medio (par trenzado, coaxial, fibra óptica, aire).
- Para que la T.D. sea posible, los dispositivos deben formar un sistema de comunicación con hardware y software.
- La efectividad de la T.D. depende de cuatro aspectos: entrega en el destino correcto, exactitud, puntualidad (tiempo real) y evitar el retardo variable (**fluctuación o jitter**).
- Tipos de transmisión: **local** (entre CPU, periféricos y memoria de un mismo equipo) y **remota** (a través de redes de ordenadores o de telecomunicaciones).
- Componentes de un sistema de transmisión: **mensaje** (la información), **emisor**, **receptor**, **medio de transmisión** (par trenzado, coaxial, fibra óptica o aire) y **protocolo** (conjunto de reglas acordadas entre los dispositivos; sin protocolo, dos dispositivos pueden estar conectados pero no comunicados).

**Redes de telecomunicaciones (pp. 6-7)**
- Definición: conjunto de medios, tecnologías, protocolos e infraestructuras necesarios para intercambiar información (datos, voz, vídeo...) entre usuarios.
- Ejemplos: redes de fibra de operadoras, comunicación satelital (p. ej. Starlink), radiodifusión FM, telefonía móvil, TDT, redes de ordenadores (LAN, RedIRIS, GARR, UNINETT, GEANT).
- Ejemplo RedIRIS (p. 7): red de área amplia con más de 12000 km de fibra óptica en España, de uso restringido a universidades y centros de investigación.

**Redes de ordenadores (p. 8)**
- Conjunto de **nodos** (ordenadores, impresoras, otros dispositivos) interconectados mediante **enlaces**.
- Un enlace es el canal que une nodos: incluye el medio físico y el camino virtual que se establece sobre él. Puede ser con cables o inalámbrico (microondas/satélite, infrarrojos, Bluetooth...).
- Objetivo: compartir datos y recursos (hardware y software), con ahorro económico y mayor fiabilidad (duplicidad de archivos).

**Tipos de conexión (pp. 9-11)**
- **Enlace punto a punto**: enlace dedicado entre dos dispositivos.
- **Enlace multipunto o conmutado**: varios dispositivos comparten el mismo enlace, formando una red conmutada; hay que repartir la capacidad disponible.
- **Conmutación de mensajes**: el emisor envía el mensaje completo a un nodo intermedio, que lo reenvía hasta el destino. Es poco eficiente porque los nodos intermedios deben almacenar el mensaje completo (ej.: telégrafos antiguos).
- **Conmutación de circuitos**: se establece un camino dedicado y exclusivo entre las dos estaciones. En cada enlace hay un conmutador que dedica un canal lógico a cada conexión (ej.: red telefónica antigua).
- **Conmutación de paquetes**: los datos se envían en pequeñas unidades (paquetes o datagramas). Cada paquete viaja de nodo a nodo mediante routers (encaminadores) (ej.: redes de ordenadores, telefonía actual).
- Ejemplos gráficos en p. 11 (adaptados de Forouzan): conmutación de circuitos para telefonía entre dos oficinas, y conmutación de paquetes con 5 conmutadores.

**Clasificaciones de redes (pp. 12-14)**
- **Por topología física** (forma de conectar los nodos):
  - *Estrella*: cada dispositivo se comunica mediante enlace punto a punto con un ordenador central.
  - *Malla*: cada dispositivo tiene un enlace punto a punto dedicado con cualquier otro.
  - *Bus*: un cable troncal al que se conectan los dispositivos (configuración multipunto).
  - *Anillo*: enlace punto a punto solo con los dispositivos de los lados.
- **Por extensión**:
  - **WAN** (Wide Area Network): área amplia (ciudad, país, continente). Usa rutas públicas y circuitos de proveedores. Ej.: troncales de Internet, conexión doméstica por router.
  - **MAN** (Metropolitan Area Network): tamaño intermedio entre WAN y LAN. En desuso, sustituida por Internet.
  - **LAN** (Local Area Network): ámbitos reducidos (campus, complejo industrial, edificio). Suele ser propiedad de la entidad que la usa. Incluye HAN (red doméstica). Cableada (Ethernet con par trenzado) o inalámbrica. Velocidad estándar actual: **1 Gbps** (Gigabit Ethernet), topología habitual en **estrella**. La mayoría de las LAN están conectadas a una WAN o a Internet.

**Modelos de niveles (pp. 15-18)**
- **Modelo OSI** (ISO): 7 niveles. Al descender, cada nivel añade una cabecera (y una cola en el nivel 2). A nivel físico, la cadena de bits incluye el mensaje más todas las cabeceras y colas.
  - *Físico*: transmisión de bits sobre el medio: características físicas, codificación de bits en señales eléctricas u ópticas, tasa de datos (duración de un bit), sincronización, configuración de línea (punto a punto o multipunto), topología física y modo de transmisión (simplex o full duplex).
  - *Enlace de datos*: mueve tramas entre nodos contiguos. Direccionamiento físico **MAC**, tramado, control de errores y control de flujo.
  - *Red*: entrega de paquetes desde el origen al destino aunque estén en redes distintas (encaminamiento con routers). Direccionamiento lógico **IP**.
  - *Transporte*: entrega origen a destino de un mensaje completo, entre procesos concretos (direcciones de **puerto**).
  - *Sesión*: control de diálogo (simplex, semiduplex o full duplex) y puntos de sincronización.
  - *Presentación*: traducción de formatos de codificación, cifrado y compresión.
  - *Aplicación*: servicios al usuario (correo, transferencia de archivos...).
- **Modelo TCP/IP** (4 niveles):
  - *Acceso a la red*: engloba físico y enlace de OSI (transmisión física de bits y direccionamiento MAC).
  - *Internet*: engloba red de OSI (direccionamiento IP y enrutamiento).
  - *Transporte*: engloba transporte de OSI (entrega garantizada y control de flujo; protocolos **UDP** y **TCP**).
  - *Aplicación*: engloba aplicación, presentación y sesión de OSI.

**Elementos de un sistema de transmisión de datos (pp. 19-22)**
Arquitectura estándar definida por la UIT:
- **ETD** (Equipo Terminal de Datos): genera o consume la información final (ordenador, servidor, terminal, impresora). Incluye un **controlador de comunicaciones** (control de diálogo, interconexión, detección y corrección de errores).
- **ETCD** (Equipo Terminal de Circuito de Datos): adapta las señales digitales del ETD al canal de comunicación. Ejemplos: **módem** (MOdulador/DEModulador) y **códec** (COdificador/DECodificador).
- **Línea de transmisión**: conjunto de medios físicos que unen los ETCD (públicos o privados). Sus características dependen de la distancia (cable físico, onda electromagnética).
- **Enlace de datos (ED)**: línea + ETCD + controladores de comunicaciones. Delimita tramas, detecta y corrige errores, controla el flujo y direcciona, sin entrar en los detalles de la señal.
- **Circuito de datos (CD)**: ETCD + línea de transmisión.

**Evolución histórica (pp. 22-30)**
Cronología resumida de los hitos citados:
- 1729 Gray (electricidad transmitida). 1800-1837 Ampère, Faraday; Fourier, Cauchy, Laplace (base matemática de señales). 1844 telégrafo comercial (Morse). 1864 Maxwell (teoría de campos EM). 1866 cable transatlántico.
- 1874 Baudot: código de 5 bits + 1 bit de cambio, multiplexión telegráfica (precursor de ASCII, que usa 7 bits = 128 caracteres).
- 1876 Bell patenta el teléfono. 1888-1892 conmutador automático de Strowger.
- 1887 Hertz verifica la teoría de Maxwell. 1896 Marconi (telegrafía sin hilos). 1906 primera transmisión de voz por ondas EM. 1920 primera emisora AM comercial; trabajos de Nyquist y Hartley sobre transmisión con ruido.
- 1924 Compañía Telefónica Nacional de España.
- 1935 fotografía enviada por línea telefónica. 1937 Reeves: **PCM** (modulación por pulsos codificados).
- 1946 primer sistema de telefonía móvil. 1948 transistor; **Shannon** publica la teoría de la información; Hamming propone códigos correctores.
- 1955 Kapany: fibra de vidrio para conducir luz. 1959 primeros circuitos integrados. 1962 Telstar I.
- 1965 Early Bird (primer satélite geoestacionario comercial). 1966 primer módem (Dataphone) de AT&T.
- 1967-1969 primera red de conmutación de paquetes; **ARPANET** (1969).
- 1970 fibras ópticas refinadas. 1973 Martin Cooper, telefonía celular. 1982 IBERPAC (X.25). 1984 se inicia la instalación de fibra óptica.
- 1987 ADSL (idea). 1989 Internet (www), RDSI. 1990 Frame Relay. 1993 GSM en la UE. 1996 VoIP. 1997 Wi-Fi 802.11. 1998 Bluetooth; 3,2 Tb/s en redes ópticas; primeras 3G. 1999 ADSL en España.
- 2007 iPhone. 2009 4G y Wi-Fi 4 (802.11n, hasta 600 Mbps en 2,4 y 5 GHz). 2010 apagado de TV analógica en España. 2012 IPv6. 2013 Wi-Fi 5 (802.11ac). 2016 XGS-PON de 10 Gbps. 2019 5G. 2021-2024 Starlink (6.700 unidades activas). 2024 Wi-Fi 7 (802.11be, banda de 6 GHz). 2025 Telefónica completa el apagado de su red de cobre en España.

---

## PDF 2: Tema 3 (a) - Medios de transmisión (tema3_a.pdf)

### Índice de contenidos (tal como aparece)
- Introducción
- Medios de transmisión guiados: Cable de par trenzado; Cable coaxial; Fibra óptica
- Medios de transmisión no guiados: Ondas de radio, microondas e infrarrojo

### Resumen por apartados

**Introducción (pp. 2-3)**
- **Medio de transmisión**: camino físico entre transmisor y receptor por el que viaja la información.
- **Guiados**: la señal se confina en un medio sólido; las características del medio limitan la transmisión.
- **No guiados**: transmisión inalámbrica por ondas electromagnéticas no confinadas; las cualidades de la señal emitida por la antena determinan la transmisión.
- Factores de diseño: una señal débil produce errores de bit. Los amplificadores también amplifican el ruido, así que hay que **regenerar** la señal con repetidores. La distancia entre repetidores debe ser la mayor posible y la velocidad, la máxima posible.
- **Ancho de banda**: a igualdad de ruido, congestión y latencia, mayor ancho de banda permite mayor velocidad.
- **Dificultades**: la **atenuación** y la **distorsión** limitan la distancia.

**Par trenzado (pp. 4-11)**
- Dos conductores de cobre trenzados y aislados entre sí. Pueden ser hilo sólido o hebras. Van en grupos de pares con envolturas protectoras. Cada par es un enlace.
- El trenzado evita que se separen y reduce las interferencias electromagnéticas y la **diafonía** entre pares. El paso de trenzado está estandarizado para que los campos no coincidan.
- **Transmisión diferencial** (p. 5): cada par envía la señal con polaridad positiva y su inversa. En el receptor se vuelve a invertir la señal negativa y al sumarse se cancela el ruido, que afecta con la misma polaridad a los dos hilos.
- Aplicaciones (p. 6): LAN digitales hasta 10 Gigabit Ethernet. Telefonía tradicional (en desuso). Barato y fácil de manejar, pero más limitado en velocidad, ancho de banda y distancia que la fibra o el coaxial. Sin inmunidad a interferencias externas, por lo que se usan apantallamientos.
- **Tipos** (p. 7):
  - **UTP**: sin apantallar. Barato, fácil de instalar, más sensible a interferencias.
  - **FTP**: los cuatro pares van cubiertos por una lámina global de aluminio.
  - **STP**: cada par tiene su malla metálica. Más inmune y con menor atenuación, pero más caro y difícil de manejar.
  - **SFTP**: malla por par más lámina global. Entornos industriales o con campos fuertes.
- **Categorías** (pp. 8-9):

| Cat. | Ancho de banda | Velocidad máxima | Uso | Cable habitual |
|---|---|---|---|---|
| 1 | ~0,4 MHz | 1 Mbps | Telefonía analógica | UTP |
| 3 | 16 MHz | 10 Mbps | 10BASE-T (años 90) | UTP 2 pares |
| 5 | 100 MHz | 100 Mbps | Fast Ethernet, 100BASE-TX | UTP/FTP 4 pares (se usan 2) |
| 5e | 100 MHz | 1 Gbps | Gigabit Ethernet, 1000BASE-T | UTP/FTP/STP, 4 pares |
| 6 | 250 MHz | 10 Gbps en tramo corto | Mejor frente a interferencias | UTP/STP/FTP |
| 6a | 500 MHz | 10 Gbps | Estándar actual en edificios nuevos | UTP/STP/FTP |
| 7 | 600 MHz | 10 Gbps | 10 Gigabit Ethernet | STP |
| 7a | 1000 MHz | 40 Gbps en tramo corto | Datos, TV HD, audio en un cable | SFTP |
| 8 | 2000 MHz | hasta 40 Gbps | Alternativa a fibra en distancias cortas | FTP/SFTP |

- **Distancia máxima** (p. 10): para máxima velocidad, no superar **100 m** (atenuación y ancho de banda; las tablas son para 100 m). La atenuación crece con la frecuencia, así que las frecuencias altas se distorsionan. Se pueden lograr velocidades algo mayores recortando distancias.
- **Conector RJ-45** (p. 11): se usan todos los pares o no según el estándar.

**Cable coaxial (pp. 12-13)**
- Dos conductores cilíndricos coaxiales separados por un aislante plástico. Conductor central de cobre macizo; conductor externo en malla metálica.
- Más inmune a interferencias que el par trenzado: la malla confina el campo dentro del cable.
- Aplicaciones: distribución de TV desde la antena hasta el televisor, acometida en redes **HFC** (Hybrid Fiber-Coaxial), equipos médicos e industriales (ecografías, resonancias) que necesitan señales analógicas precisas o de muy alta frecuencia o baja potencia. Sustituido en muchos casos por la fibra.

**Fibra óptica (pp. 14-25)**
- Usa **pulsos de luz**: un pulso = bit 1; ausencia de pulso = bit 0. Componentes: fuente de luz, medio (fibra) y detector.
- **Estructura** (p. 15): núcleo (vidrio/cristal de óxido de silicio y germanio, o plástico, con índice $n_1$), revestimiento (índice $n_2$, normalmente plástico) y cubierta protectora.
- **Ventajas** (p. 16): más ancho de banda (más velocidad); menor tamaño y peso; menor atenuación y constante en un amplio rango de frecuencias; aislamiento electromagnético (no radia, inmune a ruido y diafonía, difícil de intervenir); mayor separación entre repetidores (menos coste y menos errores).
- **Características de transmisión** (p. 17): frecuencias de $10^{14}$ a $10^{15}$ Hz (100 THz a 1000 THz), principalmente infrarrojo. Funciona por **reflexión total**: la luz queda atrapada en el núcleo si $n_1 > n_2$ y el ángulo de incidencia $\phi$ supera el ángulo crítico $\phi_c$.
- **Perfiles de índice** (p. 18):
  - *Escalonado (step-index)*: $n_1$ constante en el núcleo y salto brusco a $n_2$. Los rayos siguen zigzag con segmentos rectos.
  - *Gradual*: $n_1$ disminuye gradualmente desde el eje. Los rayos se curvan hacia el eje. Se puede elegir el perfil para que todos los rayos tarden lo mismo en media.
- **Modos de propagación** (pp. 19-22):
  - *Monomodo*: un único camino de propagación. Núcleo muy estrecho. Sin dispersión modal.
  - *Multimodo*: muchos caminos. Los rayos llegan en instantes distintos y el pulso se ensancha (**dispersión modal**). Menor velocidad.
- **Fibra monomodo** (p. 20): índice escalonado; núcleo de 1 a 10 µm y revestimiento de 125 µm. Alcanza 40-80 km y hasta 400 Gbps. Atenuación ~0,2 dB/km. Usa WDM con hasta 96 canales.
- **Multimodo índice escalonado** (p. 21): núcleo de 50 µm, revestimiento de 125 µm. Gran dispersión. Más baratas, pero obsoletas para datos.
- **Multimodo índice gradual** (p. 22): los rayos periféricos recorren más distancia, pero viajan más deprisa porque la velocidad es proporcional a $1/n$ y $n$ disminuye hacia fuera. Todos tardan casi lo mismo. Velocidad entre la monomodo y la multimodo escalonada. Todas las categorías de la tabla siguiente son de este tipo.
- **Categorías de fibra multimodo** (p. 23):

| Cat. | Ancho de banda | Velocidad (alcance) | Uso | Color |
|---|---|---|---|---|
| OM1 | 200 MHz·km | 1 Gbps (hasta 275 m) | LAN años 80-90 | Naranja |
| OM2 | 500 MHz·km | 1 Gbps (hasta 550 m) | LAN a principios de 2000 | Naranja |
| OM3 | 2000 MHz·km | 10 Gbps (hasta 300 m) | Estándar actual en LAN | Azul |
| OM4 | 4700 MHz·km | 10 Gbps (hasta 550 m) | Alta densidad, campus | Azul |
| OM5 | 4700 MHz·km (optimizada para WDM) | 400 Gbps (hasta 150 m) | Multiplexación por longitud de onda | Verde |

- **Categorías de fibra monomodo** (p. 24):

| Cat. | Ancho de banda | Velocidad (alcance) | Uso | Color |
|---|---|---|---|---|
| OS1 | Prácticamente ilimitado (limita la dispersión cromática) | 10 a 400 Gbps (2-10 km) | Cableado interno de edificios grandes o campus | Amarillo |
| OS2 | Prácticamente ilimitado (limita la dispersión cromática) | 10 a más de 400 Gbps (40-100 km) | Redes exteriores de larga distancia, FTTH | Amarillo (o blanco) |

- **Fuentes de luz** (p. 25): **LED** (barato, obsoleto; usado en OM1 y OM2) y **láser de inyección ILD** (más direccional, más potencia y velocidad; usado en el resto).
- **Detectores** (p. 25): **fotodiodos**. Los PIN de silicio son baratos y se usan en routers domésticos. Los de avalancha tienen mayor sensibilidad y se usan en larga distancia y cables submarinos.

**Medios no guiados: transmisión inalámbrica (pp. 26-27)**
- Las ondas EM se propagan en el espacio libre a la velocidad de la luz. Solo hacen falta medios físicos en origen y destino, más repetidores intermedios. La antena emisora radia energía EM y la receptora la capta.
- El espectro de la señal es más importante que el medio. La **longitud de onda** depende de la frecuencia y determina el tamaño de las antenas: $\lambda = c/f$.
- La frecuencia marca la **velocidad** (a mayor frecuencia, mayor velocidad) y la **direccionalidad**:
  - Frecuencias bajas: omnidireccionales.
  - Frecuencias altas: direccionales (haz concentrado; antena emisora y receptora deben estar alineadas).
- Tres intervalos (p. 27):
  - **Ondas de radio**: 30 MHz a 1 GHz. Omnidireccionales. Radiodifusión comercial, TDT, 5G cuando atraviesa paredes.
  - **Microondas**: 1 GHz a 300 GHz. Según la antena, direccionales (parabólicas, enlaces punto a punto) u omnidireccionales (Wi-Fi). Ejemplos: Wi-Fi a 2,4, 5 y 6 GHz; ondas milimétricas en 5G; satélite.
  - **Infrarrojo**: $3\times10^{11}$ a $2\times10^{14}$ Hz. Enlaces punto a punto o multipunto en áreas limitadas, porque no atraviesan estructuras sólidas. Ejemplos: sensores de proximidad, aplicaciones industriales.

---

## PDF 3: Tema 3 (b) - Problemas en cables trenzados y fibras ópticas (tema3_b_problemas_cables.pdf)

### Índice de contenidos (tal como aparece)
- Problemas de transmisión en cables metálicos: Atenuación; Interferencias electromagnéticas (EMI); Medida de la atenuación; Efecto de la frecuencia; Pérdida de retorno; Diafonía (NEXT y FEXT); Relación señal/ruido; ACR (relación señal/ruido del cable); Variación del ACR-N con distancia y frecuencia; Ancho de banda del cable; Medidas ACR-N y ACR-F
- Problemas en transmisión por fibra óptica: Atenuación; Dispersión modal; Dispersión cromática

### Resumen por apartados

**Problemas en cables metálicos: introducción (p. 2)**
- **Atenuación**: pérdida de potencia de la señal (en dB). Aumenta con la distancia y con la frecuencia.
- **EMI** (interferencia electromagnética): corrientes inducidas no deseadas. También crecen con la distancia y la frecuencia.
  - *Internas*: otros pares del mismo cable u otros cables de datos. Se llaman **diafonía**.
  - *Externas*: motores, fluorescentes, emisiones de radio, etc.

**Atenuación (pp. 3-5)**
- Causas (p. 3):
  - Resistencia del cable, que depende sobre todo de su sección.
  - Emisión electromagnética al ambiente (menor si el cable va trenzado o apantallado).
  - **Pérdida de retorno** o por inserción: en conectores y uniones, parte de la señal rebota hacia el emisor.
- Decae exponencialmente con la distancia. En Cat. 5 a 62,5 MHz, la potencia cae a la mitad cada 20 m. Por eso se usan **dB**: la relación entre distancia y atenuación en dB es **lineal**.
- Figura (p. 4): potencia de una señal Ethernet (cat. 5, 62,5 MHz) frente a la distancia. Potencia en mW, $P(x) = 400\cdot 2^{-x/20}$ con $x$ en metros. Pasa de 400 mW a 200 mW a 20 m, a 100 mW a 40 m y a valores muy bajos a 100 m.
- Ejemplos y fórmula (p. 5): ver sección de fórmulas y de ejemplos.

**Medida de la atenuación (p. 6)**
- Se usan dos aparatos, uno en cada extremo. El primero inyecta una señal de potencia conocida y el segundo mide la potencia que llega. La medida barre el rango de frecuencias hasta el máximo permitido para el cable.

**Efecto de la frecuencia (p. 7)**
- La atenuación aumenta con la frecuencia por el **efecto pelicular** (la sección efectiva disminuye) y porque la emisión EM aumenta.
- Al especificar la atenuación, hay que indicar a qué frecuencia se midió.
- Todo cable tiene una **frecuencia máxima operativa**, por encima de la cual produce demasiados errores.

**Pérdida de retorno (p. 8)**
- Atenuación debida a que la señal rebota hacia el emisor, sobre todo en los conectores.
- Lo importante no es tanto la atenuación como el **ruido** en el emisor cuando el cable transmite en **full-dúplex**, porque la señal rebotada se mezcla con la que viaja en sentido contrario.
- Se minimiza con un buen diseño mecánico de conectores y compatibilidad entre componentes.
- Se calcula con la fórmula de la sección de fórmulas. Se mide enviando una señal de potencia conocida y midiendo la que vuelve, en un rango de frecuencias.

**Diafonía (pp. 9-12)**
- Es la EMI causada por factores internos.
- Tipos (p. 9; figura en p. 11):
  - **NEXT** (paradiafonía, diafonía de extremo cercano): ruido que vuelve hacia el emisor. Es el más fuerte.
  - **FEXT** (telediafonía, diafonía de extremo lejano): ruido que llega al receptor. Es de menor valor que la NEXT.
- **Self**: generada entre pares del mismo cable. **Alien**: generada por cables cercanos y paralelos. La alien empieza a importar en 10 Gb Ethernet. A velocidades inferiores solo se considera la self.
- Se expresa en **dB negativos**. Ejemplo del apunte: una diafonía de −30 dB significa que el ruido es $10^{-3}$ veces la señal original (en potencia).
- Crece con la **longitud** del cable y con la **frecuencia**.
- Trenzado (p. 10): reduce la diafonía pero no la elimina, y reduce la emisión EM. Cada pareja de hilos forma un enlace de datos, porque el circuito necesita ida y vuelta (en fibra basta un hilo).
- Figuras de NEXT/FEXT (p. 11) y de la medida del NEXT (p. 12): no se han podido recoger en texto; se han revisado como imagen.

**Relación señal/ruido, S/N (p. 13)**
- Para una buena recepción importan la potencia de la señal y el ruido que la acompaña.
- Se define como cociente de potencias, normalmente en dB (fórmulas en la sección de fórmulas).
- Con logaritmos, $\text{S/N}_{dB} = S_{dB} - N_{dB}$, con referencias respecto a la señal original (0 dB si no está atenuada).
- Cuanto mayor es S/N, menos errores. El ruido puede ser térmico, diafonía o la señal de retorno de los conectores.

**ACR (pp. 14-18)**
- **ACR-N** (Attenuation Crosstalk Ratio), también llamada **rango dinámico**: cociente Atenuación/NEXT. Existe una versión análoga, ACR-F (Atenuación/FEXT), menos usada.
- Interpretación: la atenuación es la señal que llega y el NEXT es el ruido, así que el ACR es la relación señal/ruido del cable. Refleja el **margen de seguridad** a una frecuencia dada.
- Es el **mejor parámetro para comparar cables**, porque combina atenuación y diafonía.
- **Variación con la distancia (p. 15)**: para 100 m a 100 MHz, atenuación −20 dB, NEXT −30 dB y ACR-N 10 dB. Los ejemplos de 50 m y 100 m se detallan en la sección de ejemplos. El ruido se calcula respecto a la señal original sin atenuar.
- **Variación con la frecuencia (p. 16)**: para 100 m, a 20 MHz la atenuación es −10 dB, NEXT −40 dB y ACR-N 30 dB. A 100 MHz la atenuación es −20 dB, NEXT −30 dB y ACR-N 10 dB. Cuanto mayor es la frecuencia, peor es el ACR.
- **Ancho de banda del cable (p. 17)**: al subir la frecuencia, la atenuación crece y el NEXT también (se comporta como ruido). Hay una frecuencia en la que ambos se igualan y ACR-N = 0, es decir, S/N = 0 dB. El cable deja de ser útil ahí. Esa frecuencia es el **ancho de banda del cable**. Depende de la longitud: si se acorta, la frecuencia de ACR-N = 0 sube. El cálculo se hace para 100 m.
- **Medidas ACR-N y ACR-F (p. 18)**: el ACR no se mide, se calcula a partir de la atenuación y el NEXT (o FEXT). Un cable de 4 pares tiene 12 valores de ACR-N y 12 de ACR-F. Como hay que considerar los dos sentidos de transmisión, son 24 valores en total. Los valores calculados se comparan con el máximo permitido.

**Fibra óptica: problemas (pp. 19-23)**
- Tres problemas: **atenuación**, **dispersión modal** y **dispersión cromática**.

**Atenuación en fibra (p. 20)**
- Igual que en metálicos, la potencia cae con la distancia. Causas: **absorción** y **dispersión** de la luz en el vidrio.
- Depende mucho de la longitud de onda. En comunicaciones se usa el infrarrojo cercano, $\lambda$ de 700 a 2500 nm.
- Es proporcional a la distancia y se mide en **dB/km**. Ejemplo: 0,3 dB/km hace caer la potencia a la mitad a 10 km.
- La fibra moderna tiene unos 0,15 dB/km.
- Se instalan amplificadores cada 80-100 km. En distancias muy largas se usan repetidores que regeneran la señal y eliminan el ruido.

**Dispersión modal (pp. 21-22)**
- Solo ocurre en **multimodo**. Los rayos entran con ángulos ligeramente distintos, así que no recorren la misma distancia. Los pulsos se ensanchan en el receptor.
- Es proporcional a la longitud de la fibra y limita la velocidad (figura en p. 21: al duplicar la longitud, el ensanchamiento se duplica; si los pulsos se solapan, puede haber errores).
- **Ancho de banda modal**: se mide en MHz·km y marca la capacidad máxima de transmisión debida a la dispersión modal.
- Ejemplos del apunte (p. 22):
  - Multimodo de 2 km a 100 Mbps: mucha dispersión, pero sin errores porque los pulsos están separados.
  - Multimodo de 200 m: menos dispersión; permite 10 veces más velocidad (1 Gbps).
  - Fibra con 500 MHz·km: unos 500 Mbps a 1 km, o 250 Mbps a 2 km.

**Dispersión cromática (p. 23)**
- La luz de un láser no es exactamente monocromática, así que hay dos efectos:
  - **Dispersión material**: el índice de refracción del vidrio depende de la longitud de onda. A mayor $\lambda$, la luz va más deprisa.
  - **Dispersión por guía de ondas**: parte de la luz viaja por el revestimiento. A mayor $\lambda$, más luz va por el revestimiento y más despacio.
- Los dos efectos van en sentido contrario, así que existe una $\lambda$ en la que se anulan. Las monomodo se diseñan para que la dispersión cromática sea nula a una frecuencia determinada.

---

## Fórmulas (LaTeX)

**Tema 3 (a)**
- Reflexión total (p. 17): $\sin(\phi_c) = \dfrac{n_2}{n_1}$, con $n_1 > n_2$. $\phi_c$ es el ángulo crítico, $n_1$ el índice del núcleo y $n_2$ el del revestimiento. La luz se refleja si $\phi > \phi_c$.
- Longitud de onda (p. 26): $\lambda = \dfrac{c}{f}$. $\lambda$ es la longitud de onda (m), $c$ la velocidad de la luz (el apunte no da su valor numérico) y $f$ la frecuencia (Hz).

**Tema 3 (b)**
- Atenuación (p. 5): $\text{Atenuación}(dB) = 10\cdot\log_{10}\left(\dfrac{\text{Potencia recibida}}{\text{Potencia enviada}}\right)$. Los valores son negativos porque la señal se debilita. Donde $P$ se mide en W (o mW, con la misma referencia).
- Potencia en el ejemplo Ethernet (p. 4, figura): $P(x) = 400\cdot 2^{-x/20}$ mW, con $x$ en metros.
- Atenuación lineal con la distancia (p. 5): $\text{Atenuación}(x) = -3\cdot\dfrac{x}{20}$ dB, con $x$ en metros. Se apoya en que cada 20 m la potencia se reduce a la mitad (−3 dB).
- Pérdida de retorno (p. 8): $RL(dB) = 10\log_{10}\dfrac{P_i}{P_r}$, con $P_i$ la potencia incidente y $P_r$ la reflejada.
- Relación señal/ruido (p. 13): $\left(\dfrac{S}{N}\right)_W = \dfrac{\text{potencia señal}}{\text{potencia ruido}}$ y $\left(\dfrac{S}{N}\right)_{dB} = 10\cdot\log_{10}\left(\dfrac{S}{N}\right)_W$. En dB se cumple $\left(\dfrac{S}{N}\right)_{dB} = S_{dB} - N_{dB}$.
- ACR (pp. 14-15): $\text{ACR-N} = \dfrac{\text{Atenuación}}{\text{NEXT}}$. El apunte lo da como cociente. Los datos de p. 15 y p. 16 cumplen $\text{ACR-N}_{dB} = \text{Atenuación}_{dB} - \text{NEXT}_{dB}$ con valores negativos (p. ej. $-20 - (-30) = 10$ dB). Esta equivalencia en dB es una deducción a partir de los números del material, no una fórmula literal del apunte.
- Ancho de banda del cable (p. 17): la frecuencia $f_{BW}$ en la que $\text{ACR-N} = 0$ dB.
- Dispersión modal (p. 22): el apunte no da una fórmula explícita. Sus ejemplos cumplen, de forma aproximada, $\text{velocidad máxima} \approx \dfrac{\text{ancho de banda modal (MHz·km)}}{\text{distancia (km)}}$ (500 MHz·km: 500 Mbps a 1 km, 250 Mbps a 2 km). Esta expresión es una deducción a partir de esos ejemplos, no una fórmula literal del material.

---

## Ejemplos numéricos resueltos (tal como aparecen)

1. **Atenuación de 20 m y de 40 m** (tema3_b, p. 5):
   - 20 m: la potencia se reduce a la mitad, lo que equivale a −3 dB.
   - 40 m: la potencia queda en un cuarto. $10\log_{10}\left(\dfrac{1}{1/4}\right) = 6{,}0206$, es decir, −6 dB.
   - x m: $-3\cdot\dfrac{x}{20}$ dB.

2. **Atenuación de cable Cat. 5 a 62,5 MHz** (tema3_b, p. 4): $P(x) = 400\cdot 2^{-x/20}$ mW. A 20 m: 200 mW. A 40 m: 100 mW.

3. **ACR-N en 50 m y en 100 m, a 100 MHz** (tema3_b, p. 15):
   - 50 m: señal 40 mW (−10 dB). Ruido 0,0004 mW (−60 dB). S/N = 100.000 (50 dB).
   - 100 m: señal 4 mW (−20 dB). Ruido 0,4 mW (−30 dB). S/N = 10 (10 dB).
   - Valores para 100 m a 100 MHz: atenuación −20 dB, NEXT −30 dB, ACR-N 10 dB.
   - Punto de partida: señal 400 mW (0 dB), ruido 0 mW, S/N infinito.

4. **ACR-N a 20 MHz y a 100 MHz, 100 m** (tema3_b, p. 16):
   - 20 MHz: señal 40 mW (−10 dB). Ruido 0,04 mW (−40 dB). S/N = 1000 (30 dB). Tabla: atenuación −10 dB, NEXT −40 dB, ACR-N 30 dB.
   - 100 MHz: señal 4 mW (−20 dB). Ruido 0,4 mW (−30 dB). S/N = 10 (10 dB). Tabla: atenuación −20 dB, NEXT −30 dB, ACR-N 10 dB.

5. **Diafonía de −30 dB** (tema3_b, p. 9): el ruido es $10^{-3}$ veces la señal original.

6. **Dispersión modal** (tema3_b, p. 22):
   - Multimodo de 2 km a 100 Mbps: mucha dispersión, pero sin errores.
   - Multimodo de 200 m: se puede transmitir a 1 Gbps (10 veces más).
   - Fibra con 500 MHz·km: 500 Mbps a 1 km, o 250 Mbps a 2 km.

7. **Atenuación de fibra de 0,3 dB/km** (tema3_b, p. 20): la potencia se reduce a la mitad tras 10 km (3 dB).

8. **Fibra monomodo, atenuación de 0,2 dB/km** (tema3_a, p. 20): dato de la tabla de características; no hay ejercicio resuelto.

9. **Tema 1**: no hay ejemplos numéricos resueltos. Solo datos históricos: código Baudot de 5 bits + 1 bit de cambio, hasta 64 caracteres (p. 23), y Gigabit Ethernet a 1 Gbps (p. 14).

---

## Probable en examen

- **Cálculos en dB**: conversión de cocientes de potencia a dB con $10\log_{10}$. Caso típico: cada 20 m, −3 dB, y el cálculo lineal para x metros. Ojo al signo, porque el apunte define la atenuación como valor negativo.
- **Atenuación en un cable**: dada una distancia y una atenuación en dB/km (o dB por cada 20 m), obtener la potencia final. En fibra: 0,3 dB/km implica mitad de potencia a 10 km; 0,15 dB/km es la fibra moderna.
- **ACR-N y ancho de banda del cable**: ACR-N = Atenuación − NEXT (en dB, con signos). Calcular a qué frecuencia el ACR-N = 0 dB (ancho de banda del cable). Ver el efecto de la distancia: si se acorta, el ancho de banda sube.
- **Relación S/N**: pasar de vatios a dB, y restar en dB. Qué significa S/N = 0 dB.
- **Pérdida de retorno**: $RL = 10\log_{10}(P_i/P_r)$, y por qué importa en full-dúplex.
- **Diafonía NEXT vs FEXT**: NEXT siempre es más fuerte que FEXT. Ambas crecen con la longitud y la frecuencia.
- **Categorías de cable y fibra**: tabla de ancho de banda, velocidad y distancia por categoría (p. ej. Cat 5e = 1 Gbps / 100 MHz; Cat 6a = 500 MHz / 10 Gbps; OM3/OM4 = 10 Gbps; OS2 = monomodo de larga distancia).
- **Límite de 100 m** para par trenzado y por qué existe (atenuación y ancho de banda).
- **Tipos de par trenzado**: UTP, FTP, STP, SFTP (cuál es más inmune a interferencias y cuál es más barato).
- **Dispersión modal vs cromática**: la modal solo ocurre en multimodo y depende de la distancia. La cromática depende de $\lambda$ y en monomodo se anula a una frecuencia de diseño.
- **Ancho de banda modal**: calcular la velocidad máxima para una distancia dada a partir de MHz·km.
- **Reflexión total**: condiciones $n_1 > n_2$ y $\phi > \phi_c$, y $\sin(\phi_c) = n_2/n_1$.
- **Tipos de medios no guiados**: rangos de frecuencia de radio (30 MHz-1 GHz), microondas (1-300 GHz) e infrarrojo ($3\times10^{11}$-$2\times10^{14}$ Hz). Omnidireccionales frente a direccionales, y $\lambda = c/f$.
- **Conmutación**: mensajes, circuitos y paquetes (tema 1). Modelos OSI y TCP/IP, y qué niveles engloba cada uno.
- **Elementos de un sistema de transmisión**: ETD, ETCD (módem, códec), línea, enlace de datos y circuito de datos.

---

## Páginas aproximadas por apartado

**tema1.pdf**
- Contenidos: p. 2
- Conceptos previos: pp. 3-5
- Redes de telecomunicaciones: pp. 6-7
- Redes de ordenadores: p. 8
- Tipos de conexión (conmutación): pp. 9-11
- Clasificación (topología, extensión): pp. 12-14
- Modelo OSI: pp. 15-17
- Modelo TCP/IP: p. 18
- Elementos de un sistema de transmisión: pp. 19-21
- Evolución histórica: pp. 22-30

**tema3_a.pdf**
- Introducción: pp. 2-3
- Par trenzado: pp. 4-11 (descripción p. 4; transmisión diferencial p. 5; aplicaciones p. 6; tipos p. 7; categorías pp. 8-9; distancias p. 10; conector p. 11)
- Cable coaxial: pp. 12-13
- Fibra óptica: pp. 14-25 (definición p. 14; estructura p. 15; ventajas p. 16; reflexión total p. 17; perfiles p. 18; modos pp. 19-22; monomodo p. 20; multimodo escalonado p. 21; multimodo gradual p. 22; categorías pp. 23-24; fuentes y detectores p. 25)
- Medios no guiados: pp. 26-27

**tema3_b_problemas_cables.pdf**
- Introducción a los problemas (atenuación y EMI): p. 2
- Atenuación: pp. 3-5
- Medida de la atenuación: p. 6
- Efecto de la frecuencia: p. 7
- Pérdida de retorno: p. 8
- Diafonía (NEXT, FEXT, self/alien): pp. 9-12 (trenzado p. 10; figuras pp. 11-12)
- Relación señal/ruido: p. 13
- ACR: pp. 14-18 (definición p. 14; distancia p. 15; frecuencia p. 16; ancho de banda p. 17; medidas ACR-N y ACR-F p. 18)
- Fibra óptica, problemas: p. 19
- Atenuación en fibra: p. 20
- Dispersión modal: pp. 21-22
- Dispersión cromática: p. 23

---

## Notas sobre el material

- En tema3_b, las páginas de texto de las figuras y gráficos (pp. 4, 6, 11, 12, 15, 16, 18, 21, 22) contienen valores que solo aparecen en la imagen. Se han incluido en este documento.
- Hay algunas diferencias menores entre diapositivas: tema3_a p. 20 da 40-80 km para monomodo y tema3_a p. 24 da 40-100 km para OS2 (son categorías distintas, no contradicción real).
- Erratas detectadas en tema3_a: "Estadar" (p. 22), "principos" (p. 23), "distiancia" (p. 24). En tema1, "Nerwork" (p. 14). Ninguna afecta al contenido.
- En tema3_b las cabeceras dicen "Tema 3: Señales y sistemas" en vez de "Medios de transmisión", porque la presentación procede de otra fuente (Rogelio Montañana).
