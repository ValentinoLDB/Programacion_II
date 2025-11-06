Program Ejercicio3;
Uses
     sysutils;
Type
     pedido= record
	      codSeg: integer;
	      fechaYhora: string;
	      dni: integer;
              codArea: integer;
          domicilio: string;
          tel: string;
     end;

     listaPedidos = ^nodoLista;
     nodoLista = record
               dato: pedido;
               sig: listaPedidos;
     end;

{---------------------------------------------------}

   lista=^nodolista2;
   nodolista2=record
             dato:integer;
             sig:lista;
   end;

   arbol=^nodoArbol;
   nodoArbol=record
             dato:integer;
             contador:integer;
             listaint:lista;
             HI:arbol;
             HD:arbol;
   end;



procedure agregarLista(var pri:listaPedidos; p:pedido);
var
  nuevo, anterior, actual: listaPedidos;
begin
    new (nuevo);
    nuevo^.dato:= p;
    nuevo^.sig := nil;
    if (pri = nil) then
         pri := nuevo
    else
    begin
         actual := pri;
         anterior := pri;
         while (actual<>nil) and (actual^.dato.dni < nuevo^.dato.dni) do begin
              anterior := actual;
              actual:= actual^.sig;
         end;
         if (anterior = actual) then
              pri := nuevo
         else
              anterior^.sig := nuevo;
         nuevo^.sig := actual;
    end;
end;


function cargarFecha(): string;{Genera una FECHA aleatoria}
var
  dia, mes, hora, seg: integer;
  s: string;
begin
  dia := random(30)+1;
  mes := random(12)+1;
  s := Concat(IntToStr(dia),'/',IntToStr(mes),'/2020 - ');
  hora := random(24);
  seg := random(60);
  if(hora < 10)then
	s := Concat(s, '0', IntToStr(hora))
  else
	s:= Concat(s, IntToStr(hora));
  if(seg < 10)then
	s := Concat(s, ':0', IntToStr(seg))
  else
	s:= Concat(s,':', IntToStr(seg));
  cargarFecha:= s;
end;

procedure crearLista(var l: listaPedidos);
var
   cant, cod: integer;
   p: pedido;
begin
     cant:= random(10); {genera hasta 100 elementos}
     cod:= 1;
     while (cant <> 0) do Begin
          p.codSeg:= cod;  {codigo de seguimiento}
          p.fechaYhora := cargarFecha();
          p.dni := random(60000000);  {dni}
          p.codArea := (random(4000)); {codigo de área}
          p.domicilio:= Concat('Domicilio', IntToStr(cod)); {domicilio}
          p.tel:= IntToStr(random(999999)+4000000); {telefono}
          agregarLista(l, p);
          cant:= cant-1;
          cod := cod+1;
     end;
end;

procedure imprimirPedido(p:pedido);
begin
    with(p)do
         writeln('El pedido ',codSeg, ' del cliente ', dni, ' sera atendido en la fecha ', fechaYhora, ' en el codigo de area ', codArea, ' y domicilio ', domicilio, ' con tel. de contacto ', tel);
end;

procedure imprimirLista(l:listaPedidos);
begin
    while(l<>nil)do
    begin
         imprimirPedido(l^.dato);
         l:=l^.sig;
    end;
end;
{--------------------------------------------}

procedure agregarAlFinal(var l:lista; dato:integer);
var
  act,nue:lista;
begin
     new(nue);
     nue^.dato:=dato;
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

procedure insertar(Var a:arbol;dato:pedido);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        nue^.dato:= dato.codArea;
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.contador:=1;
        nue^.listaint:=nil;
        agregaralfinal(nue^.listaint,dato.dni);
        a:=nue;
     end
     else begin
       if(a^.dato>dato.codArea)then
          insertar(a^.HI,dato)
       else
         if(a^.dato<dato.codArea)then
          insertar(a^.HD,dato)
       else
         agregarAlFinal(a^.listaint,dato.DNI);
         a^.contador:=a^.contador+1;
     end;
  end;
procedure CrearArbol(Var a:arbol;l:listaPedidos);
   begin
        while(l<>nil)do begin
           insertar(a,l^.dato);
           l:=l^.sig;
        end;
   end;


procedure imprimirlistaaaaaa(l:lista);
begin
   while(l<>nil)do begin
      writeln('DNI ',l^.dato);
      l:=l^.sig;
   end;
end;

procedure enorden(a:arbol);
begin
   if(a<>nil)then begin
     enorden(a^.HI);
     writeln('');
     writeln('codigo de area ',a^.dato);
     imprimirlistaaaaaa(a^.listaint);
     writeln('total de pedidos ',a^.contador);
     writeln('');
     enorden(a^.HD);

   end;
end;

var
   l_inicial: listaPedidos;
   a:arbol;
begin
     Randomize;
     {Se crea la estructura inicial}
     l_inicial:= nil;
     crearLista(l_inicial);
     writeln ('Lista: ');
     imprimirLista(l_inicial);

     {Completar el programa}
     a:=nil;
     creararbol(a,l_inicial);
     enorden(a);
     writeln('Fin del programa');
     readln;
end.
