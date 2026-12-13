# Banco de preguntas tipo test: Señales y Sistemas

120 preguntas escritas a partir de los apuntes del curso (no son preguntas oficiales de examen). Cada bloque tiene las **soluciones al final**, con una breve justificación y la página de los apuntes donde se explica.

**Cómo usarlo:**
1. Haz el bloque del tema que hayas estudiado ese día, sin mirar las soluciones.
2. Apunta los números de las preguntas que falles.
3. Al día siguiente, repite solo las falladas.
4. Desde el 14 de diciembre, haz todas las preguntas mezcladas, unas 30 al día.

---

## Bloque 1: Tema 1, Introducción (`tema1.pdf`)

1. Según la UIT, la telecomunicación es:
   a) La transmisión de datos entre dos ordenadores de la misma red
   b) Toda transmisión, emisión o recepción de signos, señales, escritos, imágenes, sonidos o informaciones por hilo, radioelectricidad, medios ópticos u otros sistemas electromagnéticos
   c) El intercambio de información a través de Internet
   d) La transmisión de voz a larga distancia

2. ¿Cuál **no** es uno de los componentes de un sistema de transmisión de datos?
   a) Mensaje  b) Protocolo  c) Medio de transmisión  d) Router

3. Dos dispositivos conectados físicamente pero **sin** protocolo común:
   a) Están comunicados pero sin control de errores
   b) Están conectados pero no comunicados
   c) Solo pueden transmitir en simplex
   d) Se comunican a menor velocidad

4. El retardo variable en la entrega de los datos se llama:
   a) Latencia  b) Atenuación  c) Jitter (fluctuación)  d) Diafonía

5. En la conmutación de **circuitos**:
   a) Los datos se dividen en paquetes que siguen rutas distintas
   b) Se establece un camino dedicado y exclusivo entre las dos estaciones
   c) Cada nodo intermedio almacena el mensaje completo antes de reenviarlo
   d) No hace falta establecer la conexión

6. La conmutación de **mensajes** es poco eficiente porque:
   a) Requiere un camino dedicado
   b) Los nodos intermedios deben almacenar el mensaje completo
   c) Divide los datos en datagramas
   d) Solo funciona en redes inalámbricas

7. En la topología en **malla**:
   a) Todos los dispositivos se conectan a un nodo central
   b) Cada dispositivo tiene un enlace punto a punto dedicado con cualquier otro
   c) Todos comparten un cable troncal
   d) Cada dispositivo se conecta solo con sus dos vecinos

8. Según los apuntes, la velocidad estándar actual de una LAN cableada y su topología habitual son:
   a) 100 Mbps, bus  b) 1 Gbps, estrella  c) 10 Gbps, anillo  d) 1 Gbps, malla

9. ¿En qué nivel OSI se usan las direcciones MAC?
   a) Físico  b) Enlace de datos  c) Red  d) Transporte

10. ¿En qué nivel OSI se hace el direccionamiento lógico IP y el encaminamiento?
    a) Enlace  b) Red  c) Transporte  d) Sesión

11. El cifrado y la compresión corresponden al nivel OSI de:
    a) Aplicación  b) Sesión  c) Presentación  d) Transporte

12. En TCP/IP, el nivel de **acceso a la red** engloba los niveles OSI de:
    a) Físico y enlace  b) Enlace y red  c) Red y transporte  d) Sesión, presentación y aplicación

13. El nivel de aplicación de TCP/IP engloba los niveles OSI de:
    a) Transporte y aplicación  b) Sesión, presentación y aplicación  c) Presentación y aplicación  d) Solo aplicación

14. Un módem o un códec es un ejemplo de:
    a) ETD  b) ETCD  c) Línea de transmisión  d) Enlace de datos

15. El **circuito de datos** está formado por:
    a) ETD + ETCD  b) ETCD + línea de transmisión  c) Línea + ETCD + controladores de comunicaciones  d) Solo la línea

16. Un enlace en el que varios dispositivos comparten el mismo canal, de modo que hay que repartir su capacidad, es un enlace:
    a) Punto a punto  b) Multipunto o conmutado  c) Simplex  d) Dedicado

### Soluciones del Bloque 1
1-b · 2-d (los componentes son mensaje, emisor, receptor, medio y protocolo) · 3-b · 4-c · 5-b · 6-b · 7-b · 8-b · 9-b · 10-b · 11-c · 12-a · 13-b · 14-b · 15-b (el enlace de datos es línea + ETCD + controladores) · 16-b (p. 9)

---

## Bloque 2: Tema 2a, Señales y Fourier (`tema2_a.pdf`)

17. Una señal con un número **finito** de valores y saltos abruptos es:
    a) Analógica  b) Digital  c) Continua  d) Periódica

18. Una senoide de 6 Hz tiene un periodo de:
    a) 6 s  b) 1/6 s  c) 12π s  d) 2π/6 s

19. $f_2(t)=A\sin(\omega t+\pi/2)$ respecto a $f_1(t)=A\sin(\omega t)$ está:
    a) Retrasada T/4  b) Adelantada T/4  c) Adelantada T/2  d) Retrasada T/2

20. La fase del número complejo $-3$ es:
    a) 0  b) π/2  c) ±π  d) −π/2

21. La fase de $-2j$ es:
    a) π/2  b) −π/2  c) π  d) 0

22. En la convención del curso, el **nivel de continua** de una señal periódica es:
    a) $c_0$  b) $c_0/T$  c) $2c_0/T$  d) $|c_1|$

23. En la forma "solo cosenos", la amplitud del armónico $n$ es:
    a) $|c_n|$  b) $|c_n|/T$  c) $(2/T)|c_n|$  d) $2|c_n|$

24. Para una señal real, el espectro en amplitud es ___ y el de fase es ___:
    a) Impar, par  b) Par, impar  c) Par, par  d) Impar, impar

25. El espectro **en frecuencia** (amplitud y fase en una sola gráfica) se puede dibujar cuando los $c_n$ son:
    a) Siempre  b) Reales o imaginarios puros  c) Solo complejos  d) Nunca

26. El criterio 1º de ancho de banda dice que el AB va:
    a) De la frecuencia mínima a la máxima de la señal
    b) De 0 hasta el primer paso por cero del espectro en amplitud (o de su envolvente)
    c) De 0 hasta la frecuencia donde la amplitud cae al 10 %
    d) Hasta el último armónico no nulo

27. La voz humana ocupa de 200 Hz a 15000 Hz. Su ancho de banda según el criterio 2º es:
    a) 15000 Hz  b) 14800 Hz  c) 15200 Hz  d) 7500 Hz

28. Los coeficientes de un tren de pulsos rectangulares (V, τ, T) son:
    a) $c_n = V\tau\,\dfrac{\sin(\omega_n\tau/2)}{\omega_n\tau/2}$  b) $c_n = \dfrac{V}{T}\cos(\omega_n\tau)$  c) $c_n = V\tau\left[\dfrac{\sin(\omega_n\tau/2)}{\omega_n\tau/2}\right]^2$  d) $c_n = V/\tau$

29. El ancho de banda (criterio 1º) de un tren de pulsos de anchura τ es:
    a) $2\pi/T$ rad/s  b) $2\pi/\tau$ rad/s  c) $\pi/\tau$ rad/s  d) $1/T$ Hz

30. Si se **reduce** la anchura τ de los pulsos:
    a) Disminuye el AB  b) Aumenta el AB  c) El AB no cambia  d) Los armónicos se juntan

31. Si **aumenta** el periodo T de un tren de pulsos (con τ fijo):
    a) Los armónicos se separan
    b) Los armónicos se juntan y el espectro se aproxima a uno continuo
    c) Aumenta el AB
    d) Desaparece la componente continua

32. En un tren de pulsos con T = 4 y τ = 2, ¿qué armónicos se anulan?
    a) Ninguno  b) Solo n = 2  c) Todos los pares (2, 4, 6…)  d) Todos los impares

33. Según Parseval (convención del curso), la potencia media de una señal periódica es:
    a) $\sum|c_n|$  b) $\sum|c_n/T|^2$  c) $|c_0|^2$  d) $\sum|c_n|^2 T$

34. El espectro de una señal **no periódica** es:
    a) Discreto  b) Continuo  c) Siempre real  d) Nulo para ω > 0

35. La transformada de un pulso rectangular aislado de amplitud V y duración τ es:
    a) Una sinc discreta  b) $V\tau\,\dfrac{\sin(\omega\tau/2)}{\omega\tau/2}$  c) $V\tau\,e^{-j\omega\tau}$  d) $V/(j\omega)$

36. $F(0)$ es igual a:
    a) El valor máximo de f(t)  b) El área bajo f(t)  c) La energía de f(t)  d) Siempre 1

37. Si $f(t)$ es **par**, entonces $F(\omega)$ es:
    a) Imaginaria pura e impar  b) Real y par  c) Real e impar  d) Compleja sin simetría

38. Si $f(t)$ es **impar**, entonces $F(\omega)$ es:
    a) Real y par  b) Imaginaria pura e impar  c) Nula  d) Real e impar

39. Retrasar una señal $t_0$ segundos multiplica su transformada por:
    a) $e^{+j\omega t_0}$  b) $e^{-j\omega t_0}$  c) $j\omega$  d) $1/(j\omega)$

40. Un desplazamiento temporal de la señal modifica:
    a) El espectro en amplitud  b) El espectro en fase  c) Los dos  d) Ninguno

41. La transformada de $df/dt$ es:
    a) $F(\omega)/(j\omega)$  b) $j\omega F(\omega)$  c) $-j\omega F(\omega)$  d) $F'(\omega)$

42. Multiplicar $f(t)$ por $\cos(\omega_0 t)$ (modulación):
    a) Desplaza el espectro a $\pm\omega_0$ con la mitad de amplitud en cada copia
    b) Multiplica el espectro por $\omega_0$
    c) Estrecha el espectro
    d) No cambia el espectro

43. La transformada de un pulso **triangular** es proporcional a:
    a) sinc  b) sinc²  c) una gaussiana  d) $1/\omega$

44. Escalado: si $f(t)$ se comprime en el tiempo (pulsos más estrechos), su espectro:
    a) Se comprime  b) Se expande  c) No cambia  d) Se desplaza

### Soluciones del Bloque 2
17-b · 18-b · 19-b (fase +π/2 = adelanto de T/4, p. 9) · 20-c · 21-b · 22-b · 23-c · 24-b · 25-b · 26-b · 27-b · 28-a · 29-b · 30-b · 31-b · 32-c (T/τ = 2: se anulan los múltiplos de 2) · 33-b · 34-b · 35-b · 36-b · 37-b · 38-b · 39-b · 40-b · 41-b · 42-a · 43-b · 44-b

---

## Bloque 3: Tema 2b, Sistemas (`tema2_b.pdf`)

45. Un sistema **lineal**:
    a) Genera nuevas frecuencias a la salida
    b) Solo contiene a la salida las mismas frecuencias que a la entrada
    c) No atenúa la señal
    d) Siempre distorsiona

46. La función de transferencia H(ω):
    a) Depende de la señal de entrada
    b) Es única para cada sistema e independiente de la entrada
    c) Solo existe en sistemas no lineales
    d) Es la transformada de la entrada

47. En un sistema lineal estacionario se cumple:
    a) $G(\omega)=F(\omega)+H(\omega)$  b) $G(\omega)=H(\omega)F(\omega)$  c) $G(\omega)=F(\omega)/H(\omega)$  d) $g(t)=h(t)f(t)$

48. Si $A\cos(\omega_1 t)$ entra en un sistema lineal estacionario, la salida es:
    a) $A\cos(\omega_1 t)$
    b) $A|H(\omega_1)|\cos(\omega_1 t+\theta(\omega_1))$
    c) $A\,\theta(\omega_1)\cos(|H|t)$
    d) Una señal con frecuencias $\omega_1$ y $2\omega_1$

49. Para la red RC con $H(\omega)=1/(1+j\omega RC)$, el ancho de banda (criterio 1, −3 dB) es:
    a) $\omega_0 = RC$  b) $\omega_0 = 1/RC$  c) $\omega_0 = 2\pi RC$  d) Infinito

50. A la frecuencia de corte del ancho de banda, $|H|$ vale:
    a) 0,5  b) 0,707  c) 0  d) 1

51. Para que una señal pase por un sistema **con poca distorsión**:
    a) Su AB debe ser mucho mayor que el del sistema
    b) Su AB debe ser pequeño frente al del sistema
    c) Su AB debe ser igual al del sistema
    d) El AB no influye

52. La **atenuación**, por sí sola (igual para todas las frecuencias):
    a) Distorsiona la señal  b) No distorsiona, solo reduce la amplitud  c) Cambia la frecuencia  d) Añade ruido

53. Hay **distorsión de atenuación** cuando:
    a) |H| es constante  b) Cada armónico se atenúa de forma distinta  c) La fase es lineal  d) Hay retardo

54. Hay **distorsión de retardo (de fase)** cuando:
    a) Todos los armónicos se retrasan lo mismo
    b) El retardo depende de la frecuencia (fase no lineal)
    c) |H| < 1
    d) La señal se amplifica

55. Transmisión **sin distorsión**: H(ω) debe tener
    a) |H| constante y fase lineal de pendiente negativa
    b) |H| creciente y fase constante
    c) |H| = 0 fuera de banda y fase cualquiera
    d) Fase nula y |H| variable

56. Un sistema con $H(\omega)=0{,}3\,e^{-j\omega\pi/2}$ produce:
    a) Distorsión de atenuación
    b) Atenuación y un retardo de π/2 s, sin distorsión
    c) Distorsión de fase
    d) Amplificación

57. El ruido **térmico** (blanco):
    a) Aparece en ráfagas
    b) Es inevitable y tiene potencia uniforme en todo el espectro
    c) Se debe al acoplamiento entre líneas
    d) Solo afecta a la fibra

58. El ruido **impulsivo**:
    a) Es poco importante en transmisión de datos
    b) Es muy perjudicial en datos y poco importante en analógico
    c) Es constante en el tiempo
    d) Se elimina con fase lineal

59. La **diafonía** es:
    a) Ruido de origen térmico
    b) Acoplamiento indeseado entre líneas próximas
    c) Pérdida de potencia con la distancia
    d) Un tipo de modulación

60. El nivel de potencia en dBm se mide respecto a:
    a) 1 W  b) 1 mW  c) 1 µW  d) La potencia recibida

61. Un sistema con $|H|$ constante y fase **constante no nula** produce:
    a) Ninguna distorsión  b) Distorsión de retardo  c) Distorsión de atenuación  d) Solo retardo

### Soluciones del Bloque 3
45-b · 46-b · 47-b · 48-b · 49-b · 50-b · 51-b · 52-b · 53-b · 54-b · 55-a · 56-b (|H| constante y fase lineal, con t₀ = π/2) · 57-b · 58-b · 59-b · 60-b · 61-b (fase constante no es lineal con pendiente igual al retardo, p. 30)

---

## Bloque 4: Tema 3, Medios de transmisión (`tema3_a.pdf`, `tema3_b`)

62. En un par trenzado, el trenzado sirve para:
    a) Aumentar la velocidad de la luz
    b) Reducir las interferencias electromagnéticas y la diafonía entre pares
    c) Eliminar la atenuación
    d) Aumentar la resistencia

63. En la transmisión **diferencial** del par trenzado:
    a) Se envía la señal por un solo hilo
    b) Se envía la señal y su inversa; al invertir y sumar en el receptor se cancela el ruido
    c) Se usan dos frecuencias distintas
    d) Se transmite luz

64. ¿Qué tipo de par trenzado tiene una malla en cada par y además una lámina global?
    a) UTP  b) FTP  c) STP  d) SFTP

65. La distancia máxima recomendada en par trenzado para alcanzar la velocidad máxima es:
    a) 10 m  b) 100 m  c) 500 m  d) 2 km

66. Según la tabla del curso, la categoría **6a** tiene:
    a) 100 MHz y 1 Gbps  b) 500 MHz y 10 Gbps  c) 2000 MHz y 40 Gbps  d) 16 MHz y 10 Mbps

67. En la fibra óptica hay reflexión total cuando:
    a) $n_1 < n_2$  b) $n_1 > n_2$ y el ángulo de incidencia es mayor que el crítico  c) El ángulo es menor que el crítico  d) Siempre

68. El ángulo crítico cumple:
    a) $\sin\phi_c = n_1/n_2$  b) $\sin\phi_c = n_2/n_1$  c) $\cos\phi_c = n_2/n_1$  d) $\phi_c = n_1 - n_2$

69. La **dispersión modal**:
    a) Aparece solo en fibras multimodo
    b) Aparece solo en monomodo
    c) Depende solo de la longitud de onda
    d) Se debe a la resistencia del cable

70. En la fibra multimodo de **índice gradual**:
    a) Todos los rayos recorren la misma distancia
    b) Los rayos periféricos recorren más distancia pero van más rápido, y todos tardan casi lo mismo
    c) Hay más dispersión que en la escalonada
    d) Solo hay un modo

71. Una fibra de 500 MHz·km permite aproximadamente:
    a) 500 Mbps a 2 km  b) 250 Mbps a 2 km  c) 1000 Mbps a 2 km  d) 500 Mbps a cualquier distancia

72. La atenuación de una fibra de 0,3 dB/km reduce la potencia a la mitad tras:
    a) 3 km  b) 10 km  c) 30 km  d) 100 km

73. En un cable que pierde la mitad de potencia cada 20 m, la atenuación a 40 m es:
    a) −3 dB  b) −6 dB  c) −12 dB  d) −1,5 dB

74. Una diafonía de −30 dB significa que la potencia del ruido es:
    a) 30 veces la de la señal  b) $10^{-3}$ veces la de la señal  c) $10^{-30}$ veces  d) La mitad

75. NEXT y FEXT: ¿cuál es mayor?
    a) FEXT  b) NEXT  c) Son iguales  d) Depende del color del cable

76. El **ACR-N** de un cable es:
    a) La relación entre atenuación y NEXT (su S/N); es el mejor parámetro para comparar cables
    b) La pérdida de retorno
    c) La atenuación por km
    d) El ancho de banda modal

77. El **ancho de banda de un cable** se define como la frecuencia a la que:
    a) La atenuación es 0 dB  b) ACR-N = 0 dB  c) NEXT = 0 dB  d) La potencia cae a la mitad

78. Si se **acorta** un cable, la frecuencia a la que ACR-N = 0:
    a) Baja  b) Sube  c) No cambia  d) Se anula

79. La pérdida de retorno es especialmente problemática en:
    a) Simplex  b) Full-dúplex, porque la señal rebotada se mezcla con la que viaja en sentido contrario  c) Fibra monomodo  d) Transmisión inalámbrica

80. Las **microondas** ocupan el rango:
    a) 30 MHz–1 GHz  b) 1 GHz–300 GHz  c) 3·10¹¹–2·10¹⁴ Hz  d) 100–1000 THz

81. A mayor frecuencia, las ondas tienden a ser:
    a) Más omnidireccionales  b) Más direccionales  c) Más lentas  d) Más largas en λ

82. Detectores de luz baratos usados en routers domésticos:
    a) Fotodiodos de avalancha  b) Fotodiodos PIN de silicio  c) LED  d) Láser ILD

### Soluciones del Bloque 4
62-b · 63-b · 64-d · 65-b · 66-b · 67-b · 68-b · 69-a · 70-b · 71-b (500/2 = 250) · 72-b · 73-b · 74-b · 75-b · 76-a · 77-b · 78-b · 79-b · 80-b · 81-b · 82-b

---

## Bloque 5: Tema 4, Comunicación digital (`tema4_a` a `tema4_d`)

83. Los tres pasos de la conversión A/D en PCM son:
    a) Modulación, filtrado, amplificación  b) Muestreo, cuantización, codificación  c) Muestreo, multiplexación, filtrado  d) Codificación, modulación, transmisión

84. Una señal de 4 kHz de ancho de banda debe muestrearse como mínimo a:
    a) 4 kHz  b) 8 kHz  c) 2 kHz  d) 16 kHz

85. Si se muestrea por debajo de Nyquist:
    a) Se pierde solo la continua  b) Las réplicas se solapan (aliasing) y no se puede recuperar la señal  c) Aumenta el ruido de cuantización  d) No pasa nada si se filtra

86. La señal muestreada se reconstruye con:
    a) Un filtro paso alto  b) Un filtro paso bajo  c) Un multiplexor  d) Un cuantizador

87. Al multiplexar N señales en el tiempo (TDM), el ancho de banda:
    a) Se divide por N  b) Se multiplica por N  c) No cambia  d) Se eleva al cuadrado

88. La cuantización:
    a) No pierde información
    b) Produce una pérdida irrecuperable de información (ruido de cuantización)
    c) Aumenta el ancho de banda
    d) Solo se hace en PAM

89. Según los apuntes, la S/N de cuantización con M niveles es:
    a) $10\log M$  b) $4{,}8 + 20\log_{10}M$ dB  c) $6M$ dB  d) $20\log_2 M$

90. Con M = 8 niveles y codificación binaria, cada muestra necesita:
    a) 2 bits  b) 3 bits  c) 8 bits  d) 4 bits

91. 21 niveles de cuantización en binario se codifican con:
    a) 4 bits  b) 5 bits (32 niveles)  c) 21 bits  d) 6 bits

92. La velocidad de **modulación** se mide en ___ y vale:
    a) bps, $1/\tau$  b) baudios, $1/\tau$  c) baudios, $\log_2 n/\tau$  d) Hz, $2B$

93. Con n = 8 estados significativos y $V_m$ = 1600 baudios, $V_t$ vale:
    a) 1600 bps  b) 4800 bps  c) 12800 bps  d) 3200 bps

94. Para el mismo mensaje, RZ frente a NRZ tiene:
    a) La misma $V_m$ y doble $V_t$  b) Doble $V_m$ y la misma $V_t$  c) La mitad de $V_m$  d) Lo mismo

95. La capacidad de Nyquist (canal ideal, sin ruido) es:
    a) $C = W\log_2(1+S/N)$  b) $C = 2W\log_2 n$  c) $C = W/2$  d) $C = 2W/n$

96. Un canal de 1 MHz con S/N = 30 dB tiene una capacidad de Shannon de aproximadamente:
    a) 30 Mbps  b) 10 Mbps  c) 3 Mbps  d) 1 Mbps

97. En el código **AMI (bipolar)**:
    a) Los 1 alternan polaridad y los 0 son 0 V; la componente continua es despreciable y se detectan errores
    b) Los 0 alternan polaridad
    c) Hay transición a mitad de cada bit
    d) Tiene mucha componente continua

98. En el código **Manchester**:
    a) 1 = +V todo el bit, 0 = 0 V
    b) 1 = transición positiva a mitad del bit y 0 = transición negativa; lleva el reloj incluido pero necesita más AB
    c) Los 1 cambian de estado
    d) No tiene transiciones

99. Una ventaja de los códigos **diferenciales** (NRZ-I, Manchester diferencial) es:
    a) Menor ancho de banda  b) Inmunidad a la inversión de polaridad de los datos  c) Ausencia total de ruido  d) No necesitan reloj

100. En la transmisión **asíncrona** cada carácter lleva:
     a) Delimitadores STX/ETX
     b) Bit de START, 8 bits de datos, paridad y 1 o 2 bits de STOP
     c) Solo los datos
     d) Una cabecera de 1500 bytes

### Soluciones del Bloque 5
83-b · 84-b · 85-b · 86-b · 87-b · 88-b · 89-b · 90-b · 91-b · 92-b · 93-b (log₂8 = 3; 3·1600) · 94-b · 95-b · 96-b (S/N = 1000; 10⁶·log₂(1001) ≈ 9,97 Mbps) · 97-a · 98-b · 99-b · 100-b

---

## Bloque 6: Tema 5, Canales analógicos y modulación (`tema5_a`)

101. El equipo que adapta los datos a un **canal analógico** (transmisión en banda ancha) es:
     a) Un CODEC  b) Un MODEM  c) Un multiplexor TDM  d) Un repetidor

102. En **FSK** se varía:
     a) La amplitud  b) La fase  c) La frecuencia  d) La amplitud de dos portadoras en cuadratura

103. En **OOK**, el "0" se transmite:
     a) Con amplitud baja  b) Con desfase de 180°  c) Suprimiendo la portadora  d) Con otra frecuencia

104. En **DPSK**, la fase de cada símbolo se mide respecto a:
     a) La portadora de referencia  b) La fase del símbolo anterior  c) 0° siempre  d) La envolvente

105. **16-QAM** transmite por símbolo:
     a) 2 bits  b) 4 bits  c) 16 bits  d) 8 bits

106. QAM consiste en:
     a) Modular en frecuencia dos portadoras
     b) Modular en amplitud dos portadoras desfasadas 90° (combina ASK y PSK)
     c) Una sola portadora con 16 frecuencias
     d) Codificación de línea multinivel

107. Si una señal de ancho de banda 2πB se modula en amplitud con una portadora ωc, el ancho de banda de la señal modulada es:
     a) 2πB  b) 4πB  c) ωc  d) πB

108. El espectro de $f(t)\cos(\omega_c t)$ es:
     a) $F(\omega)\cdot\cos\omega_c$  b) $\tfrac12[F(\omega-\omega_c)+F(\omega+\omega_c)]$  c) $F(\omega-\omega_c)$  d) $2F(\omega)$

109. Una ventaja de usar portadoras de **alta frecuencia** es:
     a) Más λ y antenas mayores  b) Antenas más pequeñas (λ = c/f) y posibilidad de FDM  c) Menos ancho de banda disponible  d) No hace falta demodular

110. En la **demodulación síncrona** la portadora local debe:
     a) Tener el doble de frecuencia  b) Tener la misma frecuencia y estar en fase con la del emisor  c) Ser una onda cuadrada  d) No importa

111. La **detección de envolvente**:
     a) Sirve para FSK y PSK  b) Es simple y barata, pero no sirve para FSK ni PSK  c) Necesita PLL  d) Necesita portadora piloto

112. Si el receptor multiplica por $\cos(2\pi1321t)$ una señal modulada con $\cos(2\pi1320t)$:
     a) Se recupera la señal perfectamente  b) Aparecen copias en ±1 Hz que se solapan y no se recupera la señal  c) Solo cambia la amplitud  d) Se recupera con un paso alto

### Soluciones del Bloque 6
101-b (CODEC = canal digital, banda base) · 102-c · 103-c (en ASK general, amplitud baja) · 104-b · 105-b (4×4 = 16 = 2⁴) · 106-b · 107-b (se duplica) · 108-b (desplazamiento en frecuencia) · 109-b · 110-b (soluciones: portadora piloto o PLL) · 111-b · 112-b (Ej. 1 de canales analógicos)

---

## Bloque 7: Tema 6, Seminario de audio (`Seminario_Audio_SyS-2025.pdf`)

113. Las señales musicales se analizan con la STFT (espectrograma) en vez de con una sola transformada de Fourier porque:
     a) Son periódicas  b) Son no estacionarias: su contenido en frecuencia cambia con el tiempo  c) No tienen fase  d) Son digitales

114. La **fuga espectral** (leakage) aparece porque:
     a) La DFT trata el fragmento como periódico y hay discontinuidades en los extremos  b) Se muestrea por encima de Nyquist  c) Hay ruido de cuantización  d) La señal es par

115. Para reducir la fuga espectral se usa:
     a) Una ventana rectangular más corta  b) Una ventana que atenúa los extremos, como Hamming  c) Más bits por muestra  d) Un filtro paso alto

116. Según el **compromiso de Gabor**, una ventana **corta** da:
     a) Buena resolución en frecuencia y mala en tiempo  b) Buena resolución en tiempo y mala en frecuencia  c) Buena resolución en las dos  d) Mala en las dos

117. El solapamiento recomendado entre ventanas de la STFT es:
     a) 0 %  b) Al menos el 50 %  c) Exactamente el 10 %  d) 100 %

118. Para caracterizar un sistema (por ejemplo, la acústica de una sala) se usa un impulso porque:
     a) Su espectro es plano: excita todas las frecuencias por igual  b) Tiene una sola frecuencia  c) No tiene energía  d) Es periódico

119. En la recuperación de audio por **huella digital**, la huella se forma con:
     a) Los metadatos del archivo  b) Una constelación de picos locales del espectrograma, robusta al ruido y a la compresión  c) La forma de onda completa  d) La componente continua

120. Un chirp que sube de 220 a 880 Hz se ve en el espectrograma como:
     a) Una línea horizontal  b) Una línea que sube con el tiempo  c) Un punto  d) Una línea vertical

### Soluciones del Bloque 7
113-b · 114-a · 115-b (la rectangular es la que tiene más fuga) · 116-b (ventana larga: al revés) · 117-b · 118-a · 119-b · 120-b

---

### Más preguntas para repasar de memoria (respuesta corta)
- Tema 5: ¿cuándo hace falta modular? (4 casos). ¿Qué diferencia hay entre MODEM y CODEC, y entre banda ancha y banda base? ¿Qué hacen la portadora piloto y el PLL?
- Ventajas de la fibra frente al cobre (5).
- Ventajas e inconvenientes de: unipolar NRZ, polar NRZ, AMI, polar RZ, Manchester, multinivel, 4B3T, 3B4B.
- ¿Por qué la componente continua es indeseable? Consume potencia, no aporta información y exige conexión directa.
- Simplex, semidúplex y dúplex: un ejemplo de cada uno.
- ¿Qué codificación usan USB 2.0, USB 3.0, 10Base-T y 1000Base-T?
- Funciones de los bits START y STOP.
- Diferencias entre velocidad de modulación, de transmisión, de transferencia y real de transferencia.
- Prácticas: ¿qué ocurre al aumentar el número de armónicos de la serie? ¿Qué es la fuga espectral? ¿Ventana Hamming o rectangular? ¿Qué compromiso fija el límite de Gabor?
