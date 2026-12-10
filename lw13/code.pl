% Задание 5.1
/*
a) фермер перевозит волка, козла и капусту на другой берег.

?- go(state(east,east,east,east),state(west,west,west,west)).

A solution is:
The farmer takes the Goat fromwest of the river to east
The farmer crosses the river from east to west
The farmer takes the cabbage from west of the river to east
The farmer takes the Goat fromeast of the river to west
The farmer takes the Wolf from west of the river to east
The farmer crosses the river from east to west
The farmer takes the Goat fromwest of the river to east
true.

b) фермер перевозит волка, козла и капусту на другой берег, а сам возвращается.

?- go(state(east,east,east,east),state(east,west,west,west)).
true.

Решений нет

c) фермер перевозит на другой берег волка и козла, а капуста уже находится на том берегу.

?- go(state(east,east,east,west),state(west,west,west,west)).

A solution is:
The farmer takes the Goat fromwest of the river to east
The farmer crosses the river from east to west
The farmer takes the Wolf from west of the river to east
true.

d) фермер перевозит на другой берег волка и козла, а капусту оставляет.

?- go(state(east,east,east,east),state(west,west,west,east)).

A solution is:
The farmer takes the Wolf from west of the river to east
The farmer crosses the river from east to west
The farmer takes the Goat fromwest of the river to east
true.

e) фермер перевозит на другой берег волка и капусту, а козёл  уже ждет на том берегу.


?- go(state(east,east,west,east),state(west,west,west,west)).

A solution is:
The farmer takes the Goat fromwest of the river to east
The farmer crosses the river from east to west
The farmer takes the cabbage from west of the river to east
The farmer takes the Goat fromeast of the river to west
The farmer takes the Wolf from west of the river to east
true.
*/

door(a, b).

door(b, c).
door(b, e).

door(c, d).

door(d, e).
door(d, h).

door(e, f).
door(e, j).

door(f, h).
door(f, i).

door(i, j).
door(i, k).

door(j, g).
door(j, l).

door(k, l).

windows(a,0).
windows(b,1).
windows(c,1).
windows(d,0).
windows(e,0).
windows(f,1).
windows(g,0).
windows(h,3).
windows(i,1).
windows(j,1).
windows(k,2).
windows(l,1).

move(X, Y) :- door(X, Y).
move(X, Y) :- door(Y, X).

path(Y,Y,Visited,Result) :-
    reverse(Visited,Result).

path(X, Y, Visited, Result) :-
    move(X,Z),
    not(member(Z,Visited)),
    path(Z,Y,[Z|Visited],Result).

/* 5.2 # 1 Напечатать список комнат, через которые лежит путь из комнаты А к комнате G, выбранный Прологом. */
path2(X, Y, P) :-
    path(X, Y, [X], P).

/* 5.3 #1 Напечатать список комнат, через которые лежит путь из комнаты А к комнате G, при входе в комнату X печатать "entering room X". */
path3(X, Y, P) :-
    path3_impl(X, Y, [X], P).

path3_impl(Y, Y, Visited, Result) :-
    reverse(Visited, Result).

path3_impl(X, Y, Visited, Result) :-
    move(X, Z),
    not(member(Z, Visited)),
    write('entering room '), write(Z), nl,
    path3_impl(Z, Y, [Z|Visited], Result).

/* 5.4 #1 Посчитать и напечатать количество комнат, через которые надо пройти  из комнаты А к G. Найденный пусть также нужно вывести в качестве ответа. */
path4(X, Y, P, N) :-
    path2(X, Y, P),
    length(P, N),
    write(N), nl.

/* 5.5 #1 Пройти  из комнаты А к комнате L ,не входя в комнату E. */    
path5(X, Y, P) :-
    X \= e,
    path5_impl(X, Y, [X], P, e).

path5_impl(Y, Y, Visited, Result, _) :-
    reverse(Visited, Result).

path5_impl(X, Y, Visited, Result, Excluded) :-
    move(X, Z),
    not(member(Z, Visited)),
    Z \= Excluded,
    path5_impl(Z, Y, [Z|Visited], Result, Excluded).

/* 5.6 #1 Найти и напечатать все возможные пути из комнаты А  в комнату L. */    
path6(X, Y, P) :-
    findall(Path, path2(X, Y, Path), P),
    maplist(writeln, P).

/* 5.7 #2  В некоторых комнатах есть окна. Например, в комнате H их целых три.  Надо посчитать количество окон в комнатах, через которые лежит путь из комнаты А к комнате L. */  
count_windows([], 0).

count_windows([H|T], N) :-
    windows(H, Count),
    count_windows(T, Rest),
    N is Count + Rest.

path7(X,Y,P,N) :-
    path2(X,Y,P),
    count_windows(P,N).      

/* 5.8 #2  Найти самый короткий путь из комнаты А к комнате L, используя assert и retract. Идея состоит в следующем: надо задать заведомо самый длинный путь way(М), а затем, перебирая все возможные пути к L, заменять way(M) на более короткий,используя при этом assert и retract. */
:- dynamic way/1.

path8(X, Y, P) :-
    retractall(way(_)),
    assert(way([])),
    find_shortest(X, Y),
    way(P),
    P \= [].

find_shortest(X, Y) :-
    path2(X, Y, Current),
    way(Best),
    length(Current, N),
    length(Best, M),
    (Best = []; N < M),
    retract(way(Best)),
    assert(way(Current)),
    fail.

find_shortest(_,_).

/* 5.9 #2  Сделать то же, что в пункте 5.8, но без assert и retract. */
path9(X, Y, P) :-
    findall(Path, path2(X, Y, Path), Paths),
    shortest(Paths, P).

shortest([P], P).

shortest([H|T], P) :-
    shortest(T, Best),
    length(H, N),
    length(Best, M),
    (N =< M -> P = H; P = Best).

/* 5.10 #4 Найти кратчайший путь, проходящий  из комнаты А через все комнаты с кладом   (клад в комнате обозначается знаком $) */
treasure(g).
treasure(l).

path10(X, P) :-
    findall(Room, treasure(Room), Rooms),
    findall(
        Path,
        (permutation(Rooms,Order), treasure_path(X,Order,Path)),
        Paths
    ),
    shortest(Paths, P).

treasure_path(X, [], [X]).

treasure_path(X, [H|T], P) :-
    path9(X, H, First),
    treasure_path(H, T, Rest),
    Rest = [_|Tail],
    append(First, Tail, P).    