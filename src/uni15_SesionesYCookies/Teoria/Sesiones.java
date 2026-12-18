package uni15_SesionesYCookies.Teoria;

public class Sesiones {

  public static void main(String[] args) {

    System.out.println("=== SESIONES ===");
    /* En las aplicaciones JSP, las sesiones se utilizan para guardar información en memoria, de tal forma que esa
    información no se pierde si el usuario navega por la aplicación saltando de una página a otra; imagina que visitas
    varias veces la misma página, que saltas a otra, que vuelves de nuevo a la primera; sería muy engorroso estar mandando
    datos constantemente mediante formularios o enlaces entre unas páginas y otras. Mediante las sesiones se puede
    conservar o modificar la información que nos interese independientemente de la/s página/s que se vayan visitando.
    El valor que se almacena en la memoria está disponible mientras no se cierre la sesión.

    Un uso típico de una sesión es el carrito de la compra de una tienda on-line. Podemos visitar todas las páginas que
    queramos de la tienda e ir añadiendo o quitando productos del carrito gracias a que esta información se graba en una
    sesión.

    Principales métodos para el manejo de sesiones en JSP:
    - void setAttribute(String name, Object value)
    - Object getAttribute(String name)
    - void removeAttribute(String name)
    - Enumeration<String> getAttributeNames()
    - long getCreationTime()
    - String getId()
    - boolean isNew()
    - void invalidate()
    - void setMaxInactiveInterval(int interval)






    * */


  }
}
