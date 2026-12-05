% --------------------------------------
% Punto 1 - Base de conocimiento
% --------------------------------------

persona(dibu).
persona(messi).
persona(dePaul).
persona(icardi).
persona(kun).
persona(papu).
persona(scaloni).

% Preferencias gastronómicas
preferencia(dibu, parrillero(parrilla, sinPaciencia)).

preferencia(messi, comensal(asado, noHaceDieta)).

preferencia(dePaul, Preferencia):- preferencia(messi, Preferencia). 

% Icardi no tiene preferencias x universo cerrado

preferencia(kun, comensal(choripan, noHaceDieta)).

preferencia(papu, vegetariano(ensaladaRusa, contundente)).

preferencia(scaloni, parrillero(cruz, paciencia)).

% Asistencias
asistencia(sabado, dibu).
asistencia(sabado, scaloni).
asistencia(sabado, messi).
asistencia(sabado, papu).

asistencia(domingo, scaloni).
asistencia(domingo, messi).
asistencia(domingo, dePaul).
asistencia(domingo, kun).

% Punto 2
laEstaPasandoBien(Dia):-
    asistencia(Dia, Persona),
    forall(asistencia(Dia, Persona), laPasaBien(Persona)).

laPasaBien(Persona):-
    preferencia(Persona, parrillero(cruz, paciencia)).

laPasaBien(Persona):-
    preferencia(Persona, comensal(asado, _)).

laPasaBien(Persona):-
    preferencia(Persona, comensal(_, noHaceDieta)).

laPasaBien(Persona):-
    preferencia(Persona, vegetariano(_, contundente)).

% Punto 3

esFalluto(Persona):-
    persona(Persona),
    not(tieneAsistenciaPerfecta(Persona)).

tieneAsistenciaPerfecta(Persona):-
    asistencia(sabado, Persona),
    asistencia(domingo, Persona).

% Punto 4
masAporta(Dia, Persona):-
    asistencia(Dia, Persona),
    criterioAporte(Persona,Aporte),
    forall(
        (asistencia(Dia, Persona2),
         Persona \= Persona2),
        (criterioAporte(Persona2, Aporte2),
        Aporte >= Aporte2)
        ).

criterioAporte(Persona, 0):-
    preferencia(Persona, parrillero(_, _)).

criterioAporte(Persona, 1000):-
    preferencia(Persona, comensal(asado, _)).

criterioAporte(Persona, 800):-
    preferencia(Persona, comensal(choripan, haceDieta)).

criterioAporte(Persona, 700):-
    preferencia(Persona, comensal(choripan, noHaceDieta)).

criterioAporte(Persona, 500):-
    preferencia(Persona, vegetariano(_,_)).
    
    