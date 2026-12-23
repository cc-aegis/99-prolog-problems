:- use_module(p47).

table(XYZ, Expr) :-
  members(XYZ, [true, fail]),
	(call(Expr) -> Result = true; Result = fail),
	format_all(XYZ),
	format('~w~n', [Result]),
	fail.
table(_, _).

members([], _) :- !.
members([Head | Tail], Collection) :-
  member(Head, Collection),
  members(Tail, Collection).

format_all([]) :- !.
format_all([Head | Tail]) :-
  format('~w ', Head),
  format_all(Tail).
