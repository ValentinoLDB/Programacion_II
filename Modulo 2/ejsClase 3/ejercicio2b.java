import java.util.Scanner;
public class ejercicio2b
{public static void main (String[]args){
       Scanner in= new Scanner(System.in);
       Balanza bal=new Balanza();
       bal.iniciarCompra();
       System.out.println("escribir el peso en kg: ");
       double pkg=in.nextDouble();
       System.out.println("escribir el precio en kg: ");
       double prkg=in.nextDouble();
       while(pkg!=0){
           bal.registrarProducto(pkg,prkg);
           System.out.println("escribir el peso en kg: ");
           pkg=in.nextDouble();
           System.out.println("escribir el precio en kg: ");
           prkg=in.nextDouble();
        }
        in.close();
        System.out.println(bal.devolverResumenDeCompra());
    }
}