<%@ page import="uni15_SesionesYCookies.Teoria.clases.Articulo" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="uni15_SesionesYCookies.Teoria.clases.Carrito" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <!-- Bootstrap 4 y FontAwesome -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <title>Reconociendo Idiomas</title>
</head>
<body class="bg-light">

<%-- === IDIOMAS === --%>
<%-- 15.4.1. Realiza una aplicación que permita elegir el idioma y guarde la opción elegida en una cookie. Simplemente
se mostrará el título de la página y un párrafo en el idioma seleccionado. Cuando el usuario cierre el navegador y
posteriormente lo vuelva a abrir, debería estar en el idioma que se eligió la última vez. --%>

<%
    request.setCharacterEncoding("UTF-8");

    // 1. Comprobar si el usuario acaba de enviar el formulario para cambiar de idioma
    String nuevoIdioma = request.getParameter("idioma");

    if (nuevoIdioma != null && !nuevoIdioma.isBlank()) {
        // Creamos la Cookie de idioma
        Cookie cookieIdioma = new Cookie("preferencia_idioma", nuevoIdioma);

        // Configuramos la caducidad a 1 año (31536000 segundos) para que sobreviva al cierre del navegador
        cookieIdioma.setMaxAge(60 * 60 * 24 * 365);
        cookieIdioma.setPath("/"); // Accesible en toda la app

        // Guardamos la cookie en el navegador del cliente
        response.addCookie(cookieIdioma);

        // Redirigimos para limpiar la URL (Buena práctica POST-REDIRECT-GET)
        response.sendRedirect("indexIdioma.jsp");
        return;
    }

    // 2. Leer la Cookie existente en el navegador
    String idiomaActual = "es"; // Idioma por defecto (Español)
    Cookie[] cookies = request.getCookies();

    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("preferencia_idioma".equals(c.getName())) {
                idiomaActual = c.getValue();
                break;
            }
        }
    }

    // 3. Textos traducidos según el idioma actual (Diccionario simple)
    String titulo = "";
    String parrafo = "";
    String textoBotonEs = "Español";
    String textoBotonEn = "English";
    String textoBotonFr = "Français";
    String labelSelector = "";

    if ("en".equals(idiomaActual)) {
        titulo = "Welcome to our website!";
        parrafo = "This paragraph is displayed in English because it is your saved language preference. Even if you close your browser, the page will remember your choice.";
        labelSelector = "Select your language:";
    } else if ("fr".equals(idiomaActual)) {
        titulo = "Bienvenue sur notre site web !";
        parrafo = "Ce paragraphe est affiché en français car c'est votre préférence de langue enregistrée. Même si vous fermez votre navigateur, la page se souviendra de votre choix.";
        labelSelector = "Choisissez votre langue :";
    } else { // Español por defecto
        titulo = "¡Bienvenido a nuestra página web!";
        parrafo = "Este párrafo se muestra en Español porque es tu preferencia de idioma guardada. Aunque cierres el navegador, apagues el ordenador y vuelvas a entrar mañana, la página recordará tu elección gracias a las cookies.";
        labelSelector = "Selecciona tu idioma:";
    }
%>


<div class="container mt-5" style="max-width: 600px;">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-primary text-white text-center font-weight-bold">
            <h5><i class="fas fa-globe mr-2"></i> Selector de Idioma con Cookies</h5>
        </div>
        <div class="card-body p-4 text-center">

            <!-- Título y Párrafo dinámicos -->
            <h1 class="display-5 font-weight-bold text-dark mb-4"><%= titulo %></h1>
            <p class="lead text-secondary"><%= parrafo %></p>

            <hr class="my-4">

            <!-- Selector de Idioma (Botones de opción) -->
            <form action="indexIdioma.jsp" method="get" class="form-inline justify-content-center">
                <label class="font-weight-bold mr-3"><%= labelSelector %></label>

                <div class="btn-group" role="group">
                    <button type="submit" name="idioma" value="es" class="btn <%= "es".equals(idiomaActual) ? "btn-success" : "btn-outline-secondary" %>">
                        🇪🇸 Español
                    </button>
                    <button type="submit" name="idioma" value="en" class="btn <%= "en".equals(idiomaActual) ? "btn-success" : "btn-outline-secondary" %>">
                        🇬🇧 English
                    </button>
                    <button type="submit" name="idioma" value="fr" class="btn <%= "fr".equals(idiomaActual) ? "btn-success" : "btn-outline-secondary" %>">
                        🇫🇷 Français
                    </button>
                </div>
            </form>

            <div class="mt-4 text-muted small">
                Idioma actual guardado en Cookie: <span class="badge badge-info p-1"><%= idiomaActual.toUpperCase() %></span>
            </div>

        </div>
    </div>
</div>

</body>
</html>