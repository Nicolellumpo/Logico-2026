% ================= PUNTO 1 - Base de conocimientos =================
farmeador(kevin).
farmeador(brenda).
farmeador(nacho).
farmeador(tuti).
farmeador(peter).

tieneRizz(brenda).
tieneRizz(tuti).
% Nacho no tiene rizz: no se escribe (universo cerrado)

% hizo(Farmeador, Movida). El orden de los hechos es el orden cronologico.
% Movidas (functores): barbilla(Grados), lentes(Marca), mirada(Victima, Segundos),
% baile(Pasos), disculpas, prolog(Personas)
hizo(kevin, barbilla(60)).
hizo(kevin, prolog(40)).
hizo(kevin, lentes(rayBanTrucho)).

hizo(brenda, mirada(tuti, 9)).
hizo(brenda, baile([moonwalk, pasoDelPibe, floss])).

hizo(nacho, disculpas).
hizo(nacho, barbilla(5)).
hizo(nacho, lentes(rayBan)).
hizo(nacho, mirada(kevin, 3)).

hizo(tuti, lentes(rayBanTrucho)).
hizo(tuti, mirada(brenda, 10)).
hizo(tuti, prolog(3)).

hizo(peter, Movida) :- hizo(tuti, Movida).
% Nadie hizo el backflip: no hay hechos (universo cerrado)

% ================= PUNTO 2 =================
auraQueDa(barbilla(Grados), Aura) :- Aura is 50 * Grados.
auraQueDa(lentes(rayBan), 500).
auraQueDa(lentes(Marca), -200) :- Marca \= rayBan.
auraQueDa(mirada(Victima, Seg), Aura) :- tieneRizz(Victima), Aura is 100 * Seg.
auraQueDa(mirada(Victima, Seg), Aura) :-
    farmeador(Victima), not(tieneRizz(Victima)), Aura is 10 * Seg.
auraQueDa(baile(Pasos), Aura) :- length(Pasos, Cant), Aura is 150 * Cant.
auraQueDa(disculpas, -1000).
auraQueDa(prolog(Personas), Aura) :- Aura is -30 * Personas.

auraTotal(Farmeador, Total) :-
    farmeador(Farmeador),
    findall(Aura, (hizo(Farmeador, Movida), auraQueDa(Movida, Aura)), Auras),
    sumlist(Auras, Total).

% ================= PUNTO 3 =================
esLeyenda(Farmeador) :-
    farmeador(Farmeador),
    forall(hizo(Farmeador, Movida),
           (auraQueDa(Movida, Aura), Aura >= 100)).

% ================= PUNTO 4 =================
esElAlfa(Farmeador) :-
    auraTotal(Farmeador, Total),
    Total > 1000,
    not((auraTotal(Otro, TotalOtro), Otro \= Farmeador, TotalOtro > Total)).

esCringe(Farmeador) :-
    farmeador(Farmeador),
    not(tieneRizz(Farmeador)),
    hizo(Farmeador, Movida1), hizo(Farmeador, Movida2),
    Movida1 \= Movida2,
    resta(Movida1), resta(Movida2).

resta(Movida) :- auraQueDa(Movida, Aura), Aura < 0.

% ================= PUNTO 5 =================
reelPosible(Farmeador, Reel) :-
    farmeador(Farmeador),
    findall(Movida, hizo(Farmeador, Movida), Movidas),
    subsecuencia(Movidas, Reel),
    acumuladoNoNegativo(0, Reel).

subsecuencia([], []).
subsecuencia([X|Xs], [X|Ys]) :- subsecuencia(Xs, Ys).
subsecuencia([_|Xs], Ys) :- subsecuencia(Xs, Ys).

acumuladoNoNegativo(_, []).
acumuladoNoNegativo(Acum, [Movida|Resto]) :-
    auraQueDa(Movida, Aura),
    Nuevo is Acum + Aura,
    Nuevo >= 0,
    acumuladoNoNegativo(Nuevo, Resto).