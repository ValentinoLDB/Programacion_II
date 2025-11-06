import java.util.Scanner;

public class Principal
{
    public static void main(String[]args){
        Scanner in= new Scanner(System.in);
        Editorial e=new Editorial("monalisa",7);
        
        Autor a=new Autor(444,"fran","guti","argentino");
        Libro l=new Literatura("cuento",true,"aa","ee",5,1000,"25/9/2021",a);    
        e.añadir(l);
        
        a=new Autor(454,"franco","gutis","argentino");
        l=new Literatura("poemario",true,"aa","ee",5,1000,"25/9/2021",a);    
        e.añadir(l);
        
        a=new Autor(454,"francesco","virgolini","italiano");
        l=new Literatura("novela",true,"aa","ee",5,1000,"25/9/2021",a);    
        e.añadir(l);
        
        a=new Autor(444,"francis","gutiereez","argentino");
        l=new Divulgativo("biografia","aa","ee",5, 1000,"25/9/2021",a);    
        e.añadir(l);
        
        a=new Autor(444,"marco","polo","frances");
        l=new Divulgativo("divulgacion cientifica","aa","ee",5, 1000,"25/9/2021",a);    
        e.añadir(l);
        
        System.out.println("sin aplicar descuentos ");
        System.out.println(e.toString());
        for (int i=0;i<0;i++){
            System.out.println(e.imprimirlibros());
        }
        
        e.actualizar();
        
        System.out.println("aplicando descuentos ");
        System.out.println(e.toString());
        for (int i=0;i<0;i++){
            System.out.println(e.imprimirlibros());
        }
        
            
        }
    
    }
    
