program covidejercio1;

type
  paciente=record
      DNI:integer;
      codigo_postal:String;
      nombre_ciudad:String;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
      dato:paciente;
      HI:arbol;
      HD:arbol;
      contador:integer;
  end;

{----------------------------------------}
procedure leerpaciente(var p:paciente);
begin
  with (p) do begin
    writeln('escribir el DNI del paciente ');readln(DNI);
    writeln('escribir el codigo postal del paciente ');readln(codigo_postal);
    writeln('escribir el nombre de la ciudad del paciente ');readln(nombre_ciudad);
  end;
end;

procedure insertar(Var a:arbol;dato:paciente);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        nue^.dato.codigo_postal:=dato.codigo_postal;
        nue^.dato.nombre_ciudad:=dato.nombre_ciudad;
        nue^.dato.DNI:=dato.DNI;
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.contador:=1;
        a:=nue;
     end
     else begin
       if(a^.dato.codigo_postal>dato.codigo_postal)then
          insertar(a^.HI,dato)
       else
         if(a^.dato.codigo_postal<dato.codigo_postal)then
          insertar(a^.HD,dato)
       else
         a^.contador:= (a^.contador) + 1;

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

procedure imprimirCantPacientesEnRango(a:arbol;inf:string;sup:string);
begin
  if (a <> nil) then
    if (a^.dato.codigo_postal >= inf) then
      if (a^.dato.codigo_postal <= sup) then begin
        imprimirCantPacientesEnRango(a^.hi, inf, sup);
        writeln('cantidad de pacientes infectados en la localidad ', a^.dato.codigo_postal,' es ',a^.contador);
        imprimirCantPacientesEnRango(a^.hd, inf, sup);
      end
      else
        imprimirCantPacientesEnRango(a^.hi, inf, sup)
    else
      imprimirCantPacientesEnRango(a^.hd, inf, sup);
end;


{-----------------------------------------}
var
   a:arbol;
begin
  a:=nil;
  cargarArbol(a);
  imprimirCantPacientesEnRango(a,'1800','1900');
  writeln('enter para finalizar');
  readln();
end.







