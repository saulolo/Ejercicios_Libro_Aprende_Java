package uni15_SesionesYCookies.Teoria.clases;


import java.util.ArrayList;
import java.util.List;

public class Carrito {
  private List<Articulo> items;

  public Carrito() {
    this.items = new ArrayList<>();
  }

  public List<Articulo> getItems() {
    return items;
  }

  // Añadir producto o incrementar cantidad si ya existe
  public void agregarArticulo(Articulo nuevoArticulo) {
    for (Articulo item : items) {
      if (item.getCodigo().equals(nuevoArticulo.getCodigo())) {
        item.incrementarCantidad();
        return;
      }
    }
    items.add(nuevoArticulo);
  }

  // Eliminar un producto del carrito por su código
  public void eliminarArticulo(String codigo) {
    items.removeIf(item -> item.getCodigo().equals(codigo));
  }

  // Calcular el precio total del carrito
  public double getTotal() {
    double total = 0;
    for (Articulo item : items) {
      total += item.getPrecio() * item.getCantidad();
    }
    return total;
  }
}
