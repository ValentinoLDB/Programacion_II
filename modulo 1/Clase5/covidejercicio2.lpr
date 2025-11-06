program covidejercicio2;

type
  paciente=record
      DNI:integer;
      codigo_postal:String;
      nombre_ciudad:String;
  end;

  paciente2=record
      codigo_postal:String;
      nombre_ciudad:String;
  end;

  lista=^nodolista;
  nodolista=record
      dato:integer;
      sig:lista;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
      dato:paciente2;
      HI:arbol;
      HD:arbol;
      listaint:lista;
  end;

{-------------------------------------}
procedure leerpaciente(var p:paciente);
begin
  with (p) do begin
    writeln('escribir el DNI del paciente ');readln(DNI);
    writeln('escribir el codigo postal del paciente ');readln(codigo_postal);
    writeln('escribir el nombre de la ciudad del paciente ');readln(nombre_ciudad);
  end;
end;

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

procedure insertar(Var a:arbol;dato:paciente);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        nue^.dato.codigo_postal:=dato.codigo_postal;
        nue^.dato.nombre_ciudad:=dato.nombre_ciudad;
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.listaint:=nil;
        agregaralfinal(nue^.listaint,dato.DNI);
        a:=nue;
     end
     else begin
       if(a^.dato.codigo_postal>dato.codigo_postal)then
          insertar(a^.HI,dato)
       else
         if(a^.dato.codigo_postal<dato.codigo_postal)then
          insertar(a^.HD,dato)
       else
         agregarAlFinal(a^.listaint,dato.DNI);
     end;
  end;

procedure cargarArbol(var a:arbol);
var
   p:paciente;
begin
  leerpaciente(p);
  while(p.nombre_ciudad<>'fin') do begin
    insertar(a,p);
    leerpaciente(p);
  end;
end;

function contarinfectados(l:lista):integer;
var
  cont:Integer;
  aux:lista;
begin
  cont:=0;aux:=l;
  while(aux<>nil)do begin
    cont:=cont+1;
    aux:=aux^.sig;
  end;
  contarinfectados:=cont;
end;

procedure imprimirCantPacientesEnRango(a:arbol;inf:string;sup:string);
var
  c:integer;
begin
  if (a <> nil) then
    if (a^.dato.codigo_postal >= inf) then
      if (a^.dato.codigo_postal <= sup) then begin
        imprimirCantPacientesEnRango(a^.hi, inf, sup);
        c:=contarinfectados(a^.listaint);
        writeln('cantidad de pacientes infectados en la localidad ', a^.dato.codigo_postal,' es ',c);
        imprimirCantPacientesEnRango(a^.hd, inf, sup);
      end
      else
        imprimirCantPacientesEnRango(a^.hi, inf, sup)
    else
      imprimirCantPacientesEnRango(a^.hd, inf, sup);
end;


{-------------------------------------}
var
   a:arbol;
begin
  a:=nil;
  cargarArbol(a);
  imprimirCantPacientesEnRango(a,'1800','1900');
  writeln('enter para finalizar');
  readln();


end.









