<div align="center">

# ☕ Aprende Java con Ejercicios

### Todas las unidades del libro de **Luis José Sánchez**, resueltas una a una

<img src="./Portada.png" width="260" alt="Portada del libro Aprende Java con Ejercicios" />

<br/><br/>

![Java](https://img.shields.io/badge/Java-11+-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-Web-007396?style=for-the-badge&logo=java&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-JDBC-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-Estilos-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![Apache Tomcat](https://img.shields.io/badge/Tomcat-Servidor-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

![Estado](https://img.shields.io/badge/estado-completado-success?style=flat-square)
![Unidades](https://img.shields.io/badge/unidades-15%2F15-blueviolet?style=flat-square)
![Archivos Java](https://img.shields.io/badge/archivos%20.java-411-orange?style=flat-square)
![Archivos JSP](https://img.shields.io/badge/archivos%20.jsp-91-blue?style=flat-square)
![Propósito](https://img.shields.io/badge/propósito-educativo-yellow?style=flat-square)
![Último commit](https://img.shields.io/github/last-commit/saulolo/Ejercicios_Libro_Aprende_Java?style=flat-square)

_Libro de Luis José Sánchez · Edición 2019_

[Unidades](#-unidades-del-libro) ·
[Inicio rápido](#-inicio-rápido) ·
[Tecnologías](#-construido-con) ·
[Contribuir](#-contribuyendo) ·
[Autor](#-autor)

</div>

---

## 🎯 Sobre el proyecto

Este repositorio reúne **la solución de todos los ejercicios** del libro **_Aprende Java con Ejercicios_** de Luis José Sánchez, desde el primer `System.out.println` hasta aplicaciones web con **JSP**, **sesiones**, **cookies** y **acceso a bases de datos**.

Es un proyecto de carácter **educativo**: un camino completo de iniciación en el lenguaje **Java**, trabajado ejercicio a ejercicio durante casi dos años hasta culminar las 15 unidades del libro.

> **¿Estás aprendiendo Java?** Intenta resolver cada ejercicio por tu cuenta antes de mirar la solución. Úsalo como guía, no como atajo.

<table>
<tr>
<td align="center"><h3>15</h3>unidades completadas</td>
<td align="center"><h3>411</h3>archivos <code>.java</code></td>
<td align="center"><h3>91</h3>páginas <code>.jsp</code></td>
<td align="center"><h3>~2</h3>años de constancia</td>
</tr>
</table>

---

## 📚 Tabla de contenidos

- [Sobre el proyecto](#-sobre-el-proyecto)
- [Unidades del libro](#-unidades-del-libro)
- [Ruta de aprendizaje](#-ruta-de-aprendizaje)
- [Estructura del repositorio](#-estructura-del-repositorio)
- [Inicio rápido](#-inicio-rápido)
  - [Requisitos previos](#requisitos-previos)
  - [Clonar el repositorio](#clonar-el-repositorio)
  - [Ejecutar un ejercicio](#ejecutar-un-ejercicio)
  - [Unidades web (12 a 15)](#unidades-web-12-a-15)
- [Construido con](#-construido-con)
- [Contribuyendo](#-contribuyendo)
- [Autor](#-autor)
- [Licencia](#-licencia)
- [Expresiones de gratitud](#-expresiones-de-gratitud)
- [Créditos](#-créditos)

---

## 📖 Unidades del libro

| #  | Unidad | Temas clave | Carpeta |
|:--:|--------|-------------|---------|
| 1  | **Formato** | Salida por pantalla, caracteres especiales | [`uni1_Formato`](src/uni1_Formato) |
| 2  | **Variables** | Tipos de datos, operadores | [`uni2_Variables`](src/uni2_Variables) |
| 3  | **Entrada de datos** | Lectura por teclado con `Scanner` | [`uni3_EntradaDeDatos`](src/uni3_EntradaDeDatos) |
| 4  | **Condicionales** | `if`, `else`, `switch` | [`uni4_Condicionales`](src/uni4_Condicionales) |
| 5  | **Bucles** | `for`, `while`, `do-while` | [`uni5_Bucles`](src/uni5_Bucles) |
| 6  | **Números aleatorios** | `Math.random()`, simulaciones | [`uni6_NumerosAleatorios`](src/uni6_NumerosAleatorios) |
| 7  | **Arrays** | Arrays de una y dos dimensiones | [`uni7_Arrays`](src/uni7_Arrays) |
| 8  | **Funciones** | Métodos, parámetros, recursividad | [`uni8_Funciones`](src/uni8_Funciones) |
| 9  | **Programación orientada a objetos** | Clases, herencia, polimorfismo | [`uni9_POO`](src/uni9_POO) |
| 10 | **Colecciones y diccionarios** | `ArrayList`, `HashMap` | [`uni10_ColeccionesDiccionarios`](src/uni10_ColeccionesDiccionarios) |
| 11 | **Ficheros de texto** | Lectura/escritura de ficheros, argumentos por línea de comandos | [`uni11_FicherosDeTextos`](src/uni11_FicherosDeTextos) |
| 12 | **Aplicaciones web con JSP** | Formularios, parámetros, páginas dinámicas | [`uni12_AplicacionesWebJSP`](src/uni12_AplicacionesWebJSP) |
| 13 | **Acceso a bases de datos** | JDBC con PostgreSQL desde JSP | [`uni13_AccesoBasesDeDatos`](src/uni13_AccesoBasesDeDatos) |
| 14 | **Control de excepciones** | `try`, `catch`, `finally`, excepciones propias | [`uni14_ControlDeExcepciones`](src/uni14_ControlDeExcepciones) |
| 15 | **Sesiones y cookies** | `session`, `Cookie`, estado entre peticiones | [`uni15_SesionesYCookies`](src/uni15_SesionesYCookies) |

---

## 🧭 Ruta de aprendizaje

```mermaid
flowchart LR
    A[Formato] --> B[Variables] --> C[Entrada] --> D[Condicionales]
    D --> E[Bucles] --> F[Aleatorios] --> G[Arrays] --> H[Funciones]
    H --> I[POO] --> J[Colecciones] --> K[Ficheros]
    K --> L[JSP] --> M[Bases de datos] --> N[Excepciones] --> O[Sesiones y cookies]

    classDef base fill:#ED8B00,stroke:#b36800,color:#fff;
    classDef oop fill:#5382a1,stroke:#2f5d7c,color:#fff;
    classDef web fill:#4169E1,stroke:#2a4aa8,color:#fff;
    class A,B,C,D,E,F,G,H base;
    class I,J,K,N oop;
    class L,M,O web;
```

<sub>Naranja: fundamentos · Azul acero: Java intermedio · Azul: desarrollo web</sub>

---

## 📂 Estructura del repositorio

```text
Ejercicios_Libro_Aprende_Java
 ┣ src
 ┃ ┣ uni1_Formato              ← un archivo por ejercicio (Ejercicio1_6_1.java…)
 ┃ ┣ uni2_Variables
 ┃ ┣ …
 ┃ ┣ uni9_POO
 ┃ ┃ ┗ Ejercicios
 ┃ ┃   ┗ Ejercicio9_x_y         ← ejercicios con varias clases van en su propia carpeta
 ┃ ┣ uni12_AplicacionesWebJSP
 ┃ ┃ ┣ Teoria
 ┃ ┃ ┗ Ejercicios/webapp        ← páginas .jsp e imágenes
 ┃ ┗ uni15_SesionesYCookies
 ┣ build.xml                   ← proyecto Ant (NetBeans)
 ┣ Portada.png
 ┗ README.md
```

> Los ejercicios siguen la numeración del libro: `Ejercicio5_4_30` es el ejercicio **30** de la sección **5.4**.

---

## ⚡ Inicio rápido

### Requisitos previos

| Herramienta | Versión | ¿Para qué? |
|-------------|---------|------------|
| [JDK](https://adoptium.net/) | 11 o superior | Compilar y ejecutar los ejercicios |
| [Git](https://git-scm.com/) | Cualquiera | Clonar el repositorio |
| [Apache Tomcat](https://tomcat.apache.org/) | 10.1 | Solo para las unidades web (12, 13 y 15) |
| [PostgreSQL](https://www.postgresql.org/) | Cualquiera | Solo para la unidad 13 |

Verifica tu instalación de Java:

```shell
java -version
```

> Asegúrate de que las variables de entorno `JAVA_HOME` y `PATH` apunten a tu instalación del JDK.

**¿Quieres el libro?** Consíguelo en [Leanpub](https://leanpub.com/aprendejava).

### Clonar el repositorio

```shell
git clone https://github.com/saulolo/Ejercicios_Libro_Aprende_Java.git
cd Ejercicios_Libro_Aprende_Java
```

### Ejecutar un ejercicio

**Opción 1 · IDE (recomendado):** abre la carpeta del proyecto en **IntelliJ IDEA** o **NetBeans** y ejecuta cualquier clase con método `main`.

**Opción 2 · Terminal:** desde Java 11 puedes ejecutar un archivo directamente:

```shell
java src/uni1_Formato/Ejercicio1_6_1.java
```

<details>
<summary>Compilar y ejecutar ejercicios con varias clases</summary>

<br/>

Los ejercicios de POO y colecciones tienen varias clases. Compílalas juntas y ejecuta la clase principal con su paquete completo:

```shell
javac -d out src/uni9_POO/Ejercicios/Ejercicio9_x_y/*.java
java -cp out uni9_POO.Ejercicios.Ejercicio9_x_y.NombreClasePrincipal
```

Reemplaza `Ejercicio9_x_y` y `NombreClasePrincipal` por el ejercicio que quieras probar.

</details>

### Unidades web (12 a 15)

<details>
<summary>Desplegar las páginas JSP en Tomcat</summary>

<br/>

1. Instala **Apache Tomcat 10.1** (versión usada en el proyecto).
2. Copia la carpeta `webapp` de la unidad a `TOMCAT_HOME/webapps/` (o usa el plugin _Smart Tomcat_ de IntelliJ).
3. Inicia Tomcat y abre `http://localhost:8080/<nombre-carpeta>/index.jsp`.

</details>

<details>
<summary>Configurar PostgreSQL para la unidad 13</summary>

<br/>

1. Crea la base de datos que usa cada ejercicio y ajusta usuario y contraseña en la cadena `jdbc:postgresql://…` del `.jsp`.
2. Copia el driver JDBC de PostgreSQL (`postgresql-x.y.z.jar`) a `TOMCAT_HOME/lib/`.
3. Reinicia Tomcat.

> Nunca subas tus credenciales reales al repositorio.

</details>

---

## 🔧 Construido con

<div align="center">

<img src="https://skillicons.dev/icons?i=java,bootstrap,postgres,idea,git,github" alt="Tecnologías" />

</div>

- **Java**: lenguaje principal del proyecto.
- **JSP + Servlets**: aplicaciones web de las unidades 12 a 15.
- **Bootstrap**: estilos de las páginas JSP.
- **PostgreSQL + JDBC**: acceso a bases de datos.
- **Apache Tomcat**: servidor para desplegar las páginas JSP.
- **Apache Ant / NetBeans** e **IntelliJ IDEA**: entorno de desarrollo y construcción.

---

## 🤝 Contribuyendo

¡Gracias por tu interés en contribuir a este proyecto!

### Reglas para enviar Pull Requests

1. Asegúrate de que tu código compile, esté probado y sea compatible con la rama `main`.
2. Sigue un estilo de código consistente con el resto del proyecto.
3. Si agregas nuevas características, documenta claramente cómo usarlas.

### Informar problemas

¿Encontraste un error? [Abre un issue](https://github.com/saulolo/Ejercicios_Libro_Aprende_Java/issues) con detalles claros y los pasos para reproducirlo.

### Comunicación y ayuda

Me encanta escuchar tus ideas y responder tus preguntas. Puedes [contactarme por LinkedIn](https://www.linkedin.com/in/saul-echeverri-duque/) o abrir un issue para recibir asistencia.

¡Espero trabajar contigo en este proyecto!

---

## 👤 Autor

<p align="center">
  <img src="docs/img/logo-saul-redondo.png" width="96" alt="Logo personal de Saul Echeverri"><br>
  <strong>Saul Echeverri Duque (Saulolo)</strong><br>
  <sub>Desarrollador de software, traductor y gamer</sub>
</p>

<p align="center">
  <a href="https://github.com/saulolo"><img src="https://img.shields.io/badge/GitHub-saulolo-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub saulolo"></a>
  <a href="mailto:saulolo@gmail.com"><img src="https://img.shields.io/badge/Correo-saulolo%40gmail.com-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Correo saulolo@gmail.com"></a>
  <a href="https://www.linkedin.com/in/saul-echeverri-duque"><img src="https://img.shields.io/badge/LinkedIn-saul--echeverri--duque-0A66C2?style=flat-square" alt="LinkedIn saul-echeverri-duque"></a>
</p>

¡Hola! Soy Saul 👋. De día escribo código; de noche, cuando el trabajo lo permite, sigo subiendo de nivel en algún RPG. Este repositorio es otro tipo de partida larga: resolver, uno a uno, todos los ejercicios de _Aprende Java con Ejercicios_.

Me tomó casi dos años llegar al final. Empezó con `System.out.println` y terminó con páginas JSP, bases de datos, sesiones y cookies. Lo dejo aquí por si a alguien más le sirve de guía en su propio camino con Java.

**Formación**

- Ingeniero de Software (Universidad de Antioquia y SENA, Colombia).

**Trayectoria**

Más de 7 años desarrollando microservicios con Java, Spring Boot y Angular, programando desde 2019:

- [IAS Software](https://www.ias.com.co/): Desarrollador de Software Full Stack
- [Cidenet](https://cidenet.net/): Analista de Desarrollo
- Convertic: Analista de Desarrollo

¿Encontraste un error o tienes una sugerencia? Abre un *issue* en este repositorio. Y si quieres hablar de código o de juegos, escríbeme: las dos conversaciones me gustan igual. 🎮

---

## 📄 Licencia

Este proyecto se basa en el libro **_Aprende Java con Ejercicios_** de Luis José Sánchez y se desarrolla con fines **educativos**. El uso de los ejercicios y del contenido del libro se realiza conforme a los derechos de uso permitidos por el autor y el editor.

> **Nota importante:** este proyecto **no** se distribuye bajo una licencia de código abierto estándar, ya que está destinado a fines personales y educativos. Si deseas usar o distribuir su contenido más allá de esos fines, obtén los permisos necesarios del autor y del editor del libro.

Respeta los derechos de autor y las restricciones legales asociadas al contenido del libro.

---

## 🎁 Expresiones de gratitud

Mi más sincero agradecimiento a **[Luis José Sánchez](https://luisjose.com/)**, autor de _Aprende Java con Ejercicios_. Su dedicación a la enseñanza y la claridad de su libro fueron la base de todo este proyecto.

¿Te resultó útil? Así puedes apoyarlo:

- **Dale una estrella** al repositorio para que más personas lo encuentren.
- **Compártelo** con amigos, colegas o en redes sociales.
- **Da las gracias públicamente** en el repositorio, en un issue o en tu blog.
- **Invita un café o una cerveza** virtual al autor o al único miembro del equipo (yo).
- **Dona por transferencia**: cuenta de ahorros Bancolombia `2301-5881-151`. Tu generosidad ayuda a mantener y mejorar el proyecto.

---

## 📜 Créditos

<div align="center">

Hecho con ❤️ por **[Saul Echeverri](https://github.com/saulolo)**

_Si este repositorio te ayudó a aprender Java, ¡deja tu estrella!_

</div>

<p align="center">
  <img src="docs/img/logo-saul-redondo.png" width="48" align="middle" alt="Logo personal de Saul Echeverri">
</p>
