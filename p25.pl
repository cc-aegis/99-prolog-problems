range(X, X, [X]) :- !.
range(Start, End, [Start | Rest]) :-
  Next is Start + 1,
  range(Next, End, Rest).

remove_at(H, [H | T], 0, T) :- !.
remove_at(X, [H | L], N, [H | R]) :-
  N2 is N - 1,
  remove_at(X, L, N2, R).

rnd_select(_, 0, []) :- !.
rnd_select(Alphabet, N, [Random | RandomRest]) :-
  length(Alphabet, L),
  random(0, L, Idx),
  remove_at(Random, Alphabet, Idx, AlphabetRem),
  N2 is N - 1,
  rnd_select(AlphabetRem, N2, RandomRest).

rnd_permu(List, Result) :-
  length(List, Len),
  rnd_select(List, Len, Result).
