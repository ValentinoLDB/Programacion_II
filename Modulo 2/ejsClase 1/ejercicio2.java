import java.util.Scanner; 
public class ejercicio2
{
    public static void main(String[] args)
  {   int cantA=0,cantP=0;  
      Scanner in=new Scanner(System.in);
      System.out.println("escribir la patente");
      int pat= in.nextInt();
      while(pat!=0){
          if(pat%2==0){
             cantA++;cantP++;
             System.out.println("Tiene Permitido el paso");
            }
          else{
            System.out.println("No tiene permitido el paso");
            cantA++;
            }
          System.out.println("escribir la patente");  
          pat= in.nextInt();
        }
      in.close();
      System.out.println("el porcentaje de autos que pasaron fueron: "+((double)cantP*1.00/cantA*100));
    
    }
}