% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Carlos Moreno
%  Carnet: 21-10409
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Verdadero si Comprimida es la codificación por longitud de corridas (RLE) de Lista,
% donde cada secuencia consecutiva de elementos iguales se representa como Elemento-Cantidad.
comprimir([], []).
comprimir([X | Resto], Comprimida) :-
    comprimir_aux(Resto, X, 1, Comprimida).

% comprimir_aux(+RestoLista, +Actual, +Contador, ?Comprimida)
% Auxiliar que cuenta apariciones consecutivas de Actual antes de emitir Actual-Contador.
comprimir_aux([], Actual, N, [Actual-N]).
comprimir_aux([X | Resto], Actual, N, Comprimida) :-
    X == Actual,
    N1 is N + 1,
    comprimir_aux(Resto, Actual, N1, Comprimida).
comprimir_aux([X | Resto], Actual, N, [Actual-N | Comprimida]) :-
    X \== Actual,
    comprimir_aux(Resto, X, 1, Comprimida).

% expandir(+Comprimida, ?Lista)
% Verdadero si Lista es la expansión de los pares Elemento-Cantidad en Comprimida.
% Falla si alguna cantidad no es positiva.
expandir([], []).
expandir([X-N | Resto], Lista) :-
    N > 0,
    repetir(X, N, Repetidos),
    expandir(Resto, RestoLista),
    append(Repetidos, RestoLista, Lista).

% repetir(+Elemento, +Cantidad, ?Lista)
% Verdadero si Lista contiene exactamente Cantidad copias de Elemento.
repetir(_, 0, []).
repetir(X, N, [X | Resto]) :-
    N > 0,
    N1 is N - 1,
    repetir(X, N1, Resto).