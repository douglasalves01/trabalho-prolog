:- ['sistema.pl'].

:- initialization(main).

main :-
    write('Teste 1 - concluiu(12909, 1): '),
    (concluiu(12909, 1) -> write(true) ; write(false)),
    nl,

    write('Teste 2 - falta(12909, 1, OQUE): '),
    falta(12909, 1, OQUE),
    write(OQUE),
    nl,

    write('Teste 3 - extra(12808, 1, QUAIS): '),
    extra(12808, 1, QUAIS),
    write(QUAIS),
    nl,

    write('Teste 4 - jafoi(1, 12909, QUANTO): '),
    jafoi(1, 12909, QUANTO),
    write(QUANTO),
    nl,

    halt.