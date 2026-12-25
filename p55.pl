:- module(p55, [cbal_tree/2]).

cbal_tree(0, nil) :- !.
cbal_tree(N, t(x, Lhs, Rhs)) :-
  D is N - 1,
  split(D, H1, H2),
  cbal_tree(H1, Lhs),
  cbal_tree(H2, Rhs).

split(N, H1, H2) :-
  0 is N mod 2,
  H1 is N // 2,
  H2 is N // 2,
  !.
split(N, H1, H2) :-
  H1 is N // 2,
  H2 is H1 + 1.
split(N, H1, H2) :-
  H2 is N // 2,
  H1 is H2 + 1.
