split(L, 0, [], L) :- !.
split([H | T], N, [H | TFirst], TSecond) :-
  N2 is N - 1,
  split(T, N2, TFirst, TSecond).

rotate(List, N, Result) :-
  length(List, L),
  N2 is N mod L,
  split(List, N2, First, Second),
  append(Second, First, Result).
