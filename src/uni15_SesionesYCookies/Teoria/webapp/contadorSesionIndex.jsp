<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Contador de visitas</title>
</head>
<body>

<%-- === CONTADOR DE VISITAS CON SESIONES === --%>
<%-- Uno de los ejemplos más sencillos del uso de sesiones es un contador de visitas. Se trata de un contador de visitas
“local” ya que sirve para saber el número de accesos que realiza un determinado cliente (navegador); cada persona que se
conecta a la página, tiene su propia cuenta.
La primera vez que se carga la página, session.getAttribute("n") vale null, por tanto, se le asigna el valor 1.
Cuando session.getAttribute("n") tiene un valor distinto de null, se incrementa en 1. --%>

<%
    // 1. Comprobamos si el usuario hizo clic en el botón de reiniciar
    String reiniciar = request.getParameter("reiniciar");

    if (reiniciar != null && reiniciar.equals("true")) {
        // Destruimos por completo la sesión actual usando invalidate()
        // Esto borra la variable "n" y cualquier otro dato de sesión.
        if (session != null) {
            session.invalidate();
        }
        // Redirigimos a la misma página limpia para evitar reenvíos de formularios/parámetros
        response.sendRedirect("contadorSesionIndex.jsp");
        return; // Detenemos la ejecución aquí
    }

    // 2. Lógica normal del contador de visitas
    session.setAttribute(
            "n",
            session.getAttribute("n") == null ? 1 : (Integer) session.getAttribute("n") + 1
    );
%>

<h1>
    Has visitado esta página: <%= session.getAttribute("n") %> veces.
</h1>

<!-- Botón / Enlace para reiniciar la cuenta -->
<p>
    <a href="contadorSesionIndex.jsp?reiniciar=true">
        <button type="button" style="padding: 8px 15px; background-color: #d32f2f; color: white; border: none; border-radius: 4px; cursor: pointer;">
            Reiniciar contador (Invalidar Sesión)
        </button>
    </a>
</p>


</body>
</html>