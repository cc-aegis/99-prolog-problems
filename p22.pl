range(X, X, [X]) :- !.
range(Start, End, [Start | Rest]) :-
  Next is Start + 1,
  range(Next, End, Rest).
