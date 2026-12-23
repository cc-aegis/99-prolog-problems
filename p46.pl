:- module(p46, [and/2, or/2, nand/2, nor/2, impl/2, equ/2, (table)/3]).

and(X, Y) :-
  X,
  Y.

or(X, Y) :-
  X;
  Y.

nand(X, Y) :-
  \+ X;
  \+ Y.

nor(X, Y) :-
  \+ X,
  \+ Y.

xor(X, Y) :-
  (X, \+ Y);
  (\+ X, Y).

impl(X, Y) :-
  \+ X;
  Y.

equ(X, Y) :-
  (X, Y);
  (\+ X, \+ Y).

table(X, Y, Expr) :-
  member(X, [true, fail]),
  member(Y, [true, fail]),
	(call(Expr) -> Result = true; Result = fail),
	format('~w ~w ~w~n', [X, Y, Result]),
	fail.
table(_, _, _).
