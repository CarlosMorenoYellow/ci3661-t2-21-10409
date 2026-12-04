% Pruebas públicas de la Tarea 2 (CI-3661, Sep–Dic 2026).
%
% Uso, en la carpeta donde están prelaciones.pl, academico.pl y listas.pl:
%     swipl -g run_tests -t halt pruebas_tarea2.pl
%
% Que pasen todas NO garantiza la nota: hay pruebas privadas, se revisa
% que respetes las restricciones y se leen las respuestas escritas.
:- encoding(utf8).
:- consult(prelaciones).
:- consult(academico).
:- consult(listas).
:- use_module(library(plunit)).

:- begin_tests(problema1).
test(total, [nondet])            :- prelacion_total(ma1111, ci3661).
test(total_no, fail)             :- prelacion_total(ci3661, ci3641).
test(cadena, all(C == [[ci2611, ci2612, ci2613, ci3661],
                       [ci2611, ci2612, ci3641, ci3661]])) :-
    cadena(ci2611, ci3661, C).
test(no_miembro, [nondet])       :- no_miembro(a, [b, c]).
test(no_miembro_no, fail)        :- no_miembro(b, [a, b, c]).
test(segura_con_ciclo, [setup(assertz(prela(ci4721, ma1111))),
                        cleanup(retract(prela(ci4721, ma1111))),
                        true(N < 50)]) :-
    findall(C, cadena_segura(ma1111, ma1111, C), Cs), length(Cs, N).
:- end_tests(problema1).

:- begin_tests(problema2).
test(profesor_de, set(E == [homura, madoka, sayaka])) :- profesor_de(leonardo, E).
test(aprobado, [nondet])         :- aprobado(homura, ci3725).
test(aprobado_no, fail)          :- aprobado(kyoko, ci3725).
test(aplazado, set(E == [kyoko, sayaka])) :- aplazado(E).
test(puede, set(M == [ci2525, ci3825, ma1112])) :- puede_inscribir(madoka, M).
test(companeros_no_mismo, fail)  :- companeros(mami, mami).
:- end_tests(problema2).

:- begin_tests(problema3).
test(comprimir, [nondet])        :- comprimir([a, a, b, c, c, c], C), C == [a-2, b-1, c-3].
test(comprimir_vacia, [nondet])  :- comprimir([], C), C == [].
test(expandir, [nondet])         :- expandir([a-2, b-1, c-3], L), L == [a, a, b, c, c, c].
:- end_tests(problema3).
