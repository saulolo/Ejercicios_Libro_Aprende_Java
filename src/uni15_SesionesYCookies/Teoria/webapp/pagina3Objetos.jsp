<%@ page import="java.util.Collections" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Objetos en Sesiones</title>
</head>
<body>

<h1>Variables de sesiones recuperadas</h1>

<%
    for (int numero: (ArrayList<Integer>)session.getAttribute("n")) {
      out.print((Integer)numero + " ");
    }
%>
<hr>
<%= session.getAttribute("persona")%>


</body>
</html>