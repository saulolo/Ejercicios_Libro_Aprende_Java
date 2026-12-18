<%@ page import="uni15_SesionesYCookies.Teoria.clases.Persona" %>
<%@ page import="com.fasterxml.jackson.databind.ObjectMapper" %>
<%@ page import="java.net.URLDecoder" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Cookies</title>
</head>
<body>
<%-- === COOKIES === --%>
<%-- Una cookie (galleta en inglés) es un fichero que se graba en el ordenador del propio usuario (no en el servidor) y
que, por tanto, permite guardar información de manera local. Una cookie es algo parecido a una sesión aunque, a diferencia
de esta última, la cookie no se borra cuando se cierra el navegador ni siquiera cuando se apaga el ordenador; para
eliminarla hay que borrarla de forma explícita.
Las cookies se crean y se gestionan mediante la clase homónima: Cookie. En realidad, las sesiones están implementadas
como cookies internamente. Cada vez que se inicia una sesión, se crea una cookie llamada JSSESIONID que expira cuando
se cierra la sesión.
--%>

<%-- == Creación de Cookies == --%>
<%-- Para crear una cookie se usa el constructor Cookie(). Cookie(String name, String value)
A cada cookie se le da un nombre y un valor, igual que cuando se asigna un objeto a una sesión. A diferencia de las
sesiones en las que podíamos asignar objetos de cualquier tipo como por ejemplo números enteros, instancias o listas;
en una cookie solo podemos guardar una cadena de caracteres. A pesar de esta limitación, existen algunos “trucos” para
almacenar objetos complejos en cadenas de caracteres.

Dependiendo del navegador utilizado y de la versión, estos datos se pueden ver de diferente manera. Veamos cómo se
pueden ver las cookies creadas en Chrome.
--%>

<%-- == Ruta y caducidad de una cookie == --%>
<%-- Cada cookie se graba en una determinada ruta; por defecto en Netbeans, cuando no se especifica ninguna, la ruta de
la cookie coincide con el nombre del proyecto. Por ejemplo, si el proyecto se llama Cookies01, la ruta será /Cookies01.
La ruta de una cookie se puede cambiar con el método setPath().
También se puede especificar la caducidad, es decir, el tiempo de vida. Esto se hace mediante el método setMaxAge() que
toma como parámetro el tiempo en segundos que durará la cookie, siempre que ese parámetro sea un número positivo. Si se
proporciona un número negativo, la cookie se borrará cuando se cierre el navegador.
--%>

<%-- == Cómo obtener todas las cookies == --%>
<%-- Veamos con un programa de ejemplo cómo podemos obtener todos los valores de las cookies almacenadas en localhost.
La clave está en que request.getCookies() devuelve un array de cookies que podemos recorrer con un simple bucle for. --%>

<h1>Lectura y Recuperación de Cookies</h1>

<%
    Cookie[] cookies = request.getCookies();
    boolean encontrada = false;

    if (cookies != null) {
        for (Cookie cookie : cookies) {
            // Imprimimos todas las cookies de forma general
            out.print("<b>" + cookie.getName() + "</b>: " + cookie.getValue() + "<br>");

            // Buscamos específicamente nuestra cookie "alguien" para reconstruir el objeto
            if ("alguien".equals(cookie.getName())) {
                encontrada = true;
                try {
                    // 1. Decodificamos el valor de la cookie (invertimos el URLEncoder)
                    String jsonDecodificado = URLDecoder.decode(cookie.getValue(), "UTF-8");

                    // 2. Usamos Jackson para transformar el JSON de vuelta en un Objeto Java
                    ObjectMapper mapper = new ObjectMapper();
                    Persona personaRecuperada = mapper.readValue(jsonDecodificado, Persona.class);
%>
<div style="background: #e8f5e9; padding: 15px; margin-top: 15px; border-radius: 6px;">
    <h3 style="color: #2e7d32; margin-top: 0;">¡Objeto Persona reconstruido con éxito desde la Cookie!</h3>
    <p><strong>Nombre:</strong> <%= personaRecuperada.getNombre() %></p>
    <p><strong>Cargo:</strong> <%= personaRecuperada.getCargo() %></p>
    <p><strong> toString():</strong> <%= personaRecuperada.toString() %></p>
</div>
<%
                } catch (Exception e) {
                    out.println("<p style='color: red;'>Error al deserializar el JSON de la cookie: " + e.getMessage() + "</p>");
                }
            }
        }
    }

    if (!encontrada) {
        out.println("<p style='color: orange;'>No se encontró la cookie 'alguien'. <a href='objetos-complejos-cookies.jsp'>Guarda una primero</a>.</p>");
    }
%>

<br>
<hr>
<a href="objetos-complejos-cookies.jsp">Volver a la página de guardado</a>

</body>
</html>