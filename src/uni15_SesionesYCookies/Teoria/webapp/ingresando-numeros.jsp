<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <!-- Bootstrap 4 para un diseño limpio -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <title>Estadisticas de números</title>
</head>
<body class="bg-light p-5">

<%-- === INGRESANDO NÚMEROS === --%>
<%-- 15.3.3. Realiza un programa que vaya pidiendo números hasta que se introduzca un numero negativo y nos diga cuantos números
se han introducido, la media de los impares y el mayor de los pares. El número negativo sólo se utiliza para indicar el
final de la introducción de datos pero no se incluye en el cómputo. --%>


<%-- === ESTADÍSTICAS DE NÚMEROS (Pares e Impares) === --%>
<div class="container" style="max-width: 550px;">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-dark text-white text-center font-weight-bold">
            <h5>Estadísticas de Números</h5>
        </div>
        <div class="card-body p-4">

            <%
                // 1. Recogemos el parámetro del formulario
                String numeroStr = request.getParameter("numero");

                // Variables de sesión
                Integer totalNumeros = (Integer) session.getAttribute("totalNumeros");
                Integer sumaImpares = (Integer) session.getAttribute("sumaImpares");
                Integer cantidadImpares = (Integer) session.getAttribute("cantidadImpares");
                Integer mayorPar = (Integer) session.getAttribute("mayorPar");

                // Inicializar sesión si es la primera carga
                if (totalNumeros == null) {
                    totalNumeros = 0;
                    sumaImpares = 0;
                    cantidadImpares = 0;
                    mayorPar = null; // Usamos null para saber si aún no se ha introducido ningún par

                    session.setAttribute("totalNumeros", totalNumeros);
                    session.setAttribute("sumaImpares", sumaImpares);
                    session.setAttribute("cantidadImpares", cantidadImpares);
                    session.setAttribute("mayorPar", mayorPar);
                }

                boolean finDelCalculo = false;
                double mediaImpares = 0;

                // 2. Procesar el número enviado
                if (numeroStr != null && !numeroStr.isBlank()) {
                    try {
                        int numero = Integer.parseInt(numeroStr);

                        // 3. Condición de parada (Número Negativo)
                        if (numero < 0) {
                            if (cantidadImpares > 0) {
                                mediaImpares = (double) sumaImpares / cantidadImpares;
                            }
                            finDelCalculo = true;
                        }
                        // 4. Procesar número válido (Positivo o Cero)
                        else {
                            totalNumeros++;

                            // Comprobar si es Par o Impar
                            if (numero % 2 == 0) {
                                // Es PAR: Buscamos el mayor
                                if (mayorPar == null || numero > mayorPar) {
                                    mayorPar = numero;
                                }
                            } else {
                                // Es IMPAR: Acumulamos para la media
                                sumaImpares += numero;
                                cantidadImpares++;
                            }

                            // Actualizar la sesión
                            session.setAttribute("totalNumeros", totalNumeros);
                            session.setAttribute("sumaImpares", sumaImpares);
                            session.setAttribute("cantidadImpares", cantidadImpares);
                            session.setAttribute("mayorPar", mayorPar);
                        }

                    } catch (NumberFormatException e) {
                        out.println("<div class='alert alert-danger'>Por favor, introduce un número entero válido.</div>");
                    }
                }
            %>

            <%-- =========================================================================
                 VISTA 1: RESULTADOS FINALES (Al introducir un número negativo)
                 ========================================================================= --%>
            <% if (finDelCalculo) { %>
            <div class="text-center">
                <h4 class="text-primary mb-3">Resultados Finales</h4>

                <ul class="list-group mb-4 text-left">
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Total de números introducidos:
                        <span class="badge badge-primary badge-pill font-weight-bold" style="font-size: 14px;"><%= totalNumeros %></span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Media de los números impares:
                        <span class="badge badge-info badge-pill font-weight-bold" style="font-size: 14px;">
                            <%= cantidadImpares > 0 ? String.format("%.2f", mediaImpares) : "No hubo impares" %>
                        </span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        El mayor de los pares:
                        <span class="badge badge-success badge-pill font-weight-bold" style="font-size: 14px;">
                            <%= mayorPar != null ? mayorPar : "No hubo pares" %>
                        </span>
                    </li>
                </ul>

                <%
                    // Limpiamos la sesión al finalizar
                    session.invalidate();
                %>
                <a href="ingresando-numeros.jsp" class="btn btn-dark btn-block font-weight-bold py-2">
                    Calcular otra serie
                </a>
            </div>

            <%-- =========================================================================
                 VISTA 2: FORMULARIO ACTIVO (Pidiendo números)
                 ========================================================================= --%>
            <% } else { %>
            <p class="text-muted text-center mb-4">
                Introduce números uno a uno. <br>
                Introduce un <strong>número negativo</strong> para ver las estadísticas.
            </p>

            <% if (totalNumeros > 0) { %>
            <div class="alert alert-secondary text-center small mb-3">
                Llevas <strong><%= totalNumeros %></strong> número(s) introducido(s).
            </div>
            <% } %>

            <form action="ingresando-numeros.jsp" method="post">
                <div class="form-group">
                    <label class="font-weight-bold">Introduce un número:</label>
                    <input type="number" name="numero" class="form-control form-control-lg text-center"
                           placeholder="Ej: 8" required autofocus>
                </div>
                <button type="submit" class="btn btn-primary btn-block font-weight-bold py-2">
                    Siguiente número
                </button>
            </form>
            <% } %>

        </div>
    </div>
</div>

</body>
</html>