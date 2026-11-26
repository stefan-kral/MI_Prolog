
list_subseqs([],[]).
list_subseqs(Es, [Xs|Xss]) :-
%    append(Xs,Ys,Es),
    Es = [_|_],
    append_split(Xs,Ys,Es),
    Xs = [X|_],
    list_subseqs(Ys,Xss).


% variant #2: DCG

seq([]) --> [].
seq([X|Xs]) --> [X], seq(Xs).

subseqs([]) --> [].
subseqs([[X|Xs]|Xss]) --> [X], seq(Xs), subseqs(Xss).
