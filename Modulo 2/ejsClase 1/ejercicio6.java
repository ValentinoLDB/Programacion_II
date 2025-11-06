import java.util.Scanner;
public class ejercicio6
{
    public static void main(String[] args)
  { int[][] tabla= new int[10][10];
    int[] vector= new int[10];  
    int i,j;int x=0;int sum=0;int sum2;boolean b=false;int k=1;int z= 1;
    for(i=0;i<10;i++){
        for(j=0;j<10;j++){
            tabla[i][j]=x;
            x=x+2;
        }
    }
    for(i=0;i<10;i++){
        for(j=0;j<10;j++){
            
            if(tabla[i][j]>9 && tabla[i][j]<99)
            System.out.print(tabla[i][j] + "  |");
            else
            if(tabla[i][j]>99)
            System.out.print(tabla[i][j] + " |");
            else
            System.out.print(tabla[i][j] + "   |");

        }
        System.out.println("");
    }
    for(i=2;i<9;i++){
        for(j=0;j<3;j++){
            sum=sum+tabla[i][j]; 
        }
    }
    System.out.println("la suma de todos los elemento entre los valores dados es: "+ (sum));
    for(j=0;j<10;j++){
        sum2=0;
        for(i=0;i<10;i++){
            sum2=sum2+ tabla[i][j];
        }
        vector[j]=sum2;
    }
    Scanner in=new Scanner(System.in);
    System.out.print("escribir el numero a buscar");
    int a=in.nextInt();
    in.close();
    /*for(i=0;i<10;i++){
        for(j=0;j<10;j++){
            if(tabla[i][j]== a){
                b=true;
                k=i;
                z=j;
            
            }
        }
    }*/
    i=0;
    while(i<10 && !b){
        j=0;
        while(j<10 && !b){
            if(tabla[i][j]== a){
                b=true;
                k=i;
                z=j;
            }
            j++;
        }
        i++;
    }
    if(b==true)
    System.out.print(" se encontro en la fila "+ (k) + " y columna "+ (z));
    else
    System.out.print("No se encontró el elemento");
    }
}
