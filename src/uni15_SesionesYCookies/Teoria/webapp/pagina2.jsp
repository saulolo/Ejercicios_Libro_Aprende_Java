<%@ page import="java.text.DateFormat" %>
<%@ page import="java.util.Calendar" %>
<%@ page import="java.text.SimpleDateFormat" %>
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

<%-- En la página 2 se utiliza el método getAttribute() para obtener el valor de un objeto asociado a la sesión.
Recuerda que si intentamos recuperar un objeto que no existe, recibiremos null como respuesta --%>

<%
    String miColor = (String) session.getAttribute("color");
    int n = (Integer) session.getAttribute("aleatorio");
    out.println("<p>El color es <b>" + miColor + "</b>");
    out.print("y el número es <b>" + n + "</b></p>");
%>
<p>Otra variable vale <b><%= session.getAttribute("otra")%>
</b></p>
<p>
    <%
        DateFormat formato = new SimpleDateFormat("dd/MM/yyyy hh:mm:ss");
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(session.getCreationTime());
        out.println("Incio de sesión: <b>" + formato.format(calendar.getTime()) + "</b>");
    %>
</p>
<p>Id de la sesión: <b><%= session.getId() %>
</b></p>


</body>
</html>