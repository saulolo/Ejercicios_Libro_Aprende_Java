<%@ page import="uni15_SesionesYCookies.Teoria.clases.Persona" %>
<%@ page import="com.fasterxml.jackson.databind.ObjectMapper" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Objetos complejos en Cookies</title>
</head>
<body>
<%-- == Objetos complejos dentro de una cookie == --%>
<%-- Hemos visto que una cookie se graba siembre como una cadena de texto ¿qué podemos hacer si queremos guardar objetos
de una determinada clase, un array, una lista o cualquier otra estructura que no sea una simple cadena? Afortunadamente
hay una solución, una estructura compleja se puede “aplanar” o convertir en un texto con formato JSON.
Lógicamente, para recuperar la estructura tendremos que realizar justo lo contrario, es decir, pasar el JSON a la
estructura correspondiente.
Es conveniente recordar que el tamaño máximo de una cookie es de 4Mb por lo que, si vamos a guardar mucha información en
local, quizás debamos plantearnos usar el almacenamiento que proporciona HTML5.
Para manipular datos en formato JSON vamos a usar la librería Jackson4 añadirlos a las librerías del proyecto.
--%>

<h1>Objetos complejos en Cookies (Guardar)</h1>

<%
    // 1. Creamos el objeto
    Persona alguien = new Persona("Susana Torio", "Programadora junior");

    // 2. Convertimos el objeto a texto JSON usando Jackson
    ObjectMapper mapper = new ObjectMapper();
    String json = mapper.writeValueAsString(alguien);

    // 3. Codificamos el JSON para que sea seguro almacenarlo en una Cookie (evita el error de caracteres [34])
    String jsonCodificado = URLEncoder.encode(json, "UTF-8");

    // 4. Creamos y configuramos la Cookie
    Cookie cookie = new Cookie("alguien", jsonCodificado);
    cookie.setPath("/");
    cookie.setMaxAge(60 * 60 * 24); // 1 día de duración
    response.addCookie(cookie);

    out.println("Se ha grabado el objeto aplanado: <b>" + json + "</b> en la cookie <b>alguien</b>");
%>

<p>
    <a href="cookies.jsp">Recuperar la cookie y reconstruir el objeto desde otra página</a>
</p>

</body>
</html>