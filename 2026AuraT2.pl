% Parcial Aura - Tema 2
% Punto 1

% farmeador(Persona).
farmeador(kevin).
farmeador(brenda).
farmeador(nacho).
farmeador(tuti).
farmeador(peter).

%tieneRizz(Victima).
tieneRizz(brenda).
tieneRizz(tuti).
% nacho no tiene rizz, no se modela x universo cerado

movimiento(kevin, levantarBarbilla(60)).
movimiento(kevin, explicoProlog(40)).
movimiento(kevin, ponerseLentesEnCamaraLenta(rayBon)).

movimiento(brenda ,clavoMirada(tuti,9)).
movimiento(brenda ,bailo([moonwalk,elPasoDelPibe,floss])).

movimiento(nacho,pidioDisculpasEnPublico).
movimiento(nacho,levantarBarbilla(5)).
movimiento(nacho,ponerseLentesEnCamaraLenta(rayBan)).
movimiento(nacho,clavoMirada(kevin,3)).

movimiento(tuti,ponerseLentesEnCamaraLenta(rayBon)).
movimiento(tuti,clavoMirada(brenda,10)).
movimiento(tuti,explicoProlog(3)).
% no modelamos que nadie hizo el movimiento backflip x universo cerrado

movimiento(peter,Movimiento):- movimiento(tuti,Movimiento).

%punto 2
auraTotal(Farmeador,AuraTotal):-
    farmeador(Farmeador),
    findall(Aura,(movimiento(Farmeador,Movimiento),auraQueDa(Moviento,Aura)),ListaAura),
    sumlist(ListaAura, AuraTotal).

auraQueDa(levantarBarbilla(Grados),Aura):-
    Aura is Grados*5 .
    
auraQueDa(ponerseLentesEnCamaraLenta(rayBan),600).
auraQueDa(ponerseLentesEnCamaraLenta(Marca),-(400)).
    
auraQueDa(clavoMirada(Persona, Segundos), Aura):-
        tieneRizz(Persona),
        Aura is 80*Segundos.

auraQueDa(clavoMirada(Persona, Segundos), Aura):-
        not(movimiento(Persona,tieneRizz())),
        Aura is -(20*Segundos).

auraQueDa(bailo(Bailes),Aura):-
    length(Bailes, CantidadBailes),
    Aura is CantidadBailes*100.
    
auraQueDa(pidioDisculpasEnPublico,(-800)).

auraQueDa(explicoProlog(CantidadPersonas), Aura):-
    Aura is CantidadPersonas*(-25).
    
% punto 3
esIntimidante(Farmeador):-
    movimiento(Farmeador,clavoMirada(_,_)),
    forall(movimiento(Farmeador,clavoMirada(Farmeador,_)), auraTotal(Farmeador,AuraTotal)),
    AuraTotal >= 500.

% punto 4
esCringe(Farmeador):-
  not(tieneRizz(Farmeador)),
  auraTotal(Farmeador,AuraTotal),
  AuraTotal < 0,
  forall(movimiento(Farmeador,Movimiento), esRescatable(Movimiento)).

esRescatable(Movimiento):- 
    auraQueDa(Movimiento,Aura),
    Aura =< 500.

esElAlfa(Farmeador):-
    movimiento(Farmeador,Movimiento),
    auraQueDa(Movimiento,Aura),
    not(auraTotal(Farmeador2,AuraTotal)), 
    Farmeador \= Farmeador2,
    Aura < AuraTotal.

% Punto 5

reelPosible(Farmeador, Reel) :-
    farmeador(Farmeador),
    findall(Movida, movimiento(Farmeador, Movida), Movidas),
    subsecuencia(Movidas, Reel),
    creciente(0, Reel).

subsecuencia([], []).
subsecuencia([X|Xs], [X|Ys]) :- subsecuencia(Xs, Ys).
subsecuencia([_|Xs], Ys) :- subsecuencia(Xs, Ys).

creciente(_, []).
creciente(Anterior, [Movida|Resto]) :-
    auraQueDa(Movida, Aura),
    Aura > Anterior,
    creciente(Aura, Resto).








