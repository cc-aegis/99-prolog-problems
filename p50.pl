huffman(Fs, Hs) :-
  construct_huffman_tree(Fs, Tree),
  generate_huffman_codes("", Tree, Hs).

generate_huffman_codes(Prefix, branch(X, Y), Hs) :-
string_concat(Prefix, "0", PrefixX),
string_concat(Prefix, "1", PrefixY),
  generate_huffman_codes(PrefixX, X, HsX),
  generate_huffman_codes(PrefixY, Y, HsY),
  append(HsX, HsY, Hs),
  !.
generate_huffman_codes(Prefix, X, [hc(X, Prefix)]).

construct_huffman_tree([fr(X, _)], X).
construct_huffman_tree(Xs, Result) :-
  take_least_freq(Xs, fr(A, AFreq), Xs2),
  take_least_freq(Xs2, fr(B, BFreq), Xs3),
  FreqSum is AFreq + BFreq,
  NextIter = [fr(branch(A, B), FreqSum) | Xs3],
  construct_huffman_tree(NextIter, Result).

take_least_freq([F], F, []) :- !.
take_least_freq([fr(Atom, Freq) | Tail], fr(Atom, Freq), Tail) :-
  take_least_freq(Tail, fr(_, TailFreq), _),
  TailFreq > Freq,
  !.
take_least_freq([Head | Tail], Min, [Head | Rem]) :-
  take_least_freq(Tail, Min, Rem).
