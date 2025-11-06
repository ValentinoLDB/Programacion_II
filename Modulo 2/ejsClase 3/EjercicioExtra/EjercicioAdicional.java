package EjercicioExtra;
import java.util.ArrayList;
import java.util.Scanner;
public class EjercicioAdicional
{
    public static void main(String[]args){
    Scanner in= new Scanner(System.in);
    ArrayList<Producto> listaProd= new ArrayList<Producto>();
    System.out.println("//Presionar 1 para añadir un nuevo producto//");
    System.out.println("//Presionar 2 para mostrar la lista completa//");
    System.out.println("//Presionar 3 para salir del menu//");
    int n;
    do{
    n=in.nextInt();    
    switch (n){
        case 1:AñadirALista(listaProd,in);break;
        case 2:ImprimirLista(listaProd);break;
        case 3:System.out.print("/Proceso Finalizado/");break;
        default:System.out.print("/El numero no era una opcion/");break;
    }
    }while(n!=3);
    in.close();
    }
    public static void AñadirALista(ArrayList<Producto> listaProd,Scanner in){
        System.out.println("escribir el nombre del producto");
        String nombreP= in.next();
        System.out.println("escribir una breve descripcion");
        String descripcion= in.next();
        in.nextLine();
        System.out.println("escribir la marca");
        String marca= in.next();
        System.out.println("escribir el codigo del producto");
        int codP=in.nextInt();
        System.out.println("escribir el stock del producto");
        int stock=in.nextInt();
        listaProd.add(new Producto(codP,nombreP,descripcion,marca,stock));
        System.out.println("Producto añadido correctamente");
    }
    public static void ImprimirLista(ArrayList<Producto> listaProd){
        for(int i=0;i <listaProd.size();i++){
            Producto p=listaProd.get(i);
            System.out.println(p.toString());    
        }
        System.out.println("Fin de la lista");
    }
}