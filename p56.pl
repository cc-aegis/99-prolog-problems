:- module(p56, [symmetric/1]).

symmetric(nil) :- !.
symmetric(t(_, Lhs, Rhs)) :-
  mirror(Lhs, Rhs).

mirror(nil, nil) :- !.
mirror(t(_, Lhs1, Rhs1), t(_, Lhs2, Rhs2)) :-
  mirror(Lhs1, Rhs2),
  mirror(Lhs2, Rhs1).
