package Ejercicio1;
public class Triangulo
{
    private double lado1;
    private double lado2;
    private double lado3;
    private String colorRelleno;
    private String colordeLinea;
    
    public Triangulo(double Lado1,double Lado2,double Lado3, String ColorRelleno, String ColordeLinea){
        this.lado1=Lado1;
        this.lado2=Lado2;
        this.lado3=Lado3;
        this.colorRelleno=ColorRelleno;
        this.colordeLinea=ColordeLinea;
    }
    
    public Triangulo(){}

    public double getLado1(){
        return this.lado1;
    }
    public double getLado2(){
        return this.lado2;
    }
    public double getLado3(){
        return this.lado3;
    }
    public String getcolorRelleno(){
        return this.colorRelleno;
    }
    public String getColordeLinea(){
        return this.colordeLinea;
    }
    public void setLado1(double Lado1){
        this.lado1=Lado1;
    }
    public void setLado2(double Lado2){
        this.lado2=Lado2;
    }
    public void setLado3(double Lado3){
        this.lado3=Lado3;
    }
    public void setRelleno(String Relleno){
        this.colorRelleno=Relleno;
    }
    public void setColordeLinea(String colordeLinea){
        this.colordeLinea=colordeLinea;
    }
    
    public double calcularPerimetro(){
    return lado1 + lado2 + lado3;    
    }
    
    public double calcularArea(){
        double s= ((lado1 + lado2 + lado3)/2);
        double j= (s*(s-lado1)*(s-lado2)*(s-lado3));
        return Math.sqrt(j);
          
    }
    
    public String cuentas(){
        String aux=("el perimetro del triangulo es: "+this.calcularPerimetro()+" y el area es "+this.calcularArea());
        return aux;
    }

}