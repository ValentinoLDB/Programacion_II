program EmpresaMicros;
uses
    crt;
const
  fin='Fin';
type
  destinos=record
    nombre:string;
    distancia:real;
    cantPV:integer;
   end;
   arbol=^nodoarbol;
   nodoarbol=record
     dato:destinos;
     HI:arbol;
     HD:arbol;
   end;




procedure leerdestino(var destino:destinos);
begin
  with (destino) do begin
    writeln('leer el nombre del destino ');readln(nombre);
    writeln('leer la distancia al destino ');readln(distancia);
    writeln('leer la cantidad de pasajes vendidos al destino ');readln(cantPV);
  end;
end;

procedure insertar(var a:arbol;dato:destinos);
var
 nue:arbol;
begin
   if(a=nil)then begin
      new(nue);
      nue^.dato:=dato;
      nue^.HD:=nil;
      nue^.HI:=nil;
      a:=nue;
   end
   else begin
     if(a^.dato.nombre>dato.nombre)then
        insertar(a^.HI,dato)
     else
       if(a^.dato.nombre<dato.nombre)then
        insertar(a^.HD,dato);
   end;
end;

procedure cargarArbol(var a:arbol);
var
 destino:destinos;
begin
  leerdestino(destino);
  while(destino.nombre<>fin) do begin
    insertar(a,destino);
    leerdestino(destino);
  end;
end;

procedure cargarDestino(var a:arbol);
var
 destino:destinos;
begin
  leerdestino(destino);
  insertar(a,destino);
end;

procedure mostrarinformacion(dato:destinos);
begin
   writeln('Nombre del destino: ', dato.nombre, '  ');
   writeln('distancia recorrida en kilometros: ', dato.distancia:2:2, '  ');
   writeln('cantidad de pasajes vendidos para dicho destino: ', dato.cantPV, '  ');

end;

procedure imprimirDestinos (a:arbol);
begin
  if (a<>nil) then begin
    imprimirDestinos(a^.HI);
    mostrarinformacion(a^.dato);
    imprimirDestinos(a^.HD);
  end;
end;

procedure buscarDestinoeimprimir(a:arbol;X:String;var b:boolean);
begin
  if (a=nil) then
    b := false //el arbol es vacio o el destino no existe
  else
  begin
    if (X < a^.dato.nombre) then
      buscarDestinoeimprimir(a^.HI, X, b)
    else if (X > a^.dato.nombre) then
      buscarDestinoeimprimir(a^.HD, X, b)
  else
  begin
      b:=true;
      mostrarinformacion(a^.dato);
  end;
  end;
end;

procedure buscarDestino(a:arbol);
var
  b:boolean;
  x:string;
begin
  writeln('escribir el destino a buscar');
  readln(x);
  buscarDestinoeimprimir(a,x,b);
  if not(b)then writeln('el destino no existia');
end;

procedure buscarmin(a:arbol;var min:real;var destinomin:string);
    begin
       if (a<>nil) then begin
        buscarmin(a^.HI,min,destinomin);
        if(a^.dato.distancia<min) then begin
           min:=a^.dato.distancia;
           destinomin:=a^.dato.nombre;
        end;
        buscarmin(a^.HD,min,destinomin);
      end;
    end;

procedure buscarDestinoCercano(a:arbol);
var
  min:real;
  destinomin:string;
begin
  min:=99999;
  destinomin:='';
  buscarmin(a,min,destinomin);
  writeln(' el destino mas cercano es: ',destinomin);
end;

procedure buscarysumar(var a:arbol;X:String;var b:boolean;sum:integer);
var
  aux:arbol;
begin
  if (a=nil) then
    b := false //el arbol es vacio o el destino no existe
  else
  begin
    if (X < a^.dato.nombre) then
      buscarysumar(a^.HI, X, b, sum)
    else if (X > a^.dato.nombre) then
      buscarysumar(a^.HD, X, b, sum)
  else
  begin
      b:=true;
      a^.dato.cantPV:=a^.dato.cantPV+sum;
  end;
  end;
end;

procedure sumarpasajes(var a:arbol);
var
  b:boolean;
  sum:integer;
  x:string;
begin
  writeln('escribir el destino al que se le quiere añadir y luego escribir la cantidad de pasajes que se le quiere añadir');
  readln(x);
  readln(sum);
  buscarysumar(a,x,b,sum);
  if(b)then writeln('hecho')else writeln('el destino no existia');
end;

var
a:arbol;opcion:char;
begin
     a:=nil;
     writeln('carga por primera vez del arbol, escribir fin para finalizar');
     cargararbol(a);
  repeat
    clrscr; {limpia la pantalla}
    writeln('MENU DESTINOS');
    writeln('---------------------------');
    writeln('1 - Cargar un destino');
    writeln('2 - Imprimir destinos');
    writeln('3 - Buscar un destino');
    writeln('4 - Buscar el destino más cercano');
    writeln('5 - Sumar pasajes a un destino');
    writeln('0 - Salir');
    writeln;
    write('Ingrese una opción: ');
    opcion := Readkey;
    case opcion of
      '1': cargarDestino(a);
      '2': imprimirDestinos(a);
      '3': buscarDestino(a);
      '4': buscarDestinoCercano(a);
      '5': sumarPasajes(a);
      '0': writeln('Saliendo del programa...');
      else writeln('Opción inválida');
    end;
    writeln;
    writeln('Presione una tecla para continuar...');
    Readkey;
  until opcion = '0';
end.

