<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Logion</title>
</head>
<body>
<%
        String usuario = request.getParameter("usuario");
        String contrasena = request.getParameter("contrasena");

        // Fail-Fast: Si entran sin datos, los mandamos al formulario
        if (usuario == null || contrasena == null) {
            response.sendRedirect("formulario-login.jsp");
            return;
        }

        if (usuario.trim().equals("pepe") && contrasena.trim().equals("1234")) {
            // Éxito: Guardamos el usuario en sesión y vamos a index2.jsp
            session.setAttribute("usuario", usuario.trim());
            response.sendRedirect("index2.jsp");
        } else {
            // Fallo: Guardamos error y regresamos al formulario
            session.setAttribute("error", "Usuario o contraseña incorrectos.");
            response.sendRedirect("formulario-login.jsp");
        }

%>
</body>
</html>