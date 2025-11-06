Program listas;
Type
  Lista= ^Nodo;
  Nodo= Record
           Datos: integer;
           Sig: Lista;
        End;
Procedure AgregarAdelante (var L:lista; num:integer);
Var nue:Lista;
  Begin
    New(nue);
    nue^.datos:=num;
    nue^.sig:=L;
    L:=nue;
  End;


Procedure Imprimir (pri:lista);
Begin
   while (pri <> NIL) do begin
     write (pri^.datos, ' ');
     pri:= pri^.sig
  end;
  writeln;
end;

procedure minimo(pri:lista;var min:integer);
Begin
  if(pri<>nil)then begin
    if(pri^.datos<min)then
      min:=pri^.datos;
  pri:=pri^.sig;
  minimo(pri,min);
end;
end;

procedure imprimirR(pri:lista);
begin
  if(pri<>nil)then begin
  write(pri^.datos, ' ');
  pri:=pri^.sig;
  imprimirR(pri);
  end;
end;
Var
 L: Lista;
 n,m: integer;

begin
 L:=nil;
 m:=99999;
 randomize;
 n := random (100);
 While (n<>0) do Begin
   AgregarAdelante (L, n);
   n := random (100);
 End;
 writeln ('Lista generada: ');
 imprimir (L);
 writeln('');
 writeln('');
 imprimirR(L);
 writeln('');
 minimo(L,m);
 writeln('el minimo es: ',m);
 readln
end.
