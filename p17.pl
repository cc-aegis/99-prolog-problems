split(L, 0, [], L) :- !.
split([H | T], N, [H | TFirst], TSecond) :-
    N2 is N - 1,
    split(T, N2, TFirst, TSecond).
