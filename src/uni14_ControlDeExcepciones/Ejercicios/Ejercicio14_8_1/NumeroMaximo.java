package uni14_ControlDeExcepciones.Ejercicios.Ejercicio14_8_1;

import java.util.InputMismatchException;
import java.util.Scanner;

/**
 * Realiza un programa que pida 6 números por teclado y nos diga cuál es el máximo. Si el usuario introduce un dato
 * erróneo (algo que no sea un número entero) el programa debe indicarlo y debe pedir de nuevo el número.
 * @author Saulolo
 */
public class NumeroMaximo {

  public static void main(String[] args) {

    Scanner scanner = new Scanner(System.in);

    int numero;
    int maximo = 0;

    System.out.println("Por favor, ingresa 6 números:");

    for (int i = 1; i <= 6; i++) {

      boolean numeroValido = false;

      while (!numeroValido) {
        try {
          System.out.print("Ingresa el número " + i + ": ");
          numero = scanner.nextInt();
          if (i == 1) {
            maximo = numero;
          } else if (numero > maximo) {
            maximo = numero;
          }
          numeroValido = true;


        } catch (InputMismatchException e) {
          System.out.println("Error: Solo se aceptan valores numéricos enteros. Inténtalo de nuevo.");
          scanner.next();
        }
      }
    }

    System.out.println("\nEl número mayor de los 6 ingresados es: " + maximo);
    scanner.close();
  }
}
