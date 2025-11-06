public class Gasoil extends Surtidor
{
   private String[] patentes;
   private int dimL;
   private final int dimF=20;
   
   public Gasoil(int numero,double importe,Playero playero){
       super(numero,importe,playero);
       patentes=new String[dimF];
       this.dimL=0;
   }
   
   public Gasoil(){
       patentes=new String[dimF];
       this.dimL=0;    
   }
   
   public boolean estalleno(){
        if (dimL==dimF){
            return true;
        }
        else return false;
    }
    
   public void añadirpatente(String p){
        patentes[dimL]=p;
        dimL++;
    }
    
   public int getDimL(){
       return this.dimL;
   }
   
   public double impuestos(){
       int x=this.getDimL();
       double y=super.getImporte();
       if((x>5)&&(x<=15)){return (y*5/100);}
            else if(x>15){return (y*(1.5)/100);}
               else return (y*5/100);
   }
   
   public String todasLasPatentes(){
       String aux="";
       for(int i=0;i<dimL;i++){
           aux=aux+this.patentes[i];    
       }
       return aux;
   }
   
   public String toString(){
       String aux2=this.todasLasPatentes();
       String aux3=super.toString();
       double aux4=(super.getImporte()-this.impuestos());
       String aux=(aux3+"con ganancias de "+aux4+" todas las patentes: "+aux2);
       return aux;
   }
}
