% Задание 3.1
trim([_|Tail],L2) :-
    append(L2, [_], Tail).

% Задание 3.2
first_last([X], [X]).

first_last([X|Tail1],[Y|Tail2]) :-
    append(Middle, [Y], Tail1),
    append(Middle, [X], Tail2).

% Задание 3.3
total([], 1).

total([X|Tail], N) :-
    total(Tail, M),
    N is X * M.

% Задание 3.4
place(X, N, [X|N]).

place(X, [H|Tail], [H|Result]) :-
    place(X, Tail, Result).

% Задание 3.5
double([], []).

double([H|Tail], [H,H|Result]) :-
    double(Tail, Result).

% Задание 3.6
split([], [], []).

split([H|Tail],L2,L3) :-
    H mod 2 =:= 0,
    split(Tail, Even, L3),
    append(Even, [H], L2).

split([H|Tail],L2,L3) :-
    H mod 2 =\= 0,
    split(Tail, L2, Odd),
    append(Odd, [H], L3).

% Задание 3.7
repeat3([H|Tail],L2) :- 
    append(Middle, [X], Tail),
    append(Middle, [H,H,H], Result),
    append([X, X, X], Result, L2).

% Задание 3.8
combi(L,[],L).

combi([H1|Tail1],[H2|Tail2],L3) :-
    combi(Tail1, Tail2, Result),
    append([H1, H2], Result, L3).