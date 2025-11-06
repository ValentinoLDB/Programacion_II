public class Micro
{
    private String patente;
    private String destino;
    private String horasalida;
    private boolean[] asientos;
    private int cantocup;

    public Micro(String patente,String destino,String horasalida){
        asientos=new boolean[20];
        for(int i=0;i<asientos.length;i++){asientos[i]=false;}
        this.cantocup=0;
        this.patente=patente;
        this.destino=destino;
        this.horasalida=horasalida;
    }
    public String getPatente(){
        return this.patente;
    }
    public void setPatente(String patente){
        this.patente = patente;
    }
    public String getDestino(){
        return this.destino;
    }
    public void setDestino(String destino){
        this.destino = destino;
    }
    public String getHorasalida(){
        return this.horasalida;
    }
    public void setHorasalida(String horasalida){
        this.horasalida = horasalida;
    }
    public int devolvercantocup(){
        return this.cantocup; //esto es basicamente un get, pero bueno
    }
    public boolean estalleno(){
        if (cantocup==asientos.length){return true;}
        else{return false;}
    }
    public boolean esvalido(int AsientoX){
        if((AsientoX<asientos.length)&&(AsientoX>=0)){return true;}
        else {return false;}
    }
    public boolean devolverestado(int AsientoX){
        return asientos[AsientoX];
    }
    public void ocuparasiento(int AsientoX){
        asientos[AsientoX]=true;
        this.cantocup++;
    }
    public void liberarasiento(int AsientoX){
        asientos[AsientoX]=false;
        this.cantocup--;
    }
    public int primerasientolibre(){
        int i=0;
        while((i<asientos.length)&&(asientos[i]==true)){
            i++;
        }
        return i;
    }
}