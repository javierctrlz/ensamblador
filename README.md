# Ensamblador

## Contenido de cada archivo

### [bisiesto.asm](bisiesto.asm)

Determina si un año es bisiesto mediante divisiones entre 4, 400 y 100.

- **Entrada:** `anio`, una palabra sin signo, inicializada en `2400`.
- **Salida:** `r`, con `'S'` si es bisiesto o `'N'` si no lo es.
- **Funcionamiento:** comprueba que el año sea divisible entre 4 y aplica la excepción de los siglos: deben ser divisibles entre 400.
- **Ejemplo incluido:** `2400` produce `r = 'S'`.

### [cautrodobles.asm](cautrodobles.asm)

Suma cuatro valores de 32 bits utilizando registros de 16 bits.

- **Entradas:** `dato1`, `dato2`, `dato3` y `dato4`, declarados como `dd ?`.
- **Salida:** `resul`, de 32 bits.
- **Funcionamiento:** carga el primer valor en `DX:AX` y agrega los demás con `ADD` y `ADC`, propagando el acarreo entre las dos palabras.
- **Límite:** conserva únicamente los 32 bits inferiores de la suma; no almacena el desbordamiento final.

El nombre del archivo se conserva tal como aparece en el repositorio.

### [centi.asm](centi.asm)

Convierte una temperatura entera en grados Celsius a grados Fahrenheit.

- **Entrada:** `centi`, una palabra con signo sin inicializar.
- **Salida:** `fahr`, una palabra con signo.
- **Funcionamiento:** aplica `F = (9 × C) / 5 + 32` mediante `IMUL` e `IDIV`.
- **Límite:** la división es entera y descarta la parte fraccionaria hacia cero. No comprueba el desbordamiento del resultado de 16 bits.

### [fib.asm](fib.asm)

Calcula el término de posición `n` de la sucesión de Fibonacci, tomando `F(0) = 0` y `F(1) = 1`.

- **Entrada:** `n`, un byte sin signo inicializado en `20`.
- **Salida:** `fib`, una palabra sin signo.
- **Funcionamiento:** suma sucesivamente los términos anteriores, almacenados en `x` y `y`. Trata las posiciones 0 y 1 por separado.
- **Ejemplo incluido:** `n = 20` produce `fib = 6765`.
- **Límite:** a partir de `n = 25`, el resultado supera los 16 bits y el programa no detecta el desbordamiento.

### [iesimobit.asm](iesimobit.asm)

Construye una máscara para una posición de bit e intenta invertir ese bit en un byte.

- **Entradas:** `dato` y `bit`, ambos bytes sin inicializar. Las posiciones válidas de un byte son de 0 a 7, contando desde el bit menos significativo.
- **Salida actual:** `resul` recibe la máscara `1 << bit`.
- **Funcionamiento:** desplaza el valor `1` en `AL` y ejecuta `XOR` sobre la copia de `dato` en `AH`.
- **Observación:** el byte modificado queda en `AH`, pero la instrucción final guarda `AL`. Por ello, `resul` contiene la máscara y no el dato con el bit invertido. No valida la posición recibida.

### [mul2dd.asm](mul2dd.asm)

Intenta multiplicar dos valores sin signo de 32 bits y almacenar un producto de 64 bits.

- **Entradas:** `dato1` y `dato2`, declarados como `dd ?`.
- **Salida prevista:** `resul`, declarado como `dq ?`.
- **Funcionamiento:** separa cada operando en dos palabras y combina productos parciales de 16 × 16 bits con `MUL`, `ADD` y `ADC`.
- **Observaciones:** las palabras superiores de `resul` se utilizan sin inicializarlas. Además, al combinar el producto de las dos palabras altas, se omite su parte baja (`AX`) y se suma su parte alta (`DX`) en una posición incorrecta. La implementación actual no garantiza un producto correcto.

### [nibbles.asm](nibbles.asm)

Intercambia las dos mitades de cuatro bits de un byte.

- **Entrada:** `dato`, un byte sin inicializar.
- **Salida:** `resul`, un byte.
- **Funcionamiento:** carga `dato` en `AH` y lo rota cuatro posiciones a la derecha con `ROR`.
- **Ejemplo:** si `dato = 10110010b`, el resultado es `00101011b`.

Las instrucciones posteriores desplazan y suman `AL`, que permanece en cero, por lo que no cambian el resultado de la rotación.

### [parnon.asm](parnon.asm)

Separa los bits de posiciones pares e impares de una palabra en dos bytes.

- **Entrada:** `dato`, inicializado en `1010101010101010b`.
- **Salidas:** `pares` y `nones`, inicializados en cero.
- **Funcionamiento:** realiza ocho iteraciones con una máscara que avanza a la izquierda y una copia en memoria de `dato` que se desplaza a la derecha. Empaqueta las posiciones 0, 2, …, 14 en `pares` y las posiciones 1, 3, …, 15 en `nones`.
- **Ejemplo incluido:** `pares = 00000000b` y `nones = 11111111b`.
- **Efecto adicional:** modifica `dato`; al terminar, contiene su valor original desplazado ocho posiciones a la derecha.

### [paroimpar.asm](paroimpar.asm)

Establece un bit de paridad par en la posición más significativa de un byte.

- **Entrada y salida:** `dato`, inicializado en `01110100b`.
- **Auxiliar:** `unos`, contador inicializado en cero.
- **Funcionamiento:** cuenta los bits en uno de las posiciones 0 a 6. Si el conteo es par, limpia el bit 7; si es impar, lo establece. Así, el byte completo queda con una cantidad par de unos.
- **Ejemplo incluido:** los siete bits inferiores contienen cuatro unos, por lo que `dato` permanece en `01110100b` y `unos = 4`.

### [parynon.asm](parynon.asm)

Otra implementación de la separación de bits pares e impares de una palabra.

- **Entrada:** `dato`, una palabra sin inicializar.
- **Salidas:** `pares` y `nones`, dos bytes.
- **Funcionamiento:** carga `dato` en `AX` y alterna 16 desplazamientos `SHR`. Cada bit extraído pasa por la bandera de acarreo y se introduce en el byte correspondiente con `RCR`.
- **Resultado:** `pares` reúne las posiciones 0, 2, …, 14; `nones` reúne las posiciones 1, 3, …, 15, conservando el orden relativo de los bits.
- **Diferencia con `parnon.asm`:** no modifica `dato`. Aunque las salidas comienzan sin inicializar, sus ocho rotaciones sustituyen todos los bits de cada byte.

### [raices.asm](raices.asm)

Acumula cuadrados consecutivos hasta superar un límite. A pesar del nombre, no calcula directamente la raíz cuadrada del límite.

- **Entrada:** `limite`, un valor de 32 bits inicializado en `205`.
- **Variables de trabajo:** `acum`, de 32 bits, y `raiz`, de 16 bits, ambas inicializadas en cero.
- **Funcionamiento:** suma `0² + 1² + 2² + …` en `acum` y compara el acumulado con `limite` usando sus palabras alta y baja.
- **Comportamiento actual:** al superar el límite, decrementa `raiz` dos veces.
- **Ejemplo incluido:** la suma hasta `7²` es `140`; al agregar `8²`, llega a `204`, todavía dentro del límite. Al agregar `9²`, llega a `285` y termina con `raiz = 7`.
- **Observación:** si se busca el mayor índice cuya suma de cuadrados no supera el límite, debería obtenerse `8` en ese ejemplo; el doble decremento deja el resultado una unidad por debajo.

### [restas_suc.asm](restas_suc.asm)

Realiza una división entera sin signo mediante restas sucesivas.

- **Entradas:** `dvdndo`, de 32 bits e inicializado en `515`, y `dvsor`, de 16 bits e inicializado en `4`.
- **Salidas:** `cocien` y `resduo`, ambas palabras inicializadas en cero.
- **Funcionamiento:** carga el dividendo en `DX:AX`, resta el divisor con `SUB` y `SBB`, y cuenta las restas en `CX` hasta que el valor restante es menor que el divisor.
- **Ejemplo incluido:** `515 / 4` produce `cocien = 128` y `resduo = 3`.
- **Límites:** un divisor cero provoca un ciclo que no termina. El cociente debe caber en 16 bits para evitar que el contador se desborde; el tiempo de ejecución crece con el número de restas.

### [tri.asm](tri.asm)

Intenta determinar si tres longitudes forman un triángulo y clasificarlo según sus lados.

- **Entradas:** `l1`, `l2` y `l3`, palabras sin inicializar tratadas como valores sin signo.
- **Salida:** `r`, con `'E'` para equilátero, `'I'` para isósceles, `'S'` para escaleno o `'N'` para indicar que no forman un triángulo.
- **Funcionamiento:** compara sumas de pares de lados con el tercero y después compara las longitudes entre sí.
- **Observación:** salta a la clasificación en cuanto se cumple una sola desigualdad triangular, aunque deben cumplirse las tres. Por ejemplo, los lados `1, 2, 10` pueden clasificarse como escaleno. Tampoco comprueba que los lados sean positivos ni detecta el desbordamiento de las sumas.

## Carpeta [calc/](calc/)

Calculadora de enteros en binario, decimal y hexadecimal.

- [CALCULA.asm](calc/CALCULA.asm): programa interactivo que realiza suma, resta, multiplicación y división entera. Acepta números con sufijos `b`, `d` y `h` para indicar su base; sin sufijo usa decimal. Muestra el resultado en las tres bases.
- [ASCII_N.asm](calc/ASCII_N.asm): rutinas `aatoi` y `aitoa` para convertir entre cadenas numéricas y valores enteros, con soporte para las bases 2, 10 y 16.
- [STRING.asm](calc/STRING.asm): rutinas para convertir cadenas a mayúsculas (`astrupr`), obtener su longitud (`astrlen`), invertirlas (`astrrev`) y concatenarlas con un separador `=` (`astrcat`).

## Carpeta [frac/](frac/)

Operaciones aritméticas con fracciones representadas mediante numerador y denominador.

- [aritfrac.asm](frac/aritfrac.asm): módulo que exporta las rutinas de simplificación (`redfrac`), suma (`addfrac`), resta (`subfrac`), multiplicación (`mulfrac`) y división (`divfrac`) de fracciones.
- [demofrac.asm](frac/demofrac.asm): programa de demostración que utiliza esas rutinas para calcular `((A + B) × (C − A)) / (B + C)`. Las fracciones de entrada se definen en memoria y el resultado se guarda en `numR` y `denR`.

## Detalle de [ASCII_N.asm](calc/ASCII_N.asm)

Este módulo convierte entre texto ASCII y valores numéricos de 16 bits. Por ejemplo, la cadena `'26d'` ocupa varios caracteres en memoria, mientras que el número 26 se almacena como un único valor en `AX`. Exporta dos procedimientos: `aatoi` y `aitoa`.

### `aatoi`: de cadena a entero

- **Entrada:** `DS:SI` apunta a una cadena terminada con un byte cero (`0`, no el carácter `'0'`).
- **Salida:** `AX` contiene el valor numérico de 16 bits.
- **Formato:** acepta un signo inicial opcional (`+` o `-`) y un sufijo de base: `b` para binario, `d` para decimal y `h` para hexadecimal. Si no hay sufijo, usa decimal. No admite espacios.
- **Registros conservados:** `BX`, `CX`, `DX` y `SI`.

Primero convierte la cadena a mayúsculas y obtiene su longitud usando `STRING.asm`. Después separa el signo y la base, recorre los dígitos y acumula el resultado con la fórmula `valor = valor × base + dígito`. Si había un signo negativo, aplica `NEG` al resultado.

| Cadena de entrada | Valor obtenido en `AX` |
| --- | --- |
| `'11010b', 0` | 26 |
| `'26d', 0` o `'26', 0` | 26 |
| `'1Ah', 0` | 26 |
| `'-26d', 0` | -26, representado en complemento a dos |

La conversión modifica las letras de la cadena original a mayúsculas. No valida que cada dígito pertenezca a la base ni detecta desbordamientos; para interpretar el resultado como entero con signo, debe estar entre -32768 y 32767.

### `aitoa`: de entero a cadena

- **Entradas:** `AX` contiene el número, `BX` indica la base (`2`, `10` o `16`) y `DS:SI` apunta al espacio donde se escribirá la cadena.
- **Salida:** escribe el número como texto, agrega el sufijo `b`, `d` o `h` y termina la cadena con un byte cero.
- **Registros conservados:** `AX`, `BX`, `DX` y el valor inicial de `SI`.

Divide sucesivamente el número entre la base. Cada residuo se convierte en un carácter y se guarda en memoria; como esos dígitos salen en orden inverso, llama a `astrrev` para acomodarlos antes de agregar el sufijo.

| Número en `AX` | Base en `BX` | Cadena generada |
| --- | --- | --- |
| 26 | 2 | `11010b` |
| 26 | 10 | `26d` |
| 26 | 16 | `1Ah` |
| -26 | 10 | `-26d` |

En decimal agrega `-` para valores negativos. En binario y hexadecimal interpreta los 16 bits como un valor sin signo; por ejemplo, `AX = -1` genera `1111111111111111b` o `FFFFh`.

El destino necesita espacio suficiente: hasta 18 bytes para la representación binaria de 16 bits, contando sufijo y terminador. La rutina no comprueba la capacidad del destino ni valida la base recibida.

### `obtenSigno`: identificar el signo

Procedimiento interno llamado por `aatoi`.

- **Entradas:** `SI` apunta al inicio del texto y `CX` contiene su longitud.
- **Salidas:** `DX = 1` si el primer carácter es `-`, o `DX = 0` en los demás casos. Si encuentra `+` o `-`, incrementa `SI` y decrementa `CX` para excluir el signo de la conversión.
- **Ejemplo:** al recibir `-26d`, deja `SI` apuntando a `2`, reduce la longitud de 4 a 3 y establece `DX = 1`.

### `obtenBase`: identificar la base

Procedimiento interno que revisa el último carácter de la cadena después de retirar el signo.

- **Entradas:** `SI` apunta a los dígitos y `CX` contiene la longitud restante, incluyendo el sufijo si existe.
- **Salidas:** `BX = 2` para `B`, `BX = 16` para `H` o `BX = 10` para `D` y para cadenas sin sufijo. Descuenta de `CX` el sufijo reconocido y conserva `SI`.
- **Ejemplo:** con `1AH`, devuelve `BX = 16` y `CX = 2`, de modo que solo se conviertan `1` y `A`. La mayúscula ya la hizo `aatoi`.

### `atou`: acumular el valor de los dígitos

Procedimiento interno que convierte los dígitos sin procesar signos ni sufijos.

- **Entradas:** `SI` apunta al primer dígito, `CX` indica cuántos caracteres convertir y `BX` contiene la base.
- **Salida:** `AX` contiene el valor acumulado; `SI` avanza sobre los caracteres y `CX` termina en cero.
- **Funcionamiento:** parte de cero y, por cada carácter, multiplica el acumulado por la base y suma el valor que obtiene mediante `valC`.
- **Ejemplo:** para `1A` en base 16, calcula primero `0 × 16 + 1 = 1` y luego `1 × 16 + 10 = 26`.

No comprueba dígitos inválidos ni desbordamientos. Conserva `DX` y `DI` para que `aatoi` pueda recuperar, entre otras cosas, la indicación de signo.

### `valC`: convertir un carácter ASCII a un dígito

Procedimiento interno utilizado por `atou`.

- **Entrada:** `DX` contiene el código ASCII del carácter.
- **Salida:** `DX` contiene su valor numérico.
- **Funcionamiento:** resta el código de `'0'` para los caracteres hasta `'9'`; para los superiores a `'9'`, resta 55, que transforma `'A'` en 10.
- **Ejemplos válidos:** `'7'` produce 7, `'A'` produce 10 y `'F'` produce 15.

La rutina hace la resta sin validar el carácter ni la base. Las letras deben haber sido convertidas a mayúsculas por `aatoi`.

## Detalle de [CALCULA.asm](calc/CALCULA.asm)

Programa interactivo que lee una operación entre dos enteros de 16 bits, la calcula y forma su resultado en decimal, binario y hexadecimal. Usa `aatoi` y `aitoa` de `ASCII_N.asm`, y `astrcat` de `STRING.asm`.

Trabaja con tres espacios de memoria: `soper` reserva 50 bytes para la operación escrita; `aux` reserva otros 50 para separar operandos y convertir resultados; `sresul` contiene el prefijo `Resultado: ` y 90 bytes adicionales para las representaciones del resultado.

### `inicio` y bloques de la operación

`inicio` es el punto de entrada. Inicializa `DS` y `ES`, muestra el mensaje de solicitud con `aputs`, lee la operación con `agets` y llama a `sscan` para separar los dos operandos y el operador. Solo procesa una operación antes de terminar.

Los siguientes nombres son etiquetas del programa principal, no procedimientos independientes llamados con `CALL`:

| Bloque | Función |
| --- | --- |
| `sumar` | Ejecuta `ADD AX, BX` y deja la suma en `AX`. |
| `restar` | Ejecuta `SUB AX, BX` y deja la diferencia del primer operando menos el segundo en `AX`. |
| `multi` | Ejecuta `IMUL BX`, obtiene el producto con signo en `DX:AX` y hace una comprobación parcial de desbordamiento antes de usar `AX`. |
| División, después de comparar el operador con `/` | Rechaza el divisor cero, extiende el signo de `AX` a `DX:AX` con `CWD` y divide con `IDIV BX`. El cociente queda en `AX`; el residuo de `DX` no se muestra. |
| `cont` | Llama a `sprint` para formar las representaciones y a `aputs` para imprimir `sresul`. |
| `error` | Intenta mostrar el mensaje `Error` mediante la función `09h` de la interrupción DOS `21h`. |
| `salir` | Emite un retorno de carro y termina el programa con la función `4Ch` de `int 21h`. |

### `sscan`: separar y convertir la operación

- **Entrada:** `DS:SI` apunta a la operación como cadena terminada en cero.
- **Salidas:** `AX` contiene el primer operando, `BX` el segundo y `CL` el operador (`+`, `-`, `*` o `/`), con `CH = 0`. Si llega al final antes de encontrar un operador, devuelve `CX = 0`.
- **Funcionamiento:** copia el primer operando a `aux`, localiza el operador y llama a `aatoi`. Reutiliza `aux` para convertir el segundo operando y acomoda los resultados en `AX` y `BX` con `XCHG`.
- **Signos y bases:** copia directamente el primer carácter de cada operando para permitir un signo inicial. Cada número puede tener su propio sufijo de base.
- **Ejemplo de interpretación:** `101b+3d` representa `5 + 3`: debe devolver `AX = 5`, `BX = 3` y `CL = '+'`.

La implementación actual no agrega el terminador cero a las copias que construye en `aux`. Como `aatoi` necesita ese terminador, puede leer bytes sin inicializar o restos de una conversión anterior.

### `sprint`: formar el resultado en las tres bases

- **Entradas:** `AX` contiene el resultado y `SI` apunta a la posición donde empieza su representación decimal, justo después de `Resultado: `.
- **Salida:** construye el mensaje completo en `sresul` y conserva el valor inicial de `SI`.
- **Funcionamiento:** llama a `aitoa` con `BX = 10` para escribir el decimal. Después usa `aux` para obtener el binario con `BX = 2` y el hexadecimal con `BX = 16`, agregándolos a `sresul` mediante `astrcat`.
- **Formato previsto:** para el resultado 8, forma `Resultado: 8d=1000b=8h`.

Aunque recibe una dirección en `SI`, utiliza directamente las variables globales `aux` y `sresul`; está diseñada para este programa. No imprime por sí misma: esa tarea corresponde a `aputs`.

### `aputs`: imprimir una cadena

- **Entrada:** `DS:SI` apunta a una cadena terminada en cero.
- **Salida:** muestra los caracteres en pantalla y deja `SI` después del terminador.
- **Funcionamiento:** lee cada carácter con `LODSB` y lo imprime mediante la función de teletipo `0Eh` de la interrupción BIOS `10h`. Se detiene cuando encuentra el byte cero, sin imprimirlo.
- **Registros conservados:** `AX` y `BX`.

Los saltos de línea dependen de que la propia cadena contenga los códigos de retorno de carro y avance de línea; la rutina no los agrega automáticamente.

### `agets`: leer una cadena del teclado

- **Entrada:** `ES:DI` apunta al espacio de memoria donde se guardará el texto.
- **Salida:** deja en memoria los caracteres introducidos hasta Enter y restaura el valor inicial de `DI`.
- **Funcionamiento:** lee cada tecla con la función `10h` de `int 16h`, la muestra con `int 10h` y guarda el carácter con `STOSB`. Al recibir Backspace, retrocede `DI`; al recibir Enter, termina y emite un avance de línea.
- **Registros conservados:** `AX`, `BX` y `DI`.

La versión actual no escribe el cero final que necesita `sscan`, no limita la cantidad de caracteres y permite retroceder antes del inicio del espacio reservado si se pulsa Backspace de más.

### Limitaciones observadas en la calculadora

Además de los terminadores faltantes en `agets` y `sscan`, hay otros casos que el código no resuelve:

- `error` usa una función DOS que busca un terminador `$`, pero `msger` está terminado en cero; puede imprimir datos adicionales de memoria.
- La suma y la resta no detectan desbordamientos. La multiplicación solo comprueba si `DX` vale `0` o `FFFFh`, lo cual no garantiza que el resultado quepa como entero con signo en `AX`.
- La división comprueba el divisor cero, pero no el caso `-32768 / -1`, cuyo cociente no cabe en 16 bits con signo y provoca un error de división.
- No se valida completamente el formato de la operación ni los dígitos, y no se comprueban los límites de los espacios de memoria usados para las cadenas.

Estas descripciones reflejan la lectura del código; los ejemplos de formato no implican que la ejecución actual esté verificada.

## Detalle de [STRING.asm](calc/STRING.asm)

Este módulo exporta cuatro procedimientos para trabajar con cadenas terminadas en un byte cero. Modifica las cadenas directamente en memoria y utiliza instrucciones de recorrido como `LODSB`, `STOSB` y `SCASB`.

Las rutinas requieren que `DS` y `ES` apunten al mismo segmento de datos: las lecturas mediante `SI` usan `DS`, mientras que `SCASB` y `STOSB` usan `ES:DI`. Esto también aplica al usar `ASCII_N.asm`, porque llama a estas rutinas.

### `astrupr`: convertir a mayúsculas

- **Entrada:** `SI` apunta a la cadena.
- **Salida:** la misma cadena, con las letras ASCII de `a` a `z` convertidas a `A` a `Z`. No convierte letras acentuadas ni otros caracteres fuera de ese intervalo.
- **Funcionamiento:** obtiene la longitud con `astrlen`, recorre los caracteres y resta la diferencia entre `'a'` y `'A'` a cada letra minúscula.
- **Ejemplo:** `hola1ah` se transforma en `HOLA1AH`.
- **Registros conservados:** `AX`, `CX`, `SI` y `DI`.

### `astrlen`: obtener la longitud

- **Entrada:** `SI` apunta a la cadena.
- **Salida:** `CX` contiene el número de caracteres, sin contar el byte cero final.
- **Funcionamiento:** recorre la cadena con `SCASB` hasta encontrar el terminador y calcula la diferencia respecto al inicio.
- **Ejemplo:** para `Hola`, devuelve `CX = 4`; para una cadena vacía, devuelve `0`.
- **Registros conservados:** `AX`, `DI` y `SI`.

### `astrrev`: invertir la cadena

- **Entrada:** `SI` apunta a una cadena no vacía.
- **Salida:** invierte los caracteres en la misma ubicación y deja `SI` apuntando al terminador cero, después del último carácter.
- **Funcionamiento:** calcula la longitud, guarda cada carácter en la pila y los recupera en orden inverso para escribirlos de nuevo. `aitoa` utiliza esta posición final de `SI` para agregar el sufijo de la base.
- **Ejemplo:** `1234` se transforma en `4321`.
- **Registros conservados:** `BX`, `CX`, `AX` y `DI`.

La implementación actual no comprueba si la longitud es cero antes del primer ciclo, por lo que una cadena vacía provoca un recorrido incorrecto y puede corromper la pila. Además, necesita dos bytes de pila por carácter, aparte del espacio ocupado por las llamadas y los registros guardados.

### `astrcat`: concatenar con un separador

- **Entradas:** `SI` apunta a la cadena de origen y `DI` apunta a la cadena de destino.
- **Salida:** agrega `=` al final del destino y después copia el origen, incluyendo su terminador cero.
- **Funcionamiento:** busca el final del destino con `SCASB`, sustituye ese cero por `=` y copia el origen con `LODSB` y `STOSB`.
- **Ejemplo:** con destino `26d` y origen `11010b`, el destino queda como `26d=11010b`.
- **Registros conservados:** `AX`, `SI` y `DI`.

El destino debe disponer de espacio para su contenido original, el separador, la cadena de origen y el cero final. La rutina no comprueba ese espacio. `CALCULA.asm` la utiliza para unir las representaciones decimal, binaria y hexadecimal del resultado.
