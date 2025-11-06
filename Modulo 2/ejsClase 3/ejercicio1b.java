import java.util.Scanner;
public class ejercicio1b
{
     public static void main(String[] args)
  {
    Scanner in= new Scanner(System.in);
       System.out.println("escribir el lado 1");
       double lado1=in.nextInt();
       System.out.println("escribir el lado 2");
       double lado2=in.nextInt();
       System.out.println("escribir el lado 3");
       double lado3=in.nextInt();
       System.out.println("escribir el color del relleno");
       String relleno=in.next();
       System.out.println("escribir el color del contorno");
       String contorno=in.next();
       Triangulo T= new Triangulo(lado1,lado2,lado3,relleno,contorno);
       in.close();
       System.out.print("El perimetro del triangulo es: "+(T.calcularPerimetro()));
       System.out.print("El area del triangulo es: "+(T.calcularArea()));
  }
    
}

