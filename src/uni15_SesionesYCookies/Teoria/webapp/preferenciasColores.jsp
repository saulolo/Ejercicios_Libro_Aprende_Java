<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");

    // =========================================================================
    // 1. LÓGICA DE GUARDADO (Si se envió el formulario)
    // =========================================================================
    String nuevoFondo = request.getParameter("fondo");
    String nuevoTexto = request.getParameter("texto");

    if (nuevoFondo != null && nuevoTexto != null) {
        Cookie cookieFondo = new Cookie("color_fondo", nuevoFondo);
        cookieFondo.setMaxAge(60 * 60 * 24 * 365); // 1 año
        cookieFondo.setPath("/");
        response.addCookie(cookieFondo);

        Cookie cookieTexto = new Cookie("color_texto", nuevoTexto);
        cookieTexto.setMaxAge(60 * 60 * 24 * 365); // 1 año
        cookieTexto.setPath("/");
        response.addCookie(cookieTexto);

        response.sendRedirect("preferenciasColores.jsp");
        return;
    }

    // =========================================================================
    // 2. LÓGICA DE LECTURA (Declaramos y leemos las cookies ANTES de pintar el HTML)
    // =========================================================================
    String colorFondo = "#ffffff"; // Blanco por defecto
    String colorTexto = "#333333"; // Gris oscuro por defecto

    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("color_fondo".equals(c.getName())) {
                colorFondo = c.getValue();
            } else if ("color_texto".equals(c.getName())) {
                colorTexto = c.getValue();
            }
        }
    }
%>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <!-- Bootstrap 4 y FontAwesome -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <title>Preferencias de Colores</title>

    <style>
        /* Ahora sí, las variables ya existen arriba y se aplican sin error */
        body {
            background-color: <%= colorFondo %> !important;
            color: <%= colorTexto %> !important;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: background-color 0.3s, color 0.3s;
        }

        .card-personalizada {
            background-color: rgba(255, 255, 255, 0.90);
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
        }
    </style>
</head>
<body class="d-flex justify-content-center align-items-center vh-100">

<%-- === PREFERENCIAS DE COLORES CON COOKIES === --%>
<%-- 15.4.2. Escribe un programa que guarde en una cookie el color de fondo (propiedad background-color) de una página y
el color de la fuente (propiedad color). Esta página debe tener únicamente algo de texto y un formulario para cambiar los
colores. Cuando el usuario cierre el navegador y posteriormente lo vuelva a abrir, deberían aparecer los colores que se
eligieron la última vez. --%>

<div class="card card-personalizada p-4" style="width: 420px;">
    <h3 class="text-center font-weight-bold mb-3" style="color: #333 !important;">
        <i class="fas fa-palette mr-2"></i>Mis Preferencias
    </h3>

    <p class="text-center mb-4" style="color: #555 !important;">
        Esta página recuerda el color de fondo y de fuente que elijas, incluso si cierras el navegador por completo.
    </p>

    <!-- Formulario para seleccionar colores -->
    <form action="preferenciasColores.jsp" method="post">

        <div class="form-group row align-items-center">
            <label class="col-sm-6 font-weight-bold" style="color: #333 !important;">Color de fondo:</label>
            <div class="col-sm-6">
                <input type="color" name="fondo" value="<%= colorFondo %>" class="form-control form-control-file border-0 bg-transparent" style="cursor: pointer; height: 38px;">
            </div>
        </div>

        <div class="form-group row align-items-center mb-4">
            <label class="col-sm-6 font-weight-bold" style="color: #333 !important;">Color de la fuente:</label>
            <div class="col-sm-6">
                <input type="color" name="texto" value="<%= colorTexto %>" class="form-control form-control-file border-0 bg-transparent" style="cursor: pointer; height: 38px;">
            </div>
        </div>

        <button type="submit" class="btn btn-dark btn-block font-weight-bold py-2">
            <i class="fas fa-save mr-1"></i> Guardar preferencias
        </button>
    </form>
</div>

</body>
</html>