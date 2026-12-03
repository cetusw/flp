% Задание 0
parent(bill, joe).
parent(bill, ann).

parent(sue, joe).
parent(sue, ann).

parent(paul, jim).
parent(mary, jim).

parent(joe, tammy).

parent(ann, bob).
parent(jim, bob).

male(bill).
male(paul).
male(joe).
male(jim).
male(bob).

female(sue).
female(mary).
female(ann).
female(tammy).

% Задание 1
son(X) :-
    parent(_, X),
    male(X).

% Задание 2
grandma(X, Y) :-
    female(X),
    parent(X, Z),
    parent(Z, Y).

% Задание 3
grandson(X, Y) :-
    male(X),
    parent(Y, Z),
    parent(Z, X).

% Задание 4
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

sister(X, Y) :-
    female(X),
    sibling(X, Y).

% Задание 5
aunt(X, Y) :-
    sister(X, Z),
    parent(Z, Y).

% Задание 6
cousin(X, Y) :-
    sibling(A, B),
    parent(A, X),
    parent(B, Y),
    X \= Y.

% Задание 7
likes(ellen, reading).

likes(john, computers).
likes(john, badminton).
likes(john, photo).
likes(john, reading).

likes(leonard, badminton).

likes(eric, swimming).
likes(eric, badminton).
likes(eric, chess).
likes(eric, game).

likes(paul, swimming).

% Задание 8
four_hobbies(X) :-
    setof(Hobbie, likes(X, Hobbie), Hobbies),
    length(Hobbies, 4).

% Задание 9
same_hobbies(X,Y) :- 
    likes(X, H),
    likes(Y, H),
    X \= Y.