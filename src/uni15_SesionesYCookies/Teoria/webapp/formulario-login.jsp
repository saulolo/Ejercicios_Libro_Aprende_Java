<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Iniciar Sesion</title>
</head>
<body>

<%
    if (session.getAttribute("usuario") != null) {
        response.sendRedirect("index2.jsp");
    }
%>
<h1>Iniciar sesión</h1>
<form action="login.jsp" method="post">
    Usuario: <input type="text" name="usuario"><br>
    Contraseña: <input type="password" name="contrasena"><br>
    <input type="submit" value="Enviar">
</form>
<div style="color: red;">
    <p>
        <%=
        session.getAttribute("error") == null ?
                "" : session.getAttribute("error")
        %>

        <% session.removeAttribute("error"); %>
    </p>
</div>


</body>
</html>