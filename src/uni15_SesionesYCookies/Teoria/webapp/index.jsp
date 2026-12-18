<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Sesiones</title>
</head>
<body>

<%-- === ASIGNACIÓN Y RECUPERACIÓN OBJETOS EN UNA SESION === --%>
<%-- Veamos un ejemplo sencillo en el que se asignan y se recuperan objetos de una sesión. En la página principal
index.jsp se asignan una serie de valores que se van a conservar en memoria. Esta página tiene dos enlaces que van a
pagina1.jsp y pagina2.jsp respectivamente. Observa que no se pasan datos por ningún formulario ni tampoco mediante los
enlaces.--%>

<%
    session.setAttribute("palabra", "hola");
    session.setAttribute("aleatorio", (int) (Math.random() * 10) + 1);
    session.setAttribute("color", "verde");
%>

<p>Variables de sesión asignadas</p>
<p><a href="pagina1.jsp">Página 1</a></p>
<p><a href="pagina2.jsp">Página 2</a></p>

</body>
</html>