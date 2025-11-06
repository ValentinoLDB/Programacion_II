import java.util.Scanner;
public class ejercicio1
{
     public static void main(String[] args)
  {
    Scanner in=new Scanner(System.in);
    System.out.print("ingrese lado A ");
    double a=in.nextDouble();
    System.out.print("ingrese lado B ");
    double b=in.nextDouble();
    System.out.print("ingrese lado C ");
    double c=in.nextDouble();
    in.close();
    if((a < b + c) && (b < a + c) && (c < a + b))
    System.out.print(a+b+c);
    else
    System.out.print("No eran validos los lados"); 
  }
    
}
