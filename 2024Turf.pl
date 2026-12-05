% Punto 1
jockey(valdivieso, 155, 52).
jockey(leguisamo, 161, 49).
jockey(lezcano, 149, 50).
jockey(baratucci, 153, 55).
jockey(falero, 157, 52).

representa(valdivieso, elTute).
representa(falero, elTute).
representa(lezcano, lasHormigas).
representa(baratucci, elCharabon).
representa(leguisamo, elCharabon).

caballo(botafogo).
caballo(old_man).
caballo(energica).
caballo(mat_boy).
caballo(yatasto).

prefiere(botafogo, Jockey):-
    jockey(Jockey, _, Peso), Peso < 52.

prefiere(botafogo, baratucci).

prefiere(old_man, Jockey):-
    jockey(Jockey, _, _), 
    atom_length(Jockey, CantidadLetras), 
    CantidadLetras > 7.

prefiere(energica, Jockey):-
    jockey(Jockey, _, _), 
    not(prefiere(botafogo, Jockey)).

prefiere(mat_boy, Jockey):-
    jockey(Jockey, Altura, _), Altura > 170.

% Punto 2
masDeUnJockey(Caballo):-
    distinct(Caballo, (
        prefiere(Caballo, Jockey1),
        prefiere(Caballo, Jockey2),
        Jockey1 \= Jockey2
    )).
% Punto 3
aborrece(Caballo, Stud):-
    caballo(Caballo),    
    not((
        representa(Jockey, Stud),
        prefiere(Caballo, Jockey)
    )).