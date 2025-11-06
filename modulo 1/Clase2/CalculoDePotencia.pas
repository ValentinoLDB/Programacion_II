program CalculoDePotencia;

Function potencia1 (x,n: integer): real;
begin
  if(n>0)then begin
  potencia1 := x * potencia1(x,n-1);
  end else
      potencia1 :=1;
  end;


{PROGRAMA PRINCIPAL}
var
   n, x: integer;

begin
     write ('Ingrese base: ');
     Readln (n);
     write ('Ingrese exponente: ');
     Readln (x);
     write('resultado ', potencia1(n,x):2:2);
     readln;
end.
