public class Flota
{
    private Micro[] flota;
    private int cantM;
    
    public Flota(){
        flota=new Micro[15];
        cantM=0;
    }
    
    public boolean estalleno(){
        if (cantM==15){
            return true;
        }
        else return false;
    }
    
    public void añadirmicro(Micro m){
        flota[cantM]=m;
        cantM++;
    }
    
    public boolean borrarmicro(String patenteX){
        int n=0;
        while(n<cantM && !(patenteX.equals(flota[n].getPatente()))){
            n++;        
        }
        if(n<cantM){
            for(int j=n;j<cantM;j++){
                flota[j]=flota[j+1];    
            }
            cantM--;
            return true;
        }
        else{return false;}
    }
    
    public Micro buscarmicroxpatente(String patenteX){
        int n=0;
        while((n<cantM)&&!(patenteX.equals(flota[n].getPatente()))){
            n++;        
        }
        if(n<cantM){return flota[n];}
        else return null;
    }
    
    public Micro buscarmicroxdestino(String destinoX){
        int n=0;
        while((n<cantM)&&!(destinoX.equals(flota[n].getDestino()))){
            n++;        
        }
        if(n<cantM){return flota[n];}
        else return null;
    }
}
