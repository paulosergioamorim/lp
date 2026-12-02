head([X|_], X).

tail([_|Xs], Xs).

last([X|[]], X).
last([_|Xs], R) :- last(Xs, R).

init([_], []).
init([X|Xs], [X|R]) :- init(Xs, R).

lastchk([X|[]], X) :- !.
lastchk([_|Xs], R) :- lastchk(Xs, R).

initchk([_], []) :- !.
initchk([X|Xs], [X|R]) :- initchk(Xs, R).

map(_, [], []).
map(F, [X|Xs], [Fx|R]) :- call(F, X, Fx), map(F, Xs, R).

filter(F, Xs, R) :- findall(X, (member(X, Xs), call(F, X)), R).

reduce(_, Z, [], Z).
reduce(F, Z, [X|Xs], R) :- reduce(F, Z, Xs, Aux), call(F, X, Aux, R).
