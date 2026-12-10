replace_one(Old, New, List, Result) :-
    append(Prefix, [Old | Suffix], List),
    append(Prefix, [New | Suffix], Result).



deep_member(X, [X|_]).
deep_member(X, [H|_]) :- deep_member(X, H).
deep_member(X, [_|T]) :- deep_member(X, T).


add_unique(X, List, List) :- member(X, List), !.
add_unique(X, List, [X|List]).

sublist(Sub, List) :-
    append(_, Tail, List),
    append(Sub, _, Tail).

pair(1, 2).

a(1).
a(2).