% Задание 4.1
% member(X,[X|_]) :- !.
% member(X,[_|L]) :- member(X,L).

% Красное отсечение, так как его удаление изменяет
% декларативный смысл программы.
%
% С отсечением:
% ?- member(X, [b,c,a,a]).
% X = b.
%
% Без отсечения:
% ?- member(X, [b,c,a,a]).
% X = b ;
% X = c ;
% X = a ;
% X = a ;
% false.

% Задание 4.2
fib(N, _) :-
    \+ integer(N), !,
    write(error), nl, fail.

fib(N, _) :-
    N =< 0, !,
    write(error), nl, fail.

fib(_, F) :-
    nonvar(F),
    \+ integer(F), !,
    write(error), nl, fail.    

fib(1, 1) :- !.
fib(2, 1) :- !.
fib(N, F) :-
    N > 2, !,
    N1 is N - 1,
    N2 is N - 2,
    fib(N1, F1),
    fib(N2, F2),
    F is F1 + F2.

% Задание 4.3.1
shell_sort(L, S) :-
    length(L, N),
    D is N // 2,
    shell_gap(L, D, S).

shell_gap(L, 0, S) :- !,
    S = L.

shell_gap(L, D, S) :-
    shell_swap(L, D, R), !,
    shell_gap(R, D, S).

shell_gap(L, D, S) :-
    D1 is D // 2,
    shell_gap(L, D1, S).

shell_swap(L, D, S) :-
    K is D - 1,
    append(P, [A|T], L),
    length(M, K),
    append(M, [B|R], T),
    A > B, !,
    append(P, [B|M], P1),
    append(P1, [A|R], S).

% Задание 4.3.2
sort_3 :-
    write('list? '),
    read(L),
    shell_sort(L, S),
    write('answer: '),
    write(S), nl.     

% Задание 4.4.1
sortn(L, S) :-
    permutation(L, S),
    sorted(S), !.

sorted([]).
sorted([_]).
sorted([X,Y|T]) :-
    X =< Y,
    sorted([Y|T]).    

% Задание 4.4.2
busort(L, S) :-
    swap(L, M), !,
    busort(M, S).

busort(L, L).

swap([X,Y|T], [Y,X|T]) :-
    X > Y.

swap([X|T], [X|R]) :-
    swap(T, R).

% Задание 4.4.3
insort([], []).

insort([H|T], S) :-
    insort(T, R),
    insert_element(H, R, S).

insert_element(X, [H|T], [H|R]) :-
    H =< X, !,
    insert_element(X, T, R).

insert_element(X, L, [X|L]).    

% Задание 4.4.4
qsort([], []).

qsort([H|T], S) :-
    split(H, T, Small, Big),
    qsort(Small, S1),
    qsort(Big, S2),
    append(S1, [H|S2], S).

split(_, [], [], []).

split(X, [H|T], [H|Small], Big) :-
    H =< X, !,
    split(X, T, Small, Big).

split(X, [H|T], Small, [H|Big]) :-
    split(X, T, Small, Big).

% Задание 4.4
sort_dialog(Method) :-
    write('list? '),
    read(L),
    call(Method, L, S), !,
    write('answer: '),
    write(S),
    write('.'), nl.

sort_4_1 :- sort_dialog(sortn).
sort_4_2 :- sort_dialog(busort).
sort_4_3 :- sort_dialog(insort).
sort_4_4 :- sort_dialog(qsort).

% Задание 4.5
common(L1, L2, L3) :-
    append(L1, L2, L),
    sort(L, L3).

% Задание 4.7
most_oft(L, X) :-
    msort(L, S),
    clumped(S, Pairs),
    findall(N, nth0(_, Pairs, _-N), Counts),
    max_list(Counts, Max),
    findall(E, nth0(_, Pairs, E-Max), R),
    (R = [H] -> X = H ; X = R), !.