
import java.util.Scanner;
public class Ej05Jugadores
{    
    public static void main(String[] args)
    {
        final int constant =15;
        Scanner in=new Scanner(System.in);
        double[] VectorAlturas= new double[constant];
        double prom=0; double A; int cant=0;
        for(int i=0;i<constant;i++){
            System.out.println("escrbir la altura del jugador "+(i+1));
            A=in.nextDouble();
            prom=prom + A;
            VectorAlturas[i]=A;
        }
        in.close();
        prom=prom/constant;
        for(int i=0;i<constant;i++){
            if(VectorAlturas[i]>prom)
            cant++; 
        }
        System.out.println("el promedio de altura es: "+ prom + " y la cantidad de jugadores que lo superan es:"+ cant);
       
    }
}