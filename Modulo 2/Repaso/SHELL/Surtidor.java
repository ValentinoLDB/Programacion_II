public abstract class Surtidor
{
    private int numero;
    private double importe;
    private Playero playero;
    
    public Surtidor(int numero,double importe,Playero playero){
        this.numero=numero;
        this.importe=importe;
        this.playero=playero;
    }
    
    public Surtidor(){}

    public int getNumero(){
        return this.numero;
    }
    public void setNumero(int numero){
        this.numero = numero;
    }
    public double getImporte(){
        return this.importe;
    }
    public void setImporte(double importe){
        this.importe = importe;
    }
    public Playero getPlayero(){
        return this.playero;
    }
    public void setPlayero(Playero playero){
        this.playero = playero;
    }
    
    public abstract double impuestos();
    
    public String toString(){
        String aux2=this.playero.toString();
        String aux=(" numero de surtidor "+numero+" importe "+importe+" Playero "+aux2);
        return aux;
    }
    
    
    
}