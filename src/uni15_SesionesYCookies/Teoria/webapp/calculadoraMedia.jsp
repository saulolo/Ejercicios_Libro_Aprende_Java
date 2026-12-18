<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <!-- Bootstrap 4 para darle un aspecto limpio -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <title>Promedio de números</title>
</head>
<body class="bg-light p-5">

<%-- === PROMEDIO DE NÚMEROS === --%>
<%-- Escribe un programa que calcule la media de un conjunto de números positivos introducidos por el usuario mediante
un formulario (se introduce un número por cada carga de página). A priori, el programa no sabe cuántos números se
introducirán. El usuario indicará que ha terminado de introducir los datos cuando meta un número negativo (este último
número no se cuenta en la media). --%>

<div class="container" style="max-width: 500px;">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-primary text-white text-center font-weight-bold">
            <h5>Calculadora de Media</h5>
        </div>
        <div class="card-body p-4">

            <%
                // 1. Recogemos el parámetro que envió el formulario
                String numeroStr = request.getParameter("numero");

                // Variables de sesión para la suma y la cantidad de números
                Integer suma = (Integer) session.getAttribute("suma");
                Integer cantidad = (Integer) session.getAttribute("cantidad");

                // Si es la primera vez que se carga la página, inicializamos la sesión
                if (suma == null || cantidad == null) {
                    suma = 0;
                    cantidad = 0;
                    session.setAttribute("suma", suma);
                    session.setAttribute("cantidad", cantidad);
                }

                boolean finDelCalculo = false;
                double media = 0;

                // 2. Si el usuario envió un número a través del formulario
                if (numeroStr != null && !numeroStr.isBlank()) {
                    try {
                        double numeroIngresado = Double.parseDouble(numeroStr);

                        // 3. Regla de negocio: Si es NEGATIVO, terminamos
                        if (numeroIngresado < 0) {
                            if (cantidad > 0) {
                                media = (double) suma / cantidad;
                            }
                            finDelCalculo = true;
                        }
                        // 4. Si es POSITIVO (o cero), lo acumulamos en la sesión
                        else {
                            suma += (int) numeroIngresado;
                            cantidad++;

                            // Actualizamos los valores en la sesión
                            session.setAttribute("suma", suma);
                            session.setAttribute("cantidad", cantidad);
                        }

                    } catch (NumberFormatException e) {
                        out.println("<div class='alert alert-danger'>Por favor, introduce un número válido.</div>");
                    }
                }
            %>

            <%-- =========================================================================
                 VISTA 1: RESULTADO FINAL (Cuando se introduce un número negativo)
                 ========================================================================= --%>
            <% if (finDelCalculo) { %>
            <div class="text-center">
                <h4 class="text-success mb-3">¡Cálculo finalizado!</h4>
                <% if (cantidad > 0) { %>
                <p class="lead">Has introducido <strong><%= cantidad %></strong> números.</p>
                <div class="alert alert-info py-3">
                    <h3 class="mb-0">La media es: <strong><%= String.format("%.2f", media) %></strong></h3>
                </div>
                <% } else { %>
                <p class="text-muted">No se introdujo ningún número positivo.</p>
                <% } %>

                <!-- Botón para reiniciar la sesión y empezar de nuevo -->
                <%
                    // Invalidamos la sesión para limpiar los datos acumulados
                    session.invalidate();
                %>
                <!-- ✅ Apunta correctamente a media-numeros.jsp -->
                <a href="media-numeros.jsp" class="btn btn-primary btn-block font-weight-bold mt-4">
                    Calcular otra media
                </a>
            </div>

            <%-- =========================================================================
                 VISTA 2: FORMULARIO ACTIVO (Pidiendo números uno a uno)
                 ========================================================================= --%>
            <% } else { %>
            <p class="text-muted text-center mb-4">
                Introduce números positivos uno a uno. <br>
                Introduce un <strong>número negativo</strong> cuando desees calcular la media.
            </p>

            <% if (cantidad > 0) { %>
            <div class="alert alert-secondary text-center small mb-3">
                Llevas <strong><%= cantidad %></strong> número(s) acumulado(s).
            </div>
            <% } %>

            <!-- ✅ Apunta correctamente a media-numeros.jsp -->
            <form action="media-numeros.jsp" method="post">
                <div class="form-group">
                    <label class="font-weight-bold">Número actual:</label>
                    <input type="number" step="any" name="numero" class="form-control form-control-lg text-center"
                           placeholder="Ej: 15" required autofocus>
                </div>
                <button type="submit" class="btn btn-success btn-block font-weight-bold py-2">
                    Enviar número
                </button>
            </form>
            <% } %>

        </div>
    </div>
</div>

</body>
</html>