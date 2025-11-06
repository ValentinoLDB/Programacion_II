import java.util.Scanner;
public class ejercicio8
{
    public static void main(String[] args)
    {
        Scanner in=new Scanner(System.in);
        int[][] cliente = new int [5][4];
        int i;
        int j;
        double prom;
        for (i=0;i<5;i++){
            for (j=0;j<4;j++){
                System.out.println("Cliente " + i + " Aspecto " + j + " Valoracion: ");
                cliente[i][j]=in.nextInt();
            }            
        }
        for (j=0;j<4;j++){
            System.out.print("Aspecto: " + j + " Promedio: ");
            prom=0;
            for (i=0;i<5;i++){
                prom = prom + cliente [i][j];
            }
            prom = prom/5;
            System.out.println(prom);
        }
    }
}
