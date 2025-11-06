program Ejercicio1bien;

Uses
     sysutils;
Type
     str10= string[10];
     jugador = record
              dni: longint;
	          nombreApellido: string;
	          posicion: str10;
              puntaje: integer;
     end;

     lista = ^nodoLista;
     nodoLista = record
               dato: jugador;
               sig: lista;
     end;

     partido= record
               estadio: string;
               equipoLocal: string;
               equipoVisitante: string;
               fecha: str10;
               jugadores: lista;
     end;

     listaPartidos = ^nodoPartido;
     nodoPartido = record
               dato: partido;
               sig: listaPartidos;
     end;
{------------------------------------------------}
     partido2= record
               puntaje: integer;
               fecha: str10;
     end;

     jugador2 = record
              dni: longint;
	      nombreApellido: string;
	      posicion: str10;
     end;

     lista2=^nodolista2;
     nodolista2=record
               dato:partido2;
               sig:lista2;
     end;
     arbol=^nodoArbol;
     nodoArbol=record
               dato:jugador2;
               listaint:lista2;
               HI:arbol;
               HD:arbol;
     end;

      listaNivel = ^nodoN;
      nodoN = record
            info: arbol;
            sig: listaNivel;
      end;


procedure cargarFecha(var s: str10);

var
  dia, mes: integer;
begin
  dia := random(30)+1;
  mes := random(12)+1;
  if(mes = 2) and (dia > 28)then
	dia := 31;
  if((mes = 4) or (mes = 6) or (mes =9) or (mes = 11)) and (dia = 31)then
	dia := 30;
  s := Concat('2022/',IntToStr(mes),'/',IntToStr(dia));
end;

Procedure agregar(var l: listaPartidos; p: partido);

var
   aux: listaPartidos;
begin
     new(aux);
     aux^.dato := p;
     aux^.sig := l;
     l:= aux;
end;

Procedure agregarJugador(var l: lista; j: jugador);

var
   aux: lista;
begin
     new(aux);
     aux^.dato := j;
     aux^.sig := l;
     l:= aux;
end;

procedure cargarJugadores(var l: lista);

var
   j: jugador;
   cant, i, pos: integer;
begin
     cant := random(10)+22;
     for i:=1 to cant do
     begin
          with(j) do begin
              dni := random(36000000)+20000000;
	      nombreApellido:= Concat('Jugador-', IntToStr(dni));
	      pos:= random(4)+1;
              case pos of
                1: posicion:= 'arquero';
                2: posicion:= 'defensa';
                3: posicion:= 'mediocampo';
                4: posicion:= 'delantero';
              end;
              puntaje:= random(10)+1;
          end;
          agregarJugador(l, j);
     end;
end;

procedure crearLista(var l: listaPartidos);
var
   p: partido;
   cant, i: integer;
begin
     cant := random(10);
     for i:=1 to cant do
     begin
          with(p) do begin
               estadio:= Concat('Estadio-', IntToStr(random (500)+1));
               equipoLocal:= Concat('Equipo-', IntToStr(random (200)+1));
               equipoVisitante:= Concat('Equipo-', IntToStr(random (200)+1));
               cargarFecha(fecha);
               jugadores:= nil;
               cargarJugadores(jugadores);
          end;
          agregar(l, p);
     end;
end;



procedure imprimirJugador(j: jugador);
begin
     with (j) do begin
          writeln('Jugador: ', nombreApellido, ' con dni ',dni, ' en posicion: ', posicion, ' y puntaje: ', puntaje);
     end;
end;

procedure imprimirJugadores(l: lista);
begin
     while (l <> nil) do begin
          imprimirJugador(l^.dato);
          l:= l^.sig;
     end;
end;

procedure imprimir(p: partido);
begin
     with (p) do begin
          writeln('');
          writeln('Partido en el ', estadio, ' entre ',equipoLocal, ' y ', equipoVisitante, ' jugado el: ', fecha, ' por los siguientes jugadores: ');
          imprimirJugadores(jugadores);
     end;
end;

procedure imprimirLista(l: listaPartidos);
begin
     while (l <> nil) do begin
          imprimir(l^.dato);
          l:= l^.sig;
     end;
end;

{-------------------------------------------------}
procedure agregarAtrass(var l:lista2; f:str10; ju:jugador);
var
   act,nue:lista2;
begin
     new(nue);
     nue^.dato.fecha:= f ;
     nue^.dato.puntaje:=ju.puntaje;
     nue^.sig:=nil;
     if (l<>nil) then begin
       act:=l;
       while(act^.sig<>nil)do begin
            act:=act^.sig;
            end;
       act^.sig:=nue;
       end
       else
       l:=nue;
end;

procedure datos(var jj:jugador2;j:jugador);
begin
     jj.dni:=j.dni;
     jj.nombreApellido:=j.nombreApellido;
     jj.posicion:=j.posicion;
end;

procedure insertar(Var a:arbol;f:str10;jug:jugador);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        datos(nue^.dato,jug);
        nue^.HD:=nil;
        nue^.HI:=nil;
        new(nue^.listaint);
        nue^.listaint:=nil;
        agregarAtrass(nue^.listaint,f,jug);
        a:=nue;
     end
     else begin
       if(a^.dato.DNI>jug.DNI)then
          insertar(a^.HI,f,jug)
       else
         if(a^.dato.DNI<jug.DNI)then
          insertar(a^.HD,f,jug)
       else
         agregarAtrass(a^.listaint,f,jug);
     end;
  end;

procedure CrearArbol(Var a:arbol;l:listaPartidos);
var
 aux:lista;
   begin
        while(l<>nil)do begin
             aux:=l^.dato.jugadores;
             while(aux<>nil)do begin
                insertar(a,l^.dato.fecha,aux^.dato);
                aux:=aux^.sig;
             end;
           l:=l^.sig;
        end;
   end;

procedure imprimirdatosjugador(jg:jugador2);
begin

  Write(jg.DNI, ' ');
  Write(jg.nombreApellido, ' | ');
  Write(jg.Posicion, ' ');
end;

function puntaje(l:lista2):integer;
var
 cont:integer;
 aux:lista2;
begin
  cont:=0;
  aux:=l;
     while(aux<>nil)do begin
       cont:=cont + aux^.dato.puntaje;
       aux:=aux^.sig;
     end;
     puntaje:=cont;
end;

procedure imprimirlistaint(l:lista2);
var
   aux:lista2;
begin
   aux:=l;
   while aux<>nil do begin
     writeln('');
     writeln('puntaje de la fecha ',aux^.dato.puntaje);
     writeln(aux^.dato.fecha);
     aux:=aux^.sig;
   end;
end;

procedure enOrdenDescendente(a:Arbol);
begin
  if (a<>nil) then
  begin
    enOrdenDescendente(a^.hd);
    writeln('');
    imprimirdatosjugador(a^.dato);
    imprimirlistaint(a^.listaint);
    writeln('| El puntaje total acumulado es: ', puntaje(a^.listaint));
    enOrdenDescendente(a^.hi);
  end;
end;

procedure imprimirJugadoresEnRango(a:arbol;inf:integer;sup:integer;var cont:integer);
begin
  if (a <> nil) then
    if (a^.dato.DNI >= inf) then
      if (a^.dato.DNI <= sup) then begin
        imprimirJugadoresEnRango(a^.hi, inf, sup,cont);
        cont:=cont+1;
        imprimirJugadoresEnRango(a^.hd, inf, sup,cont);
      end
      else
        imprimirJugadoresEnRango(a^.hi, inf, sup,cont)
    else
      imprimirJugadoresEnRango(a^.hd, inf, sup,cont);
end;

procedure buscarPosicion(a:arbol; pos:String; var cont2:integer);
begin
  if (a <> nil) then begin
    buscarPosicion(a^.hi,pos,cont2);
    if (a^.dato.posicion=pos) then
      cont2 := cont2 + 1;
    buscarPosicion(a^.hd,pos,cont2);
    end;
end;

function ContarElementos (l: listaNivel): integer;
  var c: integer;
begin
 c:= 0;
 While (l <> nil) do begin
   c:= c+1;
   l:= l^.sig;
 End;
 contarElementos := c;
end;

Procedure AgregarAtras (var l, ult: listaNivel; a:arbol);
 var nue:listaNivel;

 begin
 new (nue);
 nue^.info := a;
 nue^.sig := nil;
 if l= nil then l:= nue
           else ult^.sig:= nue;
 ult:= nue;
 end;

Procedure imprimirpornivel(a: arbol);
var
   l, aux, ult: listaNivel;
   nivel, cant, i: integer;
begin
   l:= nil;
   if(a <> nil)then begin
                 nivel:= 0;
                 agregarAtras (l,ult,a);
                 while (l<> nil) do begin
                    nivel := nivel + 1;
                    cant:= contarElementos(l);
                    write ('Nivel ', nivel, ': ');
                    for i:= 1 to cant do begin
                      write (l^.info^.dato.DNI, ' Nombre: ', l^.info^.dato.nombreApellido, ' Posicion: ', l^.info^.dato.posicion, ' | ' );
                      if (l^.info^.HI <> nil) then agregarAtras (l,ult,l^.info^.HI);
                      if (l^.info^.HD <> nil) then agregarAtras (l,ult,l^.info^.HD);
                      aux:= l;
                      l:= l^.sig;
                      dispose (aux);
                     end;
                     writeln;
                 end;
               end;
end;

var
   l: listaPartidos;
   a:arbol;
   pos:String;
   cont,cont2:integer;
begin
     Randomize;

     l:= nil;
     a:=nil;

     crearLista(l); {carga automática de la estructura disponible}
     writeln ('Lista generada: ');
     imprimirLista(l);

     {Completar el programa}
     cont:=0;cont2:=0;
     CrearArbol(a,l);
     enOrdenDescendente(a);
     imprimirJugadoresEnRango(a,30000000,40000000,cont);
     writeln('la cantidad de jugadores con dni entre 30.000.000 y 40.000.000 es',cont);
     writeln('escribir la posicion a buscar ');readln(pos);
     buscarPosicion(a,pos,cont2);
     writeln('la cantidad de ',pos,'s que hay es',cont2);
     writeln('Fin del programa');
     readln;
end.

