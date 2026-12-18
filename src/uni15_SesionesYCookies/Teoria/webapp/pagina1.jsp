<%@ page import="java.util.Collections" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <style>
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
        }
    </style>
    <title>Sesiones</title>
</head>
<body>
<table>

    <%-- En la página 1 se muestra el contenido de todas las variables de sesión. Para ello se hace uso del método
    getAttributeNames().--%>

    <tr><th>Nombre</th><th>Valor</th></tr>
    <%
        for (String nombre : Collections.list(session.getAttributeNames())) {
            out.print("<tr><td>" + nombre + "</td>");
            out.print("<td>" + session.getAttribute(nombre) + "</td></tr>");
        }
    %>
</table>

</body>
</html>