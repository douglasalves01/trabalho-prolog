% curso(CodigoCurso, NomeCurso).
curso(1, informatica).
curso(2, eletro_eletronica).

% materia(CodigoMateria, NomeMateria, CargaHoraria).
materia(1, tecnicas_de_programacao, 8).
materia(2, programacao_orientada_a_objetos, 5).
materia(3, estruturas_de_dados, 4).
materia(4, topicos_em_metodologias_de_programacao, 3).
materia(5, circuitos_eletricos, 4).
materia(6, eletronica_digital, 5).
materia(7, arquitetura_computadores, 6).
materia(8, microcontroladores, 4).

% curriculo(CodigoCurso, ListaDeMaterias).
curriculo(1, [1,2,3,4]).
curriculo(2, [5,6,7,8]).

% aluno(RA, NomeAluno).
aluno(12808, jose).
aluno(12080, marcos).
aluno(12909, joao).
aluno(12090, ana).

% cursa(RA, CodigoCurso).
cursa(12909, 1).
cursa(12080, 2).
cursa(12090, 2).
cursa(12808, 1).

% historico(RA, ListaItens) onde item(Materia, Semestre, Ano, Nota, Frequencia).
historico(12808, [
    item(1,1,2012,3.0,0.77),
    item(1,2,2013,6.5,0.90),
    item(5,1,2014,8.0,0.80)
]).

historico(12909, [
    item(1,1,2012,7.0,0.80),
    item(2,2,2013,8.5,0.80),
    item(3,1,2014,5.0,0.75)
]).

historico(12080, [
    item(5,1,2012,6.0,0.70),
    item(5,2,2013,7.5,0.90),
    item(6,1,2014,5.0,0.90)
]).

historico(12090, [
    item(7,1,2012,6.0,0.75),
    item(8,2,2014,8.0,0.89)
]).

% aprovado(Nota, Frequencia) se nota e frequencia minimas forem atendidas.
aprovado(Nota, Frequencia) :-
    Nota >= 5.0,
    Frequencia >= 0.75.

% cumpriu_materia(RA, CodigoMateria) se aprovou na materia.
cumpriu_materia(RA, CodigoMateria) :-
    historico(RA, Historico),
    member(item(CodigoMateria, _, _, Nota, Frequencia), Historico),
    aprovado(Nota, Frequencia).

% nome_materia(CodigoMateria, NomeMateria) a partir dos fatos de materia.
nome_materia(CodigoMateria, NomeMateria) :-
    materia(CodigoMateria, NomeMateria, _).

% concluiu(RA, CodigoCurso) se cumpriu todas as materias do curriculo.
concluiu(RA, CodigoCurso) :-
    curriculo(CodigoCurso, Materias),
    forall(
        member(Materia, Materias),
        cumpriu_materia(RA, Materia)
    ).

% falta(RA, CodigoCurso, ListaNomes) lista materias nao cumpridas.
falta(RA, CodigoCurso, ListaNomes) :-
    curriculo(CodigoCurso, Materias),
    findall(
        NomeMateria,
        (
            member(Materia, Materias),
            \+ cumpriu_materia(RA, Materia),
            nome_materia(Materia, NomeMateria)
        ),
        ListaNomes
    ).

% extra(RA, CodigoCurso, ListaNomes) lista materias aprovadas fora do curriculo.
extra(RA, CodigoCurso, ListaNomes) :-
    curriculo(CodigoCurso, MateriasDoCurso),
    historico(RA, Historico),
    findall(
        NomeMateria,
        (
            member(item(Materia, _, _, Nota, Frequencia), Historico),
            aprovado(Nota, Frequencia),
            \+ member(Materia, MateriasDoCurso),
            nome_materia(Materia, NomeMateria)
        ),
        ListaComRepeticao
    ),
    sort(ListaComRepeticao, ListaNomes).

% jafoi(CodigoCurso, RA, Percentual) calcula percentual concluido do curso.
jafoi(CodigoCurso, RA, Percentual) :-
    curriculo(CodigoCurso, Materias),
    length(Materias, Total),
    findall(
        Materia,
        (
            member(Materia, Materias),
            cumpriu_materia(RA, Materia)
        ),
        CumpridasComRepeticao
    ),
    sort(CumpridasComRepeticao, Cumpridas),
    length(Cumpridas, TotalCumpridas),
    Percentual is (TotalCumpridas / Total) * 100.