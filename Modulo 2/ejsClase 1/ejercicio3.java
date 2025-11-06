import java.util.Scanner;
public class ejercicio3
{
    public static void main(String[] args)
  {  
      Scanner in=new Scanner(System.in);
      System.out.print("escribir el numero a factorear");
      int n=in.nextInt();
      int fact=1;
      for(int i=1;i<=n;i++){
          fact=i*fact;
    
        }
        System.out.print("El factorial de : "+ (n) + " es: "+ (fact));
        
    }
}