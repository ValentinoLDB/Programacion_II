public class Nafta extends Surtidor
{
    public double litros;
    
    public Nafta(int numero,double importe,Playero playero,double litros){
        super(numero,importe,playero);
        this.litros=litros;
    }
    
    public Nafta(){}
    
    public double getLitros(){
        return this.litros;
    }
    public void setLitros(double litros){
        this.litros = litros;
    }
    
    public double impuestos(){
        return ((double)2*this.getLitros()/100);
    }
    
    public String toString(){
        String aux3=super.toString();
        double aux4=(super.getImporte()-this.impuestos());
        String aux=(aux3+" con ganancias de "+aux4+" litros "+this.litros); 
        return aux;
    }
}