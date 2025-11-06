package Ejercicio1;
import java.util.Scanner;
public class Ejercicio1b
{
    public static void main(String[]args){
        Scanner in=new Scanner(System.in);
        int i=0;
        Triangulo[] Vector=new Triangulo[2];
        System.out.println("escribir el lado 1");
        double lado1=in.nextInt();
        System.out.println("escribir el lado 2");
        double lado2=in.nextInt();
        System.out.println("escribir el lado 3");
        double lado3=in.nextInt();
        System.out.println("escribir el color del relleno");
        String relleno=in.next();
        System.out.println("escribir el color del contorno");
        String contorno=in.next();
        Vector[i]=new Triangulo(lado1,lado2,lado3,relleno,contorno);
        i++;
        Vector[i]=new Triangulo();
        System.out.println("escribir el lado 1");
        lado1=in.nextInt();
        Vector[i].setLado1(lado1);
        System.out.println("escribir el lado 2");
        lado2=in.nextInt();
        Vector[i].setLado2(lado2);
        System.out.println("escribir el lado 3");
        lado3=in.nextInt();
        Vector[i].setLado3(lado3);
        System.out.println("escribir el color del relleno");
        relleno=in.next();
        Vector[i].setRelleno(relleno);
        System.out.println("escribir el color del contorno");
        contorno=in.next();
        Vector[i].setColordeLinea(contorno);
        for(i=0;i<2;i++){
            System.out.println("Triangulo "+(1+i));
            System.out.println(Vector[i].cuentas());
        }
    }
    
}
