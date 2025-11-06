import java.util.Scanner;
public class ejercicio4b{
    public static void main(String[]args){
        Scanner in=new Scanner(System.in);
        Flota flota=new Flota();
        System.out.println("escribir la patente");
        String patente=in.next();
        System.out.println("escribir el destino");
        String destino=in.next();in.nextLine();
        System.out.println("escribir la hora de salida");
        String horasalida=in.next();
        while((!(patente.equals("ZZZ000")))&&(!(flota.estalleno()))){
            Micro micro=new Micro(patente,destino,horasalida);
            flota.añadirmicro(micro);
            System.out.println("escribir la patente");
            patente=in.next();
            System.out.println("escribir el destino");
            destino=in.next();
            in.nextLine();
            System.out.println("escribir la hora de salida");
            horasalida=in.next();   
        }
        System.out.println("Escriba la patente a eliminar");
        String patenteX=in.next();
        
        if(flota.borrarmicro(patenteX)){System.out.println("Borrado con exito");}
        else{System.out.println("No se pudo borrar");}
        System.out.println("Escriba un destino");
        String destinoX=in.next();
        in.nextLine();
        if(flota.buscarmicroxdestino(destinoX)!=null){
            System.out.println(flota.buscarmicroxdestino(destinoX).getPatente());
            System.out.println(flota.buscarmicroxdestino(destinoX).getHorasalida());   
        }
        else
        System.out.println("el destino era null");
    }
}        
    
        
    
    

