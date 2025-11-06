Program Encomiendas;
Type

   encomienda = record
                  codigo: integer;
                  peso: integer;
                end;

  // Lista de encomiendas
  lista = ^nodoL;
  nodoL = record
    dato: encomienda;
    sig: lista;
  end;

  arbolCod = ^nodoCod;
  nodoCod = record
    codigo:integer;
    sig:arbolCod;
  end;

  arbol = ^nodoArbol;
  nodoArbol = record
    dato: integer;
    listaint: arbolCod;
    hi: arbol;
    hd: arbol;
  end;



{-----------------------------------------------------------------------------
AgregarAdelante - Agrega una encomienda adelante en l}
procedure agregarAdelante(var l: Lista; enc: encomienda);
var
  aux: lista;
begin
  new(aux);
  aux^.dato := enc;
  aux^.sig := l;
  l:= aux;
end;


{-----------------------------------------------------------------------------
CREARLISTA - Genera una lista con datos de las encomiendas }
procedure crearLista(var l: Lista);
var
  e: encomienda;
  i: integer;
begin
 l:= nil;
 for i:= 1 to 20 do begin
   e.codigo := i;
   e.peso:= random (10);
   while (e.peso = 0) do e.peso:= random (10);
   agregarAdelante(L, e);
 End;
end;


{-----------------------------------------------------------------------------
IMPRIMIRLISTA - Muestra en pantalla la lista l }
procedure imprimirLista(l: Lista);
begin
 While (l <> nil) do begin
   writeln('Codigo: ', l^.dato.codigo, '  Peso: ', l^.dato.peso);
   l:= l^.sig;
 End;
end;

procedure imprimirListaCodigos(l: arbolCod);
begin
 While (l <> nil) do begin
   writeln('Codigo: ', l^.codigo);
   l:= l^.sig;
 End;
end;

procedure agregarAlFinal(var l:arbolCod; dato:integer);
var
  act,nue:arbolCod;
begin
     new(nue);
     nue^.codigo:=dato;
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

procedure insertar(Var a:arbol;dato:encomienda);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        nue^.dato:=dato.peso;
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.listaint:=nil;
        agregarAlFinal(nue^.listaint,dato.codigo);
        a:=nue;
     end
     else begin
       if(a^.dato>dato.peso)then
          insertar(a^.HI,dato)
       else
         if(a^.dato<dato.peso)then
          insertar(a^.HD,dato)
       else
         agregarAlFinal(a^.listaint,dato.codigo);

     end;
  end;

procedure CrearArbol(Var a:arbol;l:lista);
   begin
        while(l<>nil)do begin
           insertar(a,l^.dato);
           l:=l^.sig;
        end;
   end;

Procedure enOrden( a: arbol );
begin
  if ( a <> nil ) then begin
    enOrden (a^.HI);
    writeln('peso: ',a^.dato);
    imprimirListaCodigos(a^.listaint);
    enOrden (a^.HD);
  end;
end;


Var

 l: lista;a:arbol;

begin
 Randomize;
 a:=nil;
 crearLista(l);
 writeln ('Lista de encomiendas generada: ');
 imprimirLista(l);
 CrearArbol(a,l);
 enOrden(a);

 readln;
end.
