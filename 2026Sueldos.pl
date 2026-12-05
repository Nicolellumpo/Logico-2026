%------------------------------------------------------------------------------------------------------------
%                                 Punto 1   - Base de conocimiento 
%----------------------------------------------------------------------------------------------------------
% trabaja_en(Nombre, Departamento).
trabaja_en(ventas , kyle).
trabaja_en(ventas, trisha).
trabaja_en(ventas, joshua).

trabaja_en(logistica, ian).
trabaja_en(logistica, sherri).

% puesto(Nombre, Tipo , Sueldo)
puesto(kyle, asalariado(6), 50).
puesto(sherri, asalariado(7), 60).
puesto(gus, asalariado(8), 60).
puesto(ian, jefe([kyle , rob  , ginger]), 90).
puesto(trisha, jefe([ian, gus]), 90).
puesto(joshua, independiente(arquitecto), 55).

%------------------------------------------------------------------------------------------------------------
%                                       Punto 2
%----------------------------------------------------------------------------------------------------------
esPaganini(Departamento):-
    trabaja_en(Departamento, _),
    forall(trabaja_en(Departamento,Persona), ganaBien(Persona)).

ganaBien(Persona):-
    puesto(Persona,asalariado(Horas),Sueldo),
    promedio(Horas,Promedio),
    Sueldo > Promedio.

ganaBien(Persona):-
    puesto(Persona,jefe(Subordinados),Sueldo),
    length(Subordinados,Cantidad),
    Sueldo > 20 * Cantidad.

ganaBien(Persona):-
    puesto(Persona,independiente(arquitecto),_).

ganaBien(Persona):-
    puesto(Persona,independiente(Oficio),Sueldo),
    Sueldo > 70,
    Oficio \= arquitecto.

promedio(6, 45).
promedio(7, 60).
promedio(8, 80).

%------------------------------------------------------------------------------------------------------------
%                                       Punto 3
%----------------------------------------------------------------------------------------------------------
leGustaTrabajar(kyle,ventas). 
leGustaTrabajar(kyle,logistica).
leGustaTrabajar(trisha,ventas).
leGustaTrabajar(joshua,ventas).
leGustaTrabajar(sherri,contabilidad).
leGustaTrabajar(sherri,facturacion).
leGustaTrabajar(sherri,cobranzas).

estaEnProblemas(Departamento):-
    trabaja_en(Departamento, _),
    forall(trabaja_en(Departamento,Persona), not(leGustaTrabajar(Persona,Departamento))).

%------------------------------------------------------------------------------------------------------------
%                                       Punto 4
%----------------------------------------------------------------------------------------------------------
reorganizar(Posibilidades, Presupuesto, MontoSobrante):-
    trabaja_en(_, Persona),
    findall(Persona, trabaja_en(_, Persona), Posibilidades),
    posibilidadesReorganizar(Posibilidades,Monto),
    length(Posibilidades, Cantidad),
    Cantidad >= 2,
    costoEquipo(Equipo, MontoTotal),
    MontoSobrante is Presupuesto - MontoTotal.

posibilidadesReorganizar([],[]).
posibilidadesReorganizar([_|Otros],Equipo):-
    posibilidadesReorganizar(Otros,Equipo).
posibilidadesReorganizar([Persona|Otros],[Equipo|Resto]):- 
    posibilidadesReorganizar(Otros,Resto).

costoEquipo(Equipo, MontoTotal):-
    findall(Sueldo, (member(Persona, Equipo), puesto(Persona,_,Sueldo)), Sueldos),
    sumlist(Sueldos, MontoTotal).