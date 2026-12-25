hbal_tree(0, nil) :- !.
hbal_tree(1, t(x, nil, nil)) :- !.
hbal_tree(N, t(x, Lhs, Rhs)) :-
  NDec is N - 1,
  hbal_tree(NDec, Lhs),
  hbal_tree(NDec, Rhs).
hbal_tree(N, t(x, Lhs, Rhs)) :-
  NDec is N - 1,
  NTwDec is N - 2,
  hbal_tree(NDec, Lhs),
  hbal_tree(NTwDec, Rhs).
hbal_tree(N, t(x, Lhs, Rhs)) :-
  NDec is N - 1,
  NTwDec is N - 2,
  hbal_tree(NTwDec, Lhs),
  hbal_tree(NDec, Rhs).
