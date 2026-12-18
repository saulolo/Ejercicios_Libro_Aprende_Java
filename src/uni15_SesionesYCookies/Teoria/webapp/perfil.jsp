<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Perfil del usuario</title>
</head>
<body>

<%
    if (session.getAttribute("usuario") == null) {
        session.setAttribute("error", "Debe iniciar sesión para acceder a la página de perfil.");
        response.sendRedirect("formulario-login.jsp");
    }
%>
<h1>Perfil de usuario</h1>
<table>
    <tr>
        <td>
            <img src="img/user.png" alt="Avatar">
        <td>
            Usuario: <%= session.getAttribute("usuario")%><br>
            Página de perfil con información del usuario.<br>
            <a href="index2.jsp">Página principal</a>
        </td>
    </tr>

</table>

</body>
</html>