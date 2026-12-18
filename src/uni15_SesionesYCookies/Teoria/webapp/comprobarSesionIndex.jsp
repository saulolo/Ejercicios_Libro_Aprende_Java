<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Sesión Nueva</title>
</head>
<body>

<%-- === COMPROBACIÓN DE SESIÓN NUEVA === --%>
<%-- Puede resultar útil en ocasiones comprobar si la sesión es nueva, es decir, si acaba de ser creada. Para ello se
utiliza el método isNew(). En el siguiente ejemplo podemos ver en funcionamiento este método.
El objeto session se crea por defecto. No es necesario crearlo de forma explícita. Tampoco es necesario indicar en cada
página JSP que se deben mantener en memoria los valores, se hace todo de forma automática.
--%>

Sesión nueva: <%= session.isNew() %> <br>
Recargar la pagina con F5

</body>
</html>