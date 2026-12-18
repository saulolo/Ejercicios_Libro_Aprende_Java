package uni14_ControlDeExcepciones.Teoria;

import java.util.InputMismatchException;
import java.util.Scanner;

public class TiposExcepciones {

  public static void main(String[] args) {


    System.out.println("=== CONTROL DE VARIOS TIPOS DE EXCPECIONES ==");
    /* La clase Exception hace referencia a una excepción genérica. Existen muchas subclases de ella como DataFormatException,
    IOException, IndexOutOfBoundsException, etc. Mediante la utilización de varios catch con diferentes subclases de
    Exception se pueden discriminar distintas excepciones.
    * */


    /* Ejercicio: Utilizaremos como ejemplo un programa que pide el número total de asteriscos y el número de líneas que
    se quieren pintar. Por ejemplo, si el usuario dice que quiere pintar 10 asteriscos y 3 líneas, el programa pintará
    dos líneas de 4 asteriscos más una línea de 2 asteriscos.*/

    Scanner scanner = new Scanner(System.in);

    System.out.println("== Este programa pinta varias líneas de asteriscos. ==");

    System.out.print("Introduzca un número total de asteriscos: ");
    int asteriscos = scanner.nextInt();

    System.out.print("Introduzca el número de líneas que quiere pintar: ");
    int lineas= scanner.nextInt();

    int longitud = (asteriscos % lineas) == 0 ? asteriscos / lineas : (int)Math.ceil((double)asteriscos / lineas);

    int cuentaAsteriscos = 0;

    try {

      for (int i = 1; i <= lineas; i++) {
        System.out.print("Línea " + i + ": ");
        for (int j = 0; (j < longitud) && (cuentaAsteriscos++ < asteriscos); j++) {
          System.out.print("*");
        }
        System.out.println();
      }
    } catch (InputMismatchException e) {
      System.err.println("Los datos introducidos no son correctos.");
      System.err.println("Se deben introducir números enteros.");

    } catch (ArithmeticException e) {
      System.err.println("ERROR: El número de líneas no puede ser 0." + e.getMessage() );
    }

    scanner.close();

  }

}
