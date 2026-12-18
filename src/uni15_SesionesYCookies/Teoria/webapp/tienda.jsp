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
    <style>
        .producto-img { width: 80px; height: 80px; object-fit: contain; }
        .carrito-img { width: 45px; height: 45px; object-fit: contain; }
    </style>
    <title>Tienda Online</title>
</head>
<body class="bg-light">

<%-- === INGRESANDO NÚMEROS === --%>
<%-- 15.3.4. Crea una tienda on-line sencilla con un catálogo de productos y un carrito de la compra. Un catálogo de cuatro o
cinco productos será suficiente. De cada producto se debe conocer al menos el nombre, el precio y una imagen.
Todos los productos deben tener una imagen que los identifique. Al lado de cada producto del catálogo deberá aparecer un
botón Comprar que permita añadirlo al carrito. Si el usuario hace clic en el botón Comprar de un producto que ya estaba
en el carrito, se deberá incrementar el número de unidades de dicho producto. Para cada producto que aparece en el carrito,
habrá un botón Eliminar por si el usuario se arrepiente y quiere quitar un producto concreto del carrito de la compra.
A continuación se muestra una captura de pantalla de una posible solución. --%>

<%
    request.setCharacterEncoding("UTF-8");

    // 1. Inicializar el catálogo fijo de 4 o 5 productos
    List<Articulo> catalogo = new ArrayList<>();
    catalogo.add(new Articulo("p1", "Ratón Gaming RGB", 24.99, "img/raton.png"));
    catalogo.add(new Articulo("p2", "Teclado Mecánico", 45.50, "img/teclado.png"));
    catalogo.add(new Articulo("p3", "Monitor 24 Pulgadas", 129.99, "img/monitor.png"));
    catalogo.add(new Articulo("p4", "Auriculares Inalámbricos", 59.90, "img/auriculares.png"));

    // 2. Gestionar la sesión del Carrito
    Carrito carrito = (Carrito) session.getAttribute("carrito");
    if (carrito == null) {
        carrito = new Carrito();
        session.setAttribute("carrito", carrito);
    }

    // 3. Recoger acciones (Comprar o Eliminar)
    String accion = request.getParameter("accion");
    String codigoProd = request.getParameter("codigo");

    if (accion != null && codigoProd != null) {
        if ("comprar".equals(accion)) {
            // Buscamos el artículo en el catálogo y lo añadimos al carrito
            for (Articulo a : catalogo) {
                if (a.getCodigo().equals(codigoProd)) {
                    carrito.agregarArticulo(new Articulo(a.getCodigo(), a.getNombre(), a.getPrecio(), a.getImagen()));
                    break;
                }
            }
        } else if ("eliminar".equals(accion)) {
            carrito.eliminarArticulo(codigoProd);
        }
        // Redirigir para limpiar los parámetros de la URL (Evita reenvíos duplicados al recargar)
        response.sendRedirect("tienda.jsp");
        return;
    }
%>


<!-- Barra Superior -->
<nav class="navbar navbar-dark bg-dark shadow-sm">
    <div class="container">
        <span class="navbar-brand mb-0 h1 font-weight-bold">
            <i class="fas fa-store text-warning mr-2"></i> Mi Tienda Online JSP
        </span>
    </div>
</nav>

<div class="container mt-4 mb-5">
    <div class="row">

        <!-- ========================================================= -->
        <!-- COLUMNA IZQUIERDA: CATÁLOGO DE PRODUCTOS                  -->
        <!-- ========================================================= -->
        <div class="col-md-7">
            <div class="card shadow-sm border-0 mb-4">
                <div class="card-header bg-primary text-white font-weight-bold">
                    <i class="fas fa-box-open mr-1"></i> Catálogo de Productos
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="thead-light">
                        <tr>
                            <th>Imagen</th>
                            <th>Producto</th>
                            <th>Precio</th>
                            <th class="text-center">Acción</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% for (Articulo prod : catalogo) { %>
                        <tr>
                            <td class="align-middle text-center">
                                <img src="<%= prod.getImagen() %>" alt="<%= prod.getNombre() %>" class="producto-img border rounded p-1 bg-white">
                            </td>
                            <td class="align-middle font-weight-bold"><%= prod.getNombre() %></td>
                            <td class="align-middle text-success font-weight-bold"><%= String.format("%.2f", prod.getPrecio()) %> €</td>
                            <td class="align-middle text-center">
                                <form action="tienda.jsp" method="get">
                                    <input type="hidden" name="accion" value="comprar">
                                    <input type="hidden" name="codigo" value="<%= prod.getCodigo() %>">
                                    <button type="submit" class="btn btn-success btn-sm font-weight-bold px-3">
                                        <i class="fas fa-cart-plus mr-1"></i> Comprar
                                    </button>
                                </form>
                            </td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- ========================================================= -->
        <!-- COLUMNA DERECHA: CARRITO DE LA COMPRA                     -->
        <!-- ========================================================= -->
        <div class="col-md-5">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-secondary text-white font-weight-bold">
                    <i class="fas fa-shopping-cart mr-1"></i> Carrito de la Compra
                </div>
                <div class="card-body p-0">
                    <% if (carrito.getItems().isEmpty()) { %>
                    <div class="text-center text-muted p-4">
                        <i class="fas fa-shopping-basket fa-3x mb-2 text-black-50"></i>
                        <p class="mb-0">Tu carrito está vacío.</p>
                    </div>
                    <% } else { %>
                    <table class="table table-sm mb-0">
                        <thead class="thead-light">
                        <tr class="small">
                            <th>Item</th>
                            <th class="text-center">Cant.</th>
                            <th class="text-right">Subtotal</th>
                            <th class="text-center">Quitar</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% for (Articulo item : carrito.getItems()) {
                            double subtotal = item.getPrecio() * item.getCantidad();
                        %>
                        <tr>
                            <td class="align-middle">
                                <div class="d-flex align-items-center">
                                    <img src="<%= item.getImagen() %>" class="carrito-img border rounded mr-2 bg-white p-1">
                                    <div>
                                        <span class="font-weight-bold d-block" style="font-size: 13px;"><%= item.getNombre() %></span>
                                        <small class="text-muted"><%= String.format("%.2f", item.getPrecio()) %> €</small>
                                    </div>
                                </div>
                            </td>
                            <td class="align-middle text-center font-weight-bold"><%= item.getCantidad() %></td>
                            <td class="align-middle text-right text-success font-weight-bold"><%= String.format("%.2f", subtotal) %> €</td>
                            <td class="align-middle text-center">
                                <form action="tienda.jsp" method="get">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="codigo" value="<%= item.getCodigo() %>">
                                    <button type="submit" class="btn btn-outline-danger btn-sm py-0 px-2" title="Eliminar producto">
                                        <i class="fas fa-trash-alt"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>

                    <!-- Total y Botón de Pagar -->
                    <div class="card-footer bg-white text-right">
                        <h5 class="font-weight-bold text-dark mb-3">
                            Total: <span class="text-success"><%= String.format("%.2f", carrito.getTotal()) %> €</span>
                        </h5>
                        <button class="btn btn-primary btn-block font-weight-bold" onclick="alert('¡Compra realizada con éxito! Gracias por tu pedido.');">
                            <i class="fas fa-credit-card mr-1"></i> Tramitar Pedido
                        </button>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>

    </div>
</div>

</body>
</html>