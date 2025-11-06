package ejercicio4;
import java.util.Scanner;
public class ejer4b
{
   public static void main(String[]args){
       final int constant = 3;
       Scanner in= new Scanner(System.in);
       Futbolista[] f= new Futbolista[constant];
       int i=0;
       System.out.println("ingrese su edad");
        int edad= in.nextInt(); 
       while((edad != 0)&&(i<(constant))){
        
        System.out.println("ingrese su DNI");
        int dni = in.nextInt();
        System.out.println("ingrese su nombre");
        String nombre= in.next();
        System.out.println("ingrese la cantidad de goles hechos");
        int cantgol=in.nextInt();
        System.out.println("ingrese la cantidad de partidos jugados");
        int partjug=in.nextInt();
        
        f[i]=new Futbolista(nombre,dni,edad,partjug,cantgol);
        i++;
        System.out.println("ingrese su edad");
        edad= in.nextInt();
    }
       in.close();
       System.out.print("la cantidad de jugadores con mas de 100 partidos es: "+ mas100(f,i));
       
    }
   public static int mas100(Futbolista f[],int i){
       int k=0;
       for (int j=0;j<i;j++){
           if(((f[j].getPartidosJugados())>100))
               k++;
       }
       return k;
   }
    
}