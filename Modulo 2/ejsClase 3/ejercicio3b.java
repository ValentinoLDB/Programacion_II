import java.util.Scanner;
public class ejercicio3b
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
       System.out.println("El sueldo a cobrar de "+ (e.getNombre()) + " por haber ganado "+ (e.getWins()) +" y teniendo un sueldo basico de "+ (e.getSueldo()) + " es " + (e.SueldoACobrar()));  
       in.close();
       
       
   }
    
}
