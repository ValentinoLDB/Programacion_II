import java.util.Scanner;
public class ProgramaArba
{
    public static void main(String[]args){
        Scanner in=new Scanner(System.in);
        Vehiculo[] v=new Vehiculo[2];
        int cit,año,n;
        String nombre,apellido,patente,descripcion,rey,nombEmb,tipo;
        double importe,importeADD,eslora,tonelaje,valor;
        for(int i=0;i<v.length;i++){
            System.out.println("Escribe en orden los siguientes datos del propietario,nombre,apellido y CIT ");nombre=in.next();apellido=in.next();cit=in.nextInt();
            Propietario propietario=new Propietario(cit,nombre,apellido);
            System.out.println("Escribe 1 si es un automotor o cualquier otro entero si es una embarcacion");n=in.nextInt();
            System.out.println("Escribe en orden los siguientes datos generales del vehiculo:año de fabricacion e importe de gestion basico a pagar por el impuesto");año=in.nextInt();importe=in.nextDouble();
            if(n==1){
                System.out.println("Escribe en orden los siguientes datos del automotor, patente,importe adicional segun el año de fabricacion y descripcion");patente=in.next();importeADD=in.nextDouble();descripcion=in.next();
                v[i]=new Automotor(patente,importeADD,descripcion,año,importe,propietario);
            }
            else{
                System.out.println("Escribe en orden los siguientes datos de la embarcacion,REY,nombre de embarcacion,tipo,eslora,tonelaje,valor de embarcacion");rey=in.next();nombEmb=in.next();tipo=in.next();eslora=in.nextDouble();tonelaje=in.nextDouble();valor=in.nextDouble();
                v[i]=new Embarcacion(rey,nombEmb,tipo,eslora,tonelaje,valor,año,importe,propietario);
            }
    
        }
        
        for (int y=0;y<v.length;y++){
            System.out.println("el vehiculo y, pagará  $"+ v[y].costos());
        }
    }
}
