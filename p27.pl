combination(0, L, [], L) :- !.
combination(N, [H | Tail], [H | Result], Remainder) :-
  N2 is N - 1,
  combination(N2, Tail, Result, Remainder).
combination(N, [H | Tail], Result, [H | Remainder]) :-
  combination(N, Tail, Result, Remainder).

group3(A, G1, G2, G3) :-
  combination(2, A, G1, A2),
  combination(3, A2, G2, A3),
  combination(4, A3, G3, []).

group([], [], []).
group(A, [Size | Sizes], [Group | Groups]) :-
  combination(Size, A, Group, A2),
  group(A2, Sizes, Groups).
