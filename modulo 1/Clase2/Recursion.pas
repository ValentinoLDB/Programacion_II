program Recursion;


var
  num, maximo: integer;

procedure digitoMaximo(n: integer;var max: integer);
var
  dig: integer;
begin
  dig:= n mod 10;
  if ( dig > max ) then
    max:= dig;
  n:= n div 10;          //Se acerca gracias a esta linea. Disminuyendo n
  if (n <> 0) then       //Caso Base
    digitoMaximo(n, max);
  writeln ('max: ', max);
end;

{function digitoMaximo2(n: integer):integer;
var
  dig: integer;
  aux:integer
begin
  aux:=0
  dig:= n mod 10;
  if ( dig > aux ) then
    aux:= dig;
  n:= n div 10;          //Se acerca gracias a esta linea. Disminuyendo n
  if (n <> 0) then begin      //Caso Base
    digitoMaximo(n);
    if
  end;
  writeln ('max: ', max);
end;         }

function maxdigit(n,max:integer):integer;
var
  dig:integer;
  begin
    if(n=0) then begin
      maxdigit:=max;
    end
    else begin
      dig:=n mod 10;
      if(dig>max)then
        max:=dig;
      n:=n div 10;
      maxdigit:=maxdigit(n,max);
    end;
  end;

Begin
  maximo := -1;
  writeln( 'Ingrese un entero no negativo:');
  readln (num);
  //digitoMaximo (num, maximo);
  writeln ( 'El digito maximo del numero ', num, ' es: ', maxdigit(num,maximo));
  readln;
End.

