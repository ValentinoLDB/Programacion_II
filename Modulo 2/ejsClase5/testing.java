import java.util.Scanner;
public class testing
{
    public static void main(String[]args){
        Scanner in= new Scanner(System.in);
        System.out.println("Para el entrenador: ");
        System.out.println("Escribir el nombre");
        String nombre=in.next();
        System.out.println("Escribir el sueldo basico");
        double sueldoB=in.nextDouble();
        System.out.println("Escribir la cantidad de torneos ganados");
        int cantCG=in.nextInt();
        System.out.println("Escribir el DNI");
        int DNI=in.nextInt();
        System.out.println("Escribir la edad");
        int edad=in.nextInt();
        Empleado e=new Entrenador(cantCG,nombre,DNI,edad,sueldoB);
        System.out.println("");
        System.out.println("");
        System.out.println("");
        System.out.println("Para el Jugador: ");
        System.out.println("Escribir el nombre");
        nombre=in.next();
        System.out.println("Escribir el sueldo basico");
        sueldoB=in.nextDouble();
        System.out.println("Escribir el DNI");
        DNI=in.nextInt();
        System.out.println("Escribir la edad");
        edad=in.nextInt();
        System.out.println("Escribir la cantidad de partidos jugados");
        int numPJ=in.nextInt();
        System.out.println("Escribir la cantidad de goles");
        int numGA=in.nextInt();
        Empleado j=new Jugador(numPJ,numGA,nombre,DNI,edad,sueldoB);
        in.close();
        System.out.println(j.toString());
        System.out.println(e.toString());
    }
}
