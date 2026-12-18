package uni15_SesionesYCookies.Teoria.clases;

public class Articulo {
  private String codigo;
  private String nombre;
  private double precio;
  private String imagen;
  private int cantidad; // Número de unidades en el carrito

  public Articulo(String codigo, String nombre, double precio, String imagen) {
    this.codigo = codigo;
    this.nombre = nombre;
    this.precio = precio;
    this.imagen = imagen;
    this.cantidad = 1; // Por defecto se añade 1 unidad
  }

  public String getCodigo() {
    return codigo;
  }

  public String getNombre() {
    return nombre;
  }

  public double getPrecio() {
    return precio;
  }

  public String getImagen() {
    return imagen;
  }

  public int getCantidad() {
    return cantidad;
  }

  public void setCantidad(int cantidad) {
    this.cantidad = cantidad;
  }

  public void incrementarCantidad() {
    this.cantidad++;
  }

  public void decrementarCantidad() {
    this.cantidad--;
  }
}