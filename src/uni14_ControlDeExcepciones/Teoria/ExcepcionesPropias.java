package uni14_ControlDeExcepciones.Teoria;

import java.util.Scanner;

public class ExcepcionesPropias {

  public static void main(String[] args) {

    System.out.println("=== EXCEPCIONES PROPIAS ===");
    /* Java nos permite crear excepciones propias, hechas a medida. Para ello, no hay más que utilizar una de las
    características más importantes de la programación orientada a objetos: la herencia. Crear una nueva excepción será
    tan sencillo como implementar una subclase de Exception.
    * */

    //Tenemos un programa que pinta por pantalla una pirámide, tras haber pedido la altura a un usuario. En principio,
    // el contenido del main sería el que se muestra a continuación.

    Scanner scanner = new Scanner(System.in);
    System.out.print("Introduzca la altura de la pirámide (un número entre 1 y 10): ");
    int altura = scanner.nextInt();

    try {
      pintaPiramide(altura);
    } catch (ExcepcionAlturaFueraDeRango e) {
      System.out.println("No se ha podido pintar la pirámide.");
    }
  }

  private static void pintaPiramide(int altura) throws ExcepcionAlturaFueraDeRango {
    int planta = 1;
    int longitudDeLinea = 1;
    int espacios = altura - 1;

    if ((altura < 1) || (altura > 10)) {
      throw new ExcepcionAlturaFueraDeRango();
    }

    while (planta <= altura) {
      // inserta espacios
      for (int i = 1; i <= espacios; i++) {
        System.out.print(" ");
      }
      // pinta la línea
      for (int i = 1; i <= longitudDeLinea; i++) {
        System.out.print("*");
      }

      System.out.println();
      planta++;
      espacios--;
      longitudDeLinea += 2;
    }
  }
}
