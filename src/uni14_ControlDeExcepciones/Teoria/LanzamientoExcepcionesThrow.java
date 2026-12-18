package uni14_ControlDeExcepciones.Teoria;

import java.util.Scanner;

public class LanzamientoExcepcionesThrow {

  public static void main(String[] args) {


    System.out.println("=== LANZAMIENTO DE EXCEPCIONES CON THROW ===");
    /* La orden throw permite lanzar de forma explícita una excepción. Por ejemplo, la sentencia throw new
    ArithmeticException() crea de forma artificial una excepción igual que si existiera una línea como
    System.out.println(1 / 0);.
    Hay que tener en cuenta que throw solo puede lanzar excepciones que pertenezcan a la clase Throwable.
    Como throw permite lanzar de forma explícita una excepción, nos servirá para lanzar excepciones propias.
    También es útil cuando se recoge la excepción en un métod y luego, esa misma excepción se vuelve a lanzar para que
    la recoja, a su vez, otro métod y luego otro y así sucesivamente hasta llegar al main.
    * */

    //Ej:
    System.out.println("Inicio");
    //throw  new ArithmeticException();

    //Ej:
/*
    Scanner scanner = new Scanner(System.in);
    System.out.print("Número de manzanas: ");
    int cantidadManzanas = scanner.nextInt();
    System.out.print("Número de personas: ");
    int cantidadPersonas = scanner.nextInt();

    System.out.println("A cada persona le corresponden " + reparteManzanas(cantidadManzanas, cantidadPersonas) + " manzanas.");
*/


    System.out.println(" ==================================================================================== ");
    //El mismo ejecicio anterior pero con con control de excepciones


    Scanner scanner = new Scanner(System.in);
    System.out.print("Número de manzanas: ");
    int cantidadManzanas = scanner.nextInt();
    System.out.print("Número de personas: ");
    int cantidadPersonas = scanner.nextInt();

    try {
      System.out.println("A cada persona le corresponden " + reparteManzanas(cantidadManzanas, cantidadPersonas) + " manzanas.");

    } catch (ArithmeticException e) {
      System.out.println("Los datos introducidos no son correctos.");
    }
  }

  private static int reparteManzanas(int manzanas, int personas) {

    try {
      return manzanas / personas;

    } catch (ArithmeticException e) {
      System.out.println("El número de personas vale cero");
      throw e;
    }
  }
}








