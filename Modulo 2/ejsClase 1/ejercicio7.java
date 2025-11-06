import java.util.Scanner;
public class ejercicio7
{   
    public static void main(String[] args){
        Scanner in=new Scanner(System.in);
        int[] vectorcontador=new int[5];
        int n;int max=-1;int opmax=-1;
        for(int i=0;i<5;i++){vectorcontador[i]=0;}
        System.out.println("escribir 0 para cobro de cheque");
        System.out.println("escribir 1 para deposito/extraccion en cuenta");
        System.out.println("escribir 2 para pago de impuestos o servicios");
        System.out.println("escribir 3 para cobro de jubilacion");
        System.out.println("escribir 4 para cobro de planes");
        do{ n=in.nextInt();
            switch(n){
                case 0:vectorcontador[n]++;break;
                case 1:vectorcontador[n]++;break;
                case 2:vectorcontador[n]++;break;
                case 3:vectorcontador[n]++;break;
                case 4:vectorcontador[n]++;break;
                default:System.out.println("el numero marcado no era una opcion");break;    
            }
        }while(n!=999);
        in.close();
        for (int j=0;j<vectorcontador.length;j++){
            if(vectorcontador[j]>max){max=vectorcontador[j];opmax=j;}
            System.out.println("la cantidad de personas atendidas para la operacion "+ j +" es "+vectorcontador[j]);
        }
        System.out.println("la operacion que mas personas atendidas tuvo fue la operacion: "+opmax);
    }
}
