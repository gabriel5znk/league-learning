#import "apuntesPlantillaT.typ": *
#show: config

= Plan Básico

+ Explicar el contexto del juego

+ Mostrar página principal

+ Entrar en un perfil

+ Explicar las variables disponibles

+ Entrar a la sección del simulador

+ Mostrar los modelos separados por rol

+ Mostrar el MLOps cambiando versiones

+ Moverse a la sección de estadísticas

+ Mostrar cómo cambian según la versión de MLOps

== Plan Detallado Experimental

+ Explicar el contexto del juego (con la sección de la página que lo explica)

  - Hablar sobre las reglas básicas, el entorno competitivo profesional y las partidas competitivas, incluyendo datos para asombrar

  - Explicar que la variable objetivo es el ganador de una partida y que se basa en las estadísticas de los jugadores

  - Mencionar que el juego tiene 5 roles y que cada uno tiene sus propias estadísticas, por eso hay 5 modelos de cada tipo para cada rol

  - Explicar que el objetivo es determinar cuáles son las variables más importantes para determinar la victoria o derrota

+ Mostrar página principal

  - Hablar sobre los datos reales de partidas extraídos de la API de Riot Games

  - Mostrar brevemente cómo la página muestra los perfiles ordenados por el ranking

  - Entrar al perfil de Caps

+ Entrar en un perfil

  - Mostrar brevemente cómo la página muestra las estadísticas de un jugador

  - Explicar las variables disponibles, su significado y destacar que un análisis superficial no es suficiente para predecir el ganador de una partida

  - Mostrar brevemente la predicción del modelo para ese perfil

+ Entrar a la sección del simulador

  - Explicar la interfaz, diciendo que los parámetros que se pueden cambiar son los 6 parámetros más importantes detectados por ese modelo

  - Hacer una predicción inicial e ir cambiando los parámetros para mostrar cómo cambia la predicción

  - Mostrar el selector de distintos modelos y seleccionar algunos para ir mostrando cómo cambia la predicción, las variables más importantes y el rendimiento del modelo según las métricas de validación, también mencionar el modelo con mayor ROC-AUC

  - Mostrar los modelos separados por rol

+ Mostrar el MLOps cambiando versiones

  - Mostrar que al cambiar la versión se muestra la fecha de entrenamiento

  - Experimentar un poco más con otras simulaciones en distintas versiones, explicar que cada versión solo añade nuevas partidas al dataset

+ Moverse a la sección de estadísticas

  - Mostrar cómo cambian las estadísticas según la versión de MLOps, por ejemplo, cómo cambia la cantidad de partidas jugadas, jugadores únicos, etc. Así se muestra que de verdad se están añadiendo nuevas partidas al dataset

+ Volver a la sección del simulador para despedirse

= A Evaluar

- Mostrar las líneas de código que manejan el MLOps

- Traer datos para asombrar como la cantidad de partidas jugadas cada cierto tiempo en todo el mundo, la cantidad de jugadores, dinero de los premios, espectadores simultáneos, etc. #sym.arrow aprobado, en la sección del contexto del juego se incluirán esos datos

- Hacer una sección de la página que explique el contexto del juego y muestre los datos para asombrar. #sym.arrow aprobado
