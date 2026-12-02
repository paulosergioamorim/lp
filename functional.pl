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

len([], 0).
len([_|Xs], N) :- len(Xs, M), N is M + 1.

take(0, _, []).
take(N, [X|Xs], [X|R]) :- N > 0, M is N - 1, take(M, Xs, R).

drop(0, Xs, Xs).
drop(N, [_|Xs], R) :- N > 0, M is N - 1, drop(M, Xs, R).

takeWhile(_, [], []).
takeWhile(P, [X|Xs], [X|R]) :- call(P, X), !, takeWhile(P, Xs, R).
takeWhile(P, [X|_], []) :- \+ call(P, X).

dropWhile(_, [], []).
dropWhile(P, [X|Xs], R) :- call(P, X), !, dropWhile(P, Xs, R).
dropWhile(P, [X|Xs], [X|Xs]) :- \+ call(P, X).

span(P, Xs, [A, B]) :- takeWhile(P, Xs, A), dropWhile(P, Xs, B).
