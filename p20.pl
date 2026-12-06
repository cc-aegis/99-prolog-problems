remove_at(H, [H | T], 0, T) :- !.
remove_at(X, [H | L], N, [H | R]) :-
  N2 is N - 1,
  remove_at(X, L, N2, R).
