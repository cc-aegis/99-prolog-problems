:- use_module(p55).
:- use_module(p56).

sym_cbal_trees(N, Ts) :-
  findall(T, sym_cbal_tree(N, T), Ts).

sym_cbal_tree(N, T) :-
  cbal_tree(N, T),
  symmetric(T).

count_sym_cbal_trees(N, K) :-
  sym_cbal_trees(N, Ts),
  length(Ts, K).
