slice(L, 1, N, R) :-
  take(L, N, R),
  !.
slice([_ | L], S, E, R) :-
  S2 is S - 1,
  E2 is E - 1,
  slice(L, S2, E2, R).

take(_, 0, []) :- !.
take([H | L], N, [H | R]) :-
  N2 is N - 1,
  take(L, N2, R).
