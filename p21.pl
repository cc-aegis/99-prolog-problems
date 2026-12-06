insert_at(H, T, 1, [H | T]) :- !.
insert_at(X, [H | L], N, [H | R]) :-
  N2 is N - 1,
  insert_at(X, L, N2, R).
