public class Embarcacion extends Vehiculo
{
    private String rey;
    private String nombEmb;
    private String tipo;
    private double eslora;
    private double tonelaje;
    private double valor;
    
    
    public Embarcacion(String rey,String nombEmb,String tipo,double eslora,double tonelaje,double valor,int año,double importe,Propietario propietario){
        super(año,importe,propietario);
        this.rey=rey;
        this.nombEmb=nombEmb;
        this.tipo=tipo;
        this.eslora=eslora;
        this.tonelaje=tonelaje;
        this.valor=valor;
    }
    
    public Embarcacion(){}
    
    public String getRey(){
        return this.rey;
    }
    public void setRey(String rey){
        this.rey = rey;
    }
    public String getNombEmb(){
        return this.nombEmb;
    }
    public void setNombEmb(String nombEmb){
        this.nombEmb = nombEmb;
    }
    public String getTipo(){
        return this.tipo;
    }
    public void setTipo(String tipo){
        this.tipo = tipo;
    }
    public double getEslora(){
        return this.eslora;
    }
    public void setEslora(double eslora){
        this.eslora = eslora;
    }
    public double getTonelaje(){
        return this.tonelaje;
    }
    public void setTonelaje(double tonelaje){
        this.tonelaje = tonelaje;
    }
    public double getValor(){
        return this.valor;
    }
    public void setValor(double valor){
        this.valor = valor;
    }
    
    public double costos(){
    double x=this.getValor();
    if((x>6000)&&(x<=180000)){return(x*2/100);}
        else if(x>180000){return (x*5/100);}
            else return(x*4/100);   
    }
}