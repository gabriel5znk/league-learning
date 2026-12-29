#import "caratulaPlantillaT.typ": *

#import "apuntesPlantillaT.typ": *
#show: config

#align(center)[
  #text(size: 20pt, weight: "bold", fill: rgb("#1d3557"))[Guión de Presentación: League Learning]
  #v(5pt)
  #text(
    size: 12pt,
    style: "italic",
    fill: gray,
  )[Tiempo estimado: ~8 minutos | Estilo: Keynote Tecnológica (Natural, Formal y Directo)]
]

#v(10pt)

#block(
  fill: rgb("#eef8ff"),
  inset: 10pt,
  radius: 5pt,
  stroke: rgb("#bde0fe"),
  width: 100%,
  [
    *Instrucciones de Lectura:*
    - El texto de este guión está redactado palabra por palabra para ser leído o memorizado de forma fluida y natural.
    - Las cajas numeradas representan *acciones físicas en pantalla* (cambios de ventana, scrolls, clics o comandos). Debes ejecutarlas en sincronía con lo que estás diciendo.
    - Mantén un tono seguro, pausado y con pausas intencionadas cuando muestres elementos en pantalla.
  ],
)

#v(15pt)

== 1. Introducción y Propósito del Proyecto (0:00 - 1:15)

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 1:* Mostrar en pantalla la aplicación Streamlit corriendo localmente (`app.py`), específicamente la pestaña de inicio de *League Learning*. Deja ver el diseño moderno oscuro con detalles neón.
  ],
)

*Guión:*
"Hola a todos. Hoy quiero presentarles League Learning, una plataforma diseñada para resolver un problema muy común en el entorno competitivo de League of Legends: la dificultad de tomar decisiones estratégicas basadas en datos reales y no en la simple intuición.

En el gaming profesional y competitivo, cada partida genera cientos de estadísticas. El problema no es la falta de datos, sino la saturación de los mismos. Es casi imposible para un jugador o un analista saber a simple vista qué métricas influyeron realmente en una victoria y cuáles son simplemente decorativas o accidentales.

League Learning cambia esto. En lugar de limitarnos a mostrar resúmenes descriptivos o promedios estáticos del rendimiento, implementamos un motor predictivo multialgoritmo que analiza el comportamiento táctico en tiempo real. La idea es muy directa: queremos traducir el flujo de datos masivo de las partidas en un diagnóstico interactivo de sensibilidad, que le diga al jugador exactamente qué variables debe priorizar en su entrenamiento para maximizar su probabilidad de victoria."

== 2. Preparación y Estructura de Datos (1:15 - 2:30)

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 2:* Cambiar la pantalla a VS Code. Mostrar el archivo `codigo/modelado_lol.py`. Hacer scroll por las variables `BASE_METRICS` (líneas 34-45) y `OTHER_NUMERIC` (líneas 51-58).
  ],
)

*Guión:*
"Para construir esto, partimos de un dataset de aproximadamente cuarenta y dos mil registros individuales de la API de Riot Games. Pero antes de entrenar cualquier modelo, tuvimos que realizar un trabajo riguroso de preparación.

Aquí en el código podemos ver las variables clave que seleccionamos. Dividimos las estadísticas en métricas base, como el oro obtenido, visión o daño infligido, y métricas de desafío o de equipo, como el control de objetivos épicos.

Lo crítico aquí es que las partidas de League of Legends no duran lo mismo. Una partida de veinte minutos no se puede comparar directamente con una de cuarenta minutos usando números absolutos. Por eso aplicamos una ingeniería de atributos para normalizar todas las métricas base dividiéndolas por minuto. Así obtenemos una tasa de eficiencia real y equitativa."

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 3:* En VS Code, desplazarse hacia abajo en `modelado_lol.py` para mostrar las líneas de filtrado (líneas 167-168), donde se eliminan AFKs y partidas de menos de 420 segundos. Luego pasar rápidamente a la terminal y mostrar que el directorio `data/` se gestiona con DVC mediante el comando `dvc status`.
  ],
)

*Guión:*
"También limpiamos el dataset eliminando partidas de menos de siete minutos o aquellas donde hubo algún jugador inactivo, porque esos datos añaden ruido estadístico que distorsiona la realidad del juego.

Además, como manejamos archivos de datos pesados que no deberían guardarse directamente en el control de versiones tradicional de Git, incorporamos DVC, es decir, Data Version Control. Esto nos permite garantizar la trazabilidad de los datasets de entrenamiento en cada fase del desarrollo."

== 3. Diversidad Algorítmica e Importancia por Permutación (2:30 - 4:15)

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 4:* En VS Code, mostrar el diccionario de modelos `models` (líneas 94-103) y el entrenamiento de la Red Neuronal MLP (líneas 117-126).
  ],
)

*Guión:*
"Una de las decisiones arquitectónicas clave del proyecto es la diversidad algorítmica. No existe un modelo único que funcione perfectamente para todos los roles del juego. Un jugador de la línea superior tiene objetivos muy distintos a los de un soporte.

Por esta razón, evaluamos simultáneamente nueve arquitecturas diferentes. Tenemos modelos lineales e intuitivos como la Regresión Logística y el Análisis de Discriminante Lineal, pasando por modelos basados en árboles como Random Forest y XGBoost, hasta llegar a Redes Neuronales MLP con TensorFlow y Keras que ven aquí en el código.

El sistema segmenta automáticamente el dataset y entrena un set independiente de estos nueve modelos para cada uno de los roles competitivos: Top, Jungle, Mid, ADC y Utility."

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 5:* En VS Code, resaltar las líneas donde se calcula `permutation_importance` (línea 114 y línea 143 con el wrapper personalizado).
  ],
)

*Guión:*
"Pero esto nos traía un problema técnico: ¿cómo comparamos la importancia de las variables entre un árbol de decisión y una red neuronal de caja negra de forma justa?

Para solucionarlo de manera uniforme, implementamos la Importancia por Permutación de Atributos. Este método evalúa el modelo original, luego desordena aleatoriamente los valores de una variable y mide cuánto cae el rendimiento del modelo. Si el rendimiento cae drásticamente al desordenar esa variable, significa que es clave para predecir la victoria.

Hacer esto de forma agnóstica nos permite unificar la explicabilidad y ofrecerle al usuario un diagnóstico consistente, independientemente del modelo de fondo que esté usando la aplicación."

== 4. MLOps y Registro de Experimentos con MLflow (4:15 - 5:30)

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 6:* Cambiar al navegador web y mostrar la interfaz de *MLflow* corriendo en `http://localhost:5000` (o donde esté configurada). Mostrar los diferentes runs registrados bajo el experimento `League_Learning_AI` y cómo se guardan los parámetros, métricas y modelos.
  ],
)

*Guión:*
"Para llevar esto a un nivel profesional e industrial, integramos MLflow como base de nuestra infraestructura de MLOps.

Como pueden ver aquí en el servidor de seguimiento, cada entrenamiento queda registrado como un experimento único. MLflow nos permite auditar qué versión del dataset usamos, guardar los archivos de los modelos y los escaladores como artefactos, y comparar métricas clave como el F1-Score y el ROC-AUC en tiempo real.

Esto es fundamental en un entorno competitivo como League of Legends, donde las constantes actualizaciones y parches de balance de Riot Games nos obligan a reentrenar y desplegar nuevos modelos sin perder la trazabilidad histórica de su rendimiento."

== 5. Demo en Vivo de la Aplicación y Simulador Dinámico (5:30 - 8:30)

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 7:* Regresar a la interfaz de Streamlit. Ir a la sección de *Rankings* en la barra lateral. Hacer una búsqueda rápida escribiendo un nombre de invocador real o de prueba, y mostrar la tabla paginada.
  ],
)

*Guión:*
"Ahora veamos todo esto funcionando en la práctica dentro de nuestra plataforma interactiva.

Lo primero que ve el usuario es la sección de Rankings Globales. Aquí centralizamos los perfiles competitivos de los invocadores. Podemos buscar perfiles específicos, clasificados jerárquicamente por rangos y ligas, lo cual nos sirve para contextualizar el nivel táctico en el que se están moviendo las estadísticas."

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 8:* Cambiar en el menú de la aplicación al simulador interactivo, conocido como *El Oráculo*. Seleccionar un rol específico (por ejemplo, *MIDDLE* o *JUNGLE*) y un modelo (por ejemplo, *XGBoost*).
  ],
)

*Guión:*
"Pero el verdadero motor inteligente de la plataforma es este simulador, al que llamamos 'El Oráculo'.

Aquí es donde los nueve modelos que entrenamos se ponen a disposición del usuario. El jugador puede seleccionar su rol competitivo y la arquitectura de IA que prefiera para realizar su simulación táctica."

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 9:* Mover algunos sliders del simulador táctico (como aumentar la ventaja de oro en fase de líneas o las muertes de Barón Nashor). Mostrar cómo cambia reactivamente el gráfico Gauge de probabilidad de victoria y cómo se actualiza el gráfico interactivo de Plotly con el feature importance.
  ],
)

*Guión:*
"A diferencia de las estadísticas normales, este panel no es estático. El usuario puede mover los sliders para ajustar su desempeño: por ejemplo, qué pasa si aumenta su oro por minuto o si mejora significativamente su control de visión.

Al cambiar los parámetros, el modelo evalúa los datos de forma instantánea y nos devuelve la probabilidad predictiva de victoria reflejada en este gráfico Gauge.

Y abajo, gracias al cálculo de permutación unificado, Plotly nos dibuja el peso real que tiene cada una de estas variables. En este caso específico, vemos que la ventaja de oro y experiencia en la fase de líneas es la palanca táctica con mayor impacto. Esto le da al jugador una meta de entrenamiento clara e inmediata."

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 10:* Ir a la barra lateral de la app Streamlit y mostrar el selector de versiones de IA que interactúa con MLflow. Cambiar de versión para demostrar cómo se cargan dinámicamente diferentes runs históricos de la IA.
  ],
)

*Guión:*
"Por último, integramos este selector de versiones de Inteligencia Artificial que se comunica directamente con MLflow.

Esto nos permite un viaje en el tiempo técnico. Si en el futuro el juego cambia por un nuevo parche y entrenamos nuevos modelos, el analista puede simplemente seleccionar la versión correspondiente en esta barra lateral. La aplicación descargará de forma transparente los artefactos actualizados y recalibrará todo el simulador sin necesidad de reiniciar o modificar el código del despliegue."

== 6. Conclusión (8:30 - 9:30)

#block(
  fill: rgb("#f1faee"),
  inset: 8pt,
  radius: 4pt,
  stroke: rgb("#a8dadc"),
  [
    *Acción 11:* Regresar a la página de inicio o mostrar una diapositiva final de agradecimiento si la hay. Si no, mantén la pantalla del simulador activa para finalizar.
  ],
)

*Guión:*
"Con League Learning, demostramos que el aprendizaje supervisado puede transformar la forma en que entendemos el rendimiento competitivo.

Pasamos de un análisis basado en la intuición de jugadas aisladas a un diagnóstico predictivo riguroso respaldado por evidencia matemática. La combinación de diversidad de modelos por rol, unificación de explicabilidad con Permutation Importance y una infraestructura de MLOps robusta con MLflow asegura que este sistema no solo sea útil hoy, sino sostenible en el tiempo a medida que el ecosistema de los eSports siga evolucionando.

Muchas gracias por su atención."
