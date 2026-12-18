<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Cookies Concreta</title>
</head>
<body>
<%-- == Cómo obtener una cookie concreta == --%>
<%-- Para obtener el valor de una cookie que tiene un nombre concreto hay que recorrer el array de cookies visto en el
ejemplo anterior. Si es algo que se va a realizar con frecuencia, lo mejor es aislar el código necesario en una pequeña
función que se llame por ejemplo dameCookie() y llamarla cada vez que haga falta. --%>

<form action="cookiesDevuelta.jsp" method="POST">
    Nombre de la <i>cookie</i> que quiere consultar
    <input type="text" name="nombre">
    <input type="submit" value="Aceptar">
</form>

</body>
</html>