% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Carlos Moreno
%  Carnet: 21-10409
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Verdadero si la materia A prela a la materia B de forma directa o indirecta.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, X),
    prelacion_total(X, B).

% cadena(?A, ?B, ?Camino)
% Verdadero si Camino es una lista de materias que comienza en A, termina en B,
% y cada elemento prela directamente al siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, X),
    cadena(X, B, Resto).

% no_miembro(+X, +Lista)
% Verdadero si el átomo X no pertenece a la lista de átomos Lista.
no_miembro(_, []).
no_miembro(X, [Y | Resto]) :-
    X \== Y,
    no_miembro(X, Resto).

% cadena_segura(+A, ?B, ?Camino)
% Verdadero si Camino es una cadena de prelaciones desde A hasta B sin materias repetidas.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(+Actual, ?Destino, +Visitados, ?Camino)
% Predicado auxiliar que acumula las materias visitadas para evitar ciclos.
cadena_segura_aux(A, B, Visitados, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitados).
cadena_segura_aux(A, B, Visitados, [A | Resto]) :-
    prela(A, X),
    no_miembro(X, Visitados),
    cadena_segura_aux(X, B, [X | Visitados], Resto).
