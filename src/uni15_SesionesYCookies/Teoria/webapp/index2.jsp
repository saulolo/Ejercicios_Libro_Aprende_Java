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


<%-- === CONTROL DE ACCESO EN LA PÁGINA PRINCIPAL === --%>
<%
    // Fail-Fast: Si el usuario no ha iniciado sesión (es null),
    // lo redirigimos de inmediato al formulario de login para proteger la página.
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("formulario-login.jsp");
        return; // Detiene la ejecución de la página
    }
%>

<h1>Página Principal</h1>

<p>
    Logueado como: <strong><%= session.getAttribute("usuario") %></strong> |
    <a href="perfil.jsp">Ver Perfil</a> |
    <a href="logout.jsp">Salir (Cerrar Sesión)</a>
</p>

<p>Página principal con información exclusiva que solo pueden ver los usuarios autenticados.</p>

</body>
</html>