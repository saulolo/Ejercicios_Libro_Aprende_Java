package uni14_ControlDeExcepciones.Teoria;

import java.util.Scanner;

public class MetodoConThrows {

  public static void main(String[] args) {

    System.out.println("=== DECLARACIÓN DE UN MÉTODO CON THROWS ===");
    /* Hemos visto en el apartado anterior cómo lanzar una excepción desde una función/ métod con throw. Es muy
    recomendable indicar de forma explícita en la cabecera que existe esa posibilidad, es decir, que el métod en
    cuestión puede provocar una excepción. Se trata de una declaración de intenciones, algo parecido al @Override.
    Si el IDE que estemos utilizando detecta que un métod tiene throws en su cabecera y, sin embargo, no hemos
    gestionado bien la posibilidad de provocar una excepción, nos avisará con el correspondiente mensaje de error.*/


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

  private static int reparteManzanas(int manzanas, int personas) throws ArithmeticException {

    try {
      return manzanas / personas;

    } catch (ArithmeticException e) {
      System.out.println("El número de personas vale cero");
      throw e;
    }
  }

}
