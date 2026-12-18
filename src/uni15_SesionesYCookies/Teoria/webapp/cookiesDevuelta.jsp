<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Obtiene el valor de una cookie</</title>
</head>
<body>

<%
    String nombre = request.getParameter("nombre");
    Cookie cookie = dameCookie(request, nombre);
    if (cookie == null) {
        out.println("No se ha encontrado ninguna cookie con ese nombre.");
    } else {
        out.println("El valor de la cookie " + nombre + " es " + cookie.getValue());
    }
%>
</body>
</html>
<%!
    public static Cookie dameCookie(HttpServletRequest request, String nombre) {
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (cookie.getName().equals(nombre)) {
                    return cookie;
                }
            }
        }
        return null;
    }
%>

</body>
</html>