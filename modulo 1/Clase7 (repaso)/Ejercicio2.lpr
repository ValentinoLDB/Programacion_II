program Ejercicio2;

uses unit1;

const

  FIN=0;

type

  libro=record
    titulo:String;
    ISBN:integer;
    clasificador_bibliografico:String;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
    dato:libro;
    HI:arbol;
    HD:arbol;
  end;

{-----------------------------------------}

procedure leerlibro(var lib:libro);
begin
       writeln(' titulo: '); readln(lib.titulo);
       writeln(' ISBN: '); readln(lib.ISBN);
       writeln(' clasificador bibliografico: '); readln(lib.clasificador_bibliografico);
end;


procedure insertar(Var a:arbol;lib:libro);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        nue^.dato:=lib;
        nue^.HD:=nil;
        nue^.HI:=nil;
        a:=nue;
     end
     else begin
       if(a^.dato.ISBN>lib.ISBN)then
          insertar(a^.HI,lib)
       else
         if(a^.dato.ISBN<lib.ISBN)then
          insertar(a^.HD,lib)
     end;
  end;

procedure CrearArbol(Var a:arbol);
var
  lib:libro;
begin
     leerlibro(lib);
     while(lib.ISBN<>FIN)do begin
         insertar(a,lib);
         leerlibro(lib);
     end;
end;


{procedure existe(a:arbol;isbnX:integer;var b:boolean);
begin
  if (a=nil) then
    b := false
  else
  begin
    if (isbnX < a^.dato.ISBN) then
      existe(a^.HI,isbnX,b)
    else if (isbnX > a^.dato.ISBN) then
      existe(a^.HD,isbnX,b)
    else
        b:=true;
end;}

function existe(a:arbol;isbnX:integer): boolean;
begin
  if (a=nil) then
    existe := false
  else
  begin
    if (isbnX < a^.dato.ISBN) then
      existe := existe(a^.HI,isbnX)
    else if (isbnX > a^.dato.ISBN) then
      existe := existe(a^.HD,isbnX)
    else
      existe := true;
  end;
end;

procedure cuantasveces(a:arbol;codX:string;var c:integer);
begin
  if(a<>nil)then begin
     cuantasveces(a^.HI,codX,c);
     if(a^.dato.clasificador_bibliografico=codX) then
       c:=c+1;
     cuantasveces(a^.HD,codX,c);
  end;
end;

{procedure aparece(a:arbol; titX:String; var s:boolean);
begin
  if(a<>nil)and(s<>true) then begin
     aparece(a^.HI,titX,s);
     if(a^.dato.titulo=titX)then s:=true;
     aparece(a^.HD,titX,s);
  end;
end;}

{function apareceEnArbol(a: arbol; titX: String): Boolean;
var
  b: Boolean;
begin
  if (b<>true) then begin
  b := false;
  if (a <> nil) then begin
    apareceEnArbol(a^.HI, titX);
    if (a^.dato.titulo = titX) and not(b) then begin
      b := true;
    end;
    apareceEnArbol(a^.HD, titX);
  end;
  end;
  apareceEnArbol := b;
end;}


{------------------------------------------------------}

var
  a:arbol;
  isbnX:integer;
  b1,s:boolean;
  codX,titX:string;
  c:integer;
begin
  a:=nil;
  s:=false;
  crearArbol(a);
  {writeln('escribir el isbn a buscar: '); read(isbnX);
  b1:=existe(a,isbnX);
    if(b1) then writeln('el codigo, ',isbnX,' existe')
    else writeln('el codigo, ',isbnX,' no existe');
  writeln('escribir el clasificador blbliografico a buscar: '); read(codX);
  cuantasveces(a,codX,c);
  writeln('el codigo ',codX,' aparece ',c,' veces');}
  writeln('escribir el titulo a buscar: ');readln(titX);
  while(titX<>'salir') do begin
    aparece(a,titX,s);
    if(s) then writeln('el titulo, ',titX,' aparece')
      else writeln('el titulo, ',titX,' no aparece');
    writeln('escribir el titulo a buscar: ');readln(titX);
    s:=false;
  end;

  writeln('pulsa enter para finalizar');
  readln();
  readln();
end.















