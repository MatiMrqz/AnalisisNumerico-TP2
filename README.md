# 📘 Ejercicios de Derivación Numérica en GNU Octave

Este repositorio contiene la **implementación en GNU/Octave** de los ejercicios de **Derivación Numérica** planteados en la cátedra de **Métodos Numéricos – UTN FRM**.
El objetivo es desarrollar, ejecutar y analizar distintos métodos de derivación aproximada, evaluando sus errores y comparando los resultados con las soluciones analíticas conocidas.

---

## 📑 Contenido de los ejercicios

### **Ejercicio 1 – Derivación de la función seno en un punto**

* Función: \$y = \sin(x)\$, evaluada en \$x = \pi/10\$.
* Métodos aplicados:

  * **Derivada hacia adelante (dos puntos)**
  * **Derivada centrada (tres puntos)**
  * **Segunda derivada central**
* Se calculan errores absolutos y se analiza la convergencia en escala log-log.
* Comparación entre distintas ubicaciones del punto de evaluación (\$x = \pi/10\$ vs \$x = \pi/1.8\$).

---

### **Ejercicio 2 – Derivación de la función coseno en todo el período**

* Función: \$y = \cos(x)\$, en el intervalo $\[0, 2\pi]\$.
* Métodos aplicados: derivación de **orden de error 2** (centrada).
* Se estudia para distintas discretizaciones: \$N = 5, 10, 20\$.
* Comparación con la solución exacta y graficación de resultados.

---

### **Ejercicio 3 – Derivación de la función exponencial**

* Función: \$y(x) = 1 - e^{-2x}\$, en el rango $\[0, 2]\$.
* Se aplica la regla central de derivación de **orden de error 2**.
* Se consideran discretizaciones con \$N = 5, 10, 20\$.
* Gráficas comparativas entre derivada numérica y exacta.

---

### **Ejercicio 4 – Derivación de \$y(t) = e^{pt}\sin(wt)\$**

* Función: \$y(t) = e^{pt} \cdot \sin(4t)\$ en \$t \in \[0, 8]\$.
* Se obtiene la derivada primera con reglas de derivación central de **orden de error 2**.
* Se estudia para discretizaciones con \$N = 10, 50, 100\$.
* Comparación con la solución exacta y graficación conjunta.

---

## 🛠️ Tecnologías utilizadas

* **GNU Octave / MATLAB**
* Scripts organizados por ejercicio.
* Uso de `linspace`, `plot`, y funciones propias para derivación numérica.

---

## 🚀 Ejecución de los programas

1. Clonar este repositorio:

   ```bash
   git clone https://github.com/usuario/derivacion-numerica-octave.git
   ```
2. Abrir Octave en la carpeta del proyecto.
3. Ejecutar el script correspondiente a cada ejercicio, por ejemplo:

   ```octave
   ejercicio1.m
   ```

---

## 📊 Resultados esperados

* Tablas con valores aproximados de derivadas.
* Gráficos de comparación entre derivadas numéricas y exactas.
* Análisis de error y convergencia en escala logarítmica.

---

## 📖 Referencias

* **Apunte: Derivación Numérica – Ejercicios 2023 (UTN FRM)**
* Métodos numéricos aplicados a ingeniería – UTN FRM.
