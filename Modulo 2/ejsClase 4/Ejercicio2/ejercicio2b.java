package Ejercicio2;
import java.util.Scanner;
public class ejercicio2b
{
    public static void main(String[]args){
       Scanner in= new Scanner(System.in);
       System.out.println("Escribir el nombre");
       String nombre=in.next();
       System.out.println("Escribir el sueldo basico");
       double sueldoB=in.nextDouble();
       System.out.println("Escribir la cantidad de torneos ganados");
       int wins=in.nextInt();
       Entrenador e=new Entrenador(nombre,sueldoB,wins);
       in.close();
   }
}