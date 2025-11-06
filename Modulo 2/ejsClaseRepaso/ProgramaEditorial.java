import java.util.Scanner;
public class ProgramaEditorial
{ 
    public static void main(String[]args){
        Ejemplar[] v=new Ejemplar[4];
        Scanner in=new Scanner(System.in);
        int k,n,DNI,cantPag,añoPublicacion,cantCaps,numVol,cantArts;
        String nombre,apellido,resumen,titulo,nomRev,codI;
        boolean esdebolsillo;
        System.out.println("En caso de que un ejemplar no haya sido publicado decir que su año de impresion es 0, y en caso de que esta sea una revista, decir que su numero de volumen es 0 tambien");
        for(int i=0;i<v.length;i++){
            System.out.println("Escribir 1 si quiere ingresar un libro o 2 si quiere ingresar una revista");
            n=in.nextInt();
            while ((n!=1)&&(n!=2)){System.out.println("ese numero no era una opcion, intentelo de nuevo");n=in.nextInt();}
            System.out.println("Responsable: escribir en orden:DNI,nombre y apellido: ");
            DNI=in.nextInt();nombre=in.next();apellido=in.next();
            Responsable r=new Responsable(DNI,nombre,apellido);
            System.out.println("General: ");
            System.out.println("codigo ");codI=in.next();
            System.out.println("cantPag ");cantPag=in.nextInt();
            System.out.println("resumen ");resumen=in.next();in.nextLine();
            System.out.println("año publicacion ");añoPublicacion=in.nextInt();
            if(n==1){
                System.out.println("titulo: "); titulo=in.next();in.nextLine();       
                System.out.println("cantidad de caps: ");cantCaps=in.nextInt();
                System.out.println("escribir 1 si es de bolsillo");k=in.nextInt();
                if (k==1){esdebolsillo=true;}else{esdebolsillo=false;}
                v[i]=new Libro(codI,cantPag,resumen, añoPublicacion,r,titulo,cantCaps,esdebolsillo);
            }
            else {
                System.out.println("nombre de la revista: ");nomRev=in.next();
                System.out.println("numero de volumen: ");numVol=in.nextInt();
                System.out.println("cantidad de articulos");cantArts=in.nextInt();
                v[i]=new Revista(codI,cantPag,resumen,añoPublicacion,r,nomRev,numVol,cantArts);
                
            }
        }
        for (int z=0;z<v.length;z++){System.out.println(v[z].toString());}
        for (int z=0;z<v.length;z++){
            if (v[z].getAñoPublicacion()==0){v[z].publicar();}
        }
        for (int z=0;z<v.length;z++){System.out.println(v[z].toString());}
    }
}
