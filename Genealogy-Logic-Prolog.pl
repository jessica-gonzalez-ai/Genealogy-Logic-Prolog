%PARTE 2, AGREGAR PREDICADOS DE ENTRADA Y SALIDA 

%Hechossss
mujer(liliana).
mujer(naomi).
mujer(blanca).
mujer(victoria).
mujer(ceci). %prima
mujer(ana). %tia
mujer(mercedes).
hombre(ranulfo).
hombre(donovan).
hombre(andres). %tio
hombre(jesus).



%Relaciones
padre(ranulfo, naomi). 
padre(ranulfo, liliana).
padre(ranulfo, donovan). 
padre(jesus, ranulfo).
padre(jesus, andres).
padre(andres,ceci).
madre(mercedes, andres).
madre(mercedes, ranulfo).
madre(ana,ceci).
madre(blanca, liliana). 
madre(blanca, naomi). 
madre(blanca, donovan).
madre(victoria, blanca).

%Reglas
% X es hijo/a de Y
progenitor(P, H) :- padre(P, H).
progenitor(P, H) :- madre(P, H).

hijo(X, Y) :- progenitor(Y, X).
hijo_varon(X, Y) :- hijo(X, Y), hombre(X).
hija(X, Y) :- hijo(X, Y), mujer(X).

hermano_o_hermana(X, Y) :-
    padre(P, X), padre(P, Y),
    madre(M, X), madre(M, Y),
    X \= Y.

hermana(X, Y) :- hermano_o_hermana(X, Y), mujer(X).
hermano(X, Y) :- hermano_o_hermana(X, Y), hombre(X).

abuelo(X, Y) :- hombre(X), progenitor(X, Z), progenitor(Z, Y).
abuela(X, Y) :- mujer(X), progenitor(X, Z), progenitor(Z, Y).

tio(X, Y) :- hombre(X), hermano(X, Z), progenitor(Z, Y).
tia(X, Y) :- mujer(X), hermana(X, Z), progenitor(Z, Y).

primo(X, Y) :-
    progenitor(A, X),
    progenitor(B, Y),
    hermano_o_hermana(A, B),
    X \= Y.

%PREDICADO DE ENTRADA Y SALIDA

%Ejemplo 
%%%
%padre :- write_In('<<Buscar el nombre del padre>>'), 
   % write('Hijo'), 
   % read('Hijo'), 
   % hijo(Hijo, Padre), 
   % esHombre(Padre), 
   % writef('%w es hijo de %w, [Hijo,Padre]).

consultar_padre :-
    write('<< Buscar los padres de una persona >>'), nl,
    write('Nombre del hijo/a: '), 
    read(Hijo),
    progenitor(Padre, Hijo), 
    write(Padre), write(' es padre/madre de '), write(Hijo), nl,
    fail. 
consultar_padre.

%Hermanoooo
consultar_hermano :-
    write('<< Buscar los hermanos de una persona >>'), nl,
    write('Nombre de la persona: '), 
    read(Persona),
    hermano_o_hermana(Persona, H),
    write(H), write(' es hermano/a de '), write(Persona), nl,
    fail.
consultar_hermano.

%Hijosss
consultar_hijo :-
    write('<< Buscar los hijos de una persona >>'), nl,
    write('Nombre del Padre o Madre: '), 
    read(Padre),
    progenitor(Padre, Hijo),
    write(Hijo), write(' es hijo/a de '), write(Padre), nl,
    fail.
consultar_hijo.

%Primossss
consultar_primo :-
    write('<< Buscar los primos de una persona >>'), nl,
    write('Nombre de la persona: '), 
    read(Persona),
    primo(Persona, P),
    write(P), write(' es primo/a de '), write(Persona), nl,
    fail.
consultar_primo.

%Abuelossss
consultar_abuelo :-
    write('<< Buscar los abuelos de una persona >>'), nl,
    write('Nombre de la persona: '), 
    read(Persona),
    (abuelo(A, Persona) ; abuela(A, Persona)),
    write(A), write(' es abuelo/a de '), write(Persona), nl,
    fail.
consultar_abuelo.

%Tios
consultar_tio :-
    write('<< Buscar los tíos de una persona >>'), nl,
    write('Nombre de la persona: '), 
    read(Persona),
    (tio(T, Persona) ; tia(T, Persona)),
    write(T), write(' es tío/a de '), write(Persona), nl,
    fail.
consultar_tio.
