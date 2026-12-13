shortest([X], X, []) :- !.
shortest([Head | Tail], TailShortest, [Head | TailWithout]) :-
  shortest(Tail, TailShortest, TailWithout),
  length(Head, HeadLength),
  length(TailShortest, TailShortestLength),
  TailShortestLength < HeadLength,
  !.
shortest([Head | Tail], Head, Tail).

lsort([], []) :- !.
lsort(L, [Shortest | Rest]) :-
  shortest(L, Shortest, WithoutShortest),
  lsort(WithoutShortest, Rest).

group_equal_length([], []) :- !.
group_equal_length([Head | Tail], [[Head, GroupH | GroupT] | Groups]) :-
  group_equal_length(Tail, [[GroupH | GroupT] | Groups]),
  length(Head, L1),
  length(GroupH, L2),
  L1 =:= L2,
  !.
group_equal_length([Head | Tail], [[Head] | GroupTail]) :-
  group_equal_length(Tail, GroupTail).

lfsort(Lists, Result) :-
  lsort(Lists, ListsByLength),
  group_equal_length(ListsByLength, GroupsByLength),
  lsort(GroupsByLength, SortedGroupsByLength),
  append(SortedGroupsByLength, Result).
