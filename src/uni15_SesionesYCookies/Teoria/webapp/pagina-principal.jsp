<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Login y Control de Usuarios</title>
</head>
<body>

<%-- === LOGIN Y CONTROL DE USUARIOS === --%>
<%-- Las sesiones se crearon originalmente para guardar información de los usuarios que navegan por un sitio web.
A día de hoy, las sesiones se siguen usando principalmente para ese cometido.
De forma típica, un usuario que entra en una aplicación web se loguea (inicia sesión) dando sus credenciales y una vez
que se comprueba la validez de esas credenciales, se guardan en memoria ciertos datos que indican a la aplicación en
todo momento quién es el usuario que está conectado.

Realizaremos a continuación un control de usuarios básico pero más que suficiente para ilustrar este concepto.
El nombre de usuario se obtiene mediante session.getAttribute("usuario"). En caso de que el usuario no haya iniciado
sesión o bien la haya cerrado, el valor devuelto será null. Por tanto es muy fácil saber si un usuario se ha logueado o
no. --%>

<h1>Pagina Principal</h1>

<%
    if (session.getAttribute("usuario") == null) {
%> <a href="formulario-login.jsp">Entrar</a>
<% } else {
%>
Logueado como: <a href="perfil.jsp"><%= session.getAttribute("usuario") %>
</a>
(<a href="logout.jsp">Salir</a>
<%
    }
%>

<p>Página principal con información pública que puede ver cualquier usuario.</p>

</body>
</html>