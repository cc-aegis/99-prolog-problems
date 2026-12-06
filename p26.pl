combination(0, _, []) :- !.
combination(N, [H | Tail], [H | Result]) :-
  N2 is N - 1,
  combination(N2, Tail, Result).
combination(N, [_ | Tail], Result) :-
  combination(N, Tail, Result).
