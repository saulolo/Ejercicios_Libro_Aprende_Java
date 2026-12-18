<%@ page import="java.util.ArrayList" %>
<%@ page import="uni15_SesionesYCookies.Teoria.clases.Persona" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Objetos Complejos en la Sesion</title>
</head>
<body>

<%-- === OBJETOS COMPLEJOS DENTRO DE UNA SESIÓN === --%>
<%-- Los valores que guardan los objetos de una sesión no tienen por qué ser siempre cadenas de caracteres o números,
pueden ser cualquier tipo de dato, incluso la combinación de varios tipos.
 En el siguiente ejemplo, vamos a cargar en una sesión tanto una lista de números enteros como un objeto de la clase
 Persona.
 --%>

<h1>Variables de Sesion Establecidas</h1>

<%
    ArrayList<Integer> n = new ArrayList<>();
    for (int i = 0; i < 10; i++) {
      n.add((int) (Math.random() * 10) + 1);
    }

    session.setAttribute("n", n);

    Persona persona = new Persona("Saul", "Ingeniero");
    session.setAttribute("Persona", persona);
%>

<p>
    <a href="pagina3Objetos.jsp"></a>
</p>



</body>
</html>