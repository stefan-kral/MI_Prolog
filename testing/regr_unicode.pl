% -*- prolog -*-
% Text is UTF-8, a character is a code: comments, quoted items, 0'c, escape
% sequences, atom builtins, character I/O, writeq, format, names and variables
% without quotes.  Umlaute: ä ö ü ß.
/* also here: Käse € 😀 中文 */

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(atoms)).
:- use_module(library(termio)).
:- use_module(library(compat)).
:- use_module(library(file_systems)).

:- set_prolog_flag(double_quotes, chars).

uc_all(T, G, L) :- findall(T, G, L0), L0 == L.
uc_err(G, E) :- catch((G, fail), error(E0,_), true), E0 = E.
uc_out(G, A) :- with_output_to(atom(A), G).

% ---- reading: these are the codes
:- atom_codes('Käse', L), L == [75,228,115,101].
:- X = "aä€😀", X == [a,'ä','€','😀'].
:- L = [0'ä, 0'€, 0'😀, 0'a], L == [228, 8364, 128512, 97].
:- '\xe4\' == 'ä', '\344\' == 'ä', '\x20AC\' == '€', '\x1F600\' == '😀'.
:- X = 0'\x20AC\, X =:= 8364.
:- atom_codes('\0\\x7f\\x80\\x7ff\\x800\\xffff\\x10000\\x10ffff\', L), L == [0,127,128,2047,2048,65535,65536,1114111].
:- uc_err(read_from_atom('\'\\xd800\\\'.', _), syntax_error(_)) -> true ; uc_err(read_from_atom('\'\\xd800\\\'.', _), representation_error(_)).
:- uc_err(read_from_atom('\'\\x110000\\\'.', _), _).
:- uc_err(read_from_atom('a \x20AC\ b.', _), syntax_error(_)).           % no letter: not without quotes
:- read_from_atom('\'ä\'(\'€\') .', T), T =.. [F,A], F == 'ä', A == '€'.
:- set_prolog_flag(double_quotes, codes), read_from_atom('"ä€" .', T), T == [228,8364], set_prolog_flag(double_quotes, chars).
:- set_prolog_flag(double_quotes, atom), read_from_atom('"ä€" .', T), T == 'ä€', set_prolog_flag(double_quotes, chars).

% ---- atoms
:- atom_length('Käse', 4), atom_length('😀', N), N == 1, atom_length('', 0).
:- atom_chars('Käse', L), L == ['K','ä',s,e], atom_chars(A, L), A == 'Käse'.
:- atom_chars(A, [a|"ä€"]), A == 'aä€', atom_chars('aä€', [X,Y,Z]), X-Y-Z == a-'ä'-'€', \+ atom_chars('aä€', [_,_]), \+ atom_chars('aä€', [_,_,_,_|_]).
:- atom_codes(A, [228,8364,128512]), A == 'ä€😀', atom_codes(A, [X|Y]), X == 228, Y == [8364,128512].
:- atom_codes(A, [195,164]), atom_length(A, 2), A \== 'ä'.
:- uc_all(X, (member(C, ['ä','€','😀',a]), char_code(C, X)), [228,8364,128512,97]).
:- uc_all(X, (member(C, [228,8364,128512,97]), char_code(X, C)), ['ä','€','😀',a]).
:- char_code('ä', 228), \+ char_code('ä', 195).
:- uc_err(char_code(_, 0xd800), representation_error(character_code)), uc_err(char_code(_, 0xdfff), representation_error(character_code)).
:- uc_err(char_code(_, 0x110000), representation_error(character_code)), uc_err(char_code(_, -1), representation_error(character_code)).
:- char_code(C, 0xd7ff), char_code(D, 0xe000), atom_length(C, 1), atom_length(D, 1).
:- X = 100000000000000000000, uc_err(atom_codes(_, [X]), representation_error(character_code)).
:- uc_err(char_code('ää', _), type_error(character, 'ää')), uc_err(atom_chars(_, [a,'äb']), type_error(character, 'äb')).
:- uc_all(P-L-Q-S, sub_atom('aä€',P,L,Q,S),
          [0-0-3-'',0-1-2-a,0-2-1-'aä',0-3-0-'aä€',1-0-2-'',1-1-1-'ä',1-2-0-'ä€',2-0-1-'',2-1-0-'€',3-0-0-'']).
:- uc_all(P-L-Q, sub_atom('ä€äxä',P,L,Q,'ä'), [0-1-4,2-1-2,4-1-0]).
:- uc_all(P-Q, sub_atom('äää',P,_,Q,'ää'), [0-1,1-0]).
:- uc_all(S-Q, sub_atom('Käse',1,2,Q,S), ['äs'-1]), uc_all(S-P, sub_atom('Käse',P,2,1,S), ['äs'-1]).
:- uc_all(P-L, sub_atom('Käse',P,L,0,'äse'), [1-3]), uc_all(L-Q, sub_atom('Käse',1,L,Q,'äse'), [3-0]).
:- \+ sub_atom('Käse',2,_,_,'äse'), \+ sub_atom('Käse',_,_,1,'äse'), \+ sub_atom(ab,1,_,_,abcdef), \+ sub_atom(ab,_,_,1,abcdef), \+ sub_atom(ab,_,_,_,'ä').
:- uc_all(P-S, atom_concat(P,S,'aä€'), [''-'aä€',a-'ä€','aä'-'€','aä€'-'']).
:- uc_all(P, atom_concat(P,'€','aä€'), ['aä']), uc_all(P, atom_concat('aä',P,'aä€'), ['€']), atom_concat('ä','€',X), X == 'ä€'.
:- uc_all(P, atom_prefix('aä€',P), ['',a,'aä','aä€']), uc_all(P, atom_suffix('aä€',P), ['','€','ä€','aä€']), uc_all(P, atom_suffix('abc',P), ['',c,bc,abc]).
:- uc_all(P, atom_split_sub('a€bä€c','€',P), [a,'bä',c]).
:- msort(['z','ä','€','😀','Z',b,'\xffff\'], L), L == ['Z',b,z,'ä','€','\xffff\','😀'], 'ä' @> z.
:- X is "ä" + 0, X == 228, Y is [8364], Y == 8364.
:- name(X, [228,49]), X == 'ä1', name('ä€', L), L == [228,8364].
:- uc_err(number_codes(_, [228]), syntax_error(_)), uc_err(number_chars(_, ['1','€']), syntax_error(_)).
:- number_chars(N, ['0','''','ä']), N == 228.

% ---- the same as with lists of characters, for texts of all kinds
uc_text(0, _, []) :- !.
uc_text(N, S, [C|Cs]) :- S1 is (S*1103515245+12345) mod 2147483648, K is (S1 >> 8) mod 11, uc_char(K, C), N1 is N-1, uc_text(N1, S1, Cs).
uc_char(0, a). uc_char(1, b). uc_char(2, 'ä'). uc_char(3, '€'). uc_char(4, '😀'). uc_char(5, ' '). uc_char(6, '''').
uc_char(7, '\\'). uc_char(8, '\x85\'). uc_char(9, 'ß'). uc_char(10, '\xfeff\').
uc_check(N, S) :-
    uc_text(N, S, Cs), atom_chars(A, Cs), atom_length(A, N), atom_chars(A, Cs2), Cs2 == Cs,
    findall(C, (member(X,Cs),char_code(X,C)), Os), atom_codes(A, Os2), Os2 == Os, atom_codes(A2, Os), A2 == A,
    findall(P-L-Q-Ss, (append(Pre,R,Cs), append(Sub,Post,R), length(Pre,P), length(Sub,L), length(Post,Q), atom_chars(Ss,Sub)), All),
    findall(P-L-Q-Ss, sub_atom(A,P,L,Q,Ss), All2), All2 == All,
    \+ ( member(P-L-Q-Ss, All), \+ ( sub_atom(A,P,L,_,X1), X1 == Ss, sub_atom(A,_,L,Q,X2), X2 == Ss, sub_atom(A,P,_,Q,X3), X3 == Ss,
         sub_atom(A,P,L1,Q1,Ss), L1-Q1 == L-Q, sub_atom(A,P2,L2,Q,Ss), P2-L2 == P-L,
         findall(P3, member(P3-_-_-Ss, All), Ps), findall(P3-Q3, sub_atom(A,P3,_,Q3,Ss), Pq), findall(P3, member(P3-_,Pq), Ps2), Ps2 == Ps ) ),
    writeq_to_atom(W, f(A,[A|x],-(A),"x",Cs)), atom_concat(W, ' .', W1), read_from_atom(W1, T), T == f(A,[A|x],-(A),"x",Cs),
    write_canonical_to_atom(W2, A), \+ sub_atom(W2,_,_,_,'\x85\'), \+ sub_atom(W2,_,_,_,'\xfeff\').
:- \+ ( between(1, 1000, S), N is S mod 9, \+ uc_check(N, S) ).

% ---- writing
:- writeq_to_atom(A, ['ä','Ä','€',f('ß')]), A == '[ä,\'Ä\',\'€\',f(ß)]'.
:- uc_all(A, (member(X, [αβγ,'Γβα',中文,'äb','ab中','x²','ǅx','a b','αβ γ','Äb','α-β','α€','²a','€','a\xb7\','a\x301\','\x301\a','_ä','1ä']), writeq_to_atom(A, X)),
     [αβγ,'\'Γβα\'',中文,äb,ab中,x²,'\'ǅx\'','\'a b\'','\'αβ γ\'','\'Äb\'','\'α-β\'','\'α€\'','\'²a\'','\'€\'','\'a\xb7\\'','a\x301\','\'\x301\a\'','\'_ä\'','\'1ä\'']).
% what cannot be seen: control and format characters, spaces
:- writeq_to_atom(A, 'a\xa0\\xad\\x200b\\x202e\\x3000\b'), A == '\'a\\xa0\\\\xad\\\\x200b\\\\x202e\\\\x3000\\b\''.
:- writeq_to_atom(A, 'x\x85\y\xfeff\\n'), A == '\'x\\x85\\y\\xfeff\\\\n\''.
:- write_to_atom(A, ['ä',- 'ä',1-'€']), A == '[ä,-ä,1-€]'.
:- op(700, xfx, 'größer'), write_to_atom(A, 'größer'(a,'ä')), A == 'a größer ä', read_from_atom('x \'größer\' y .', T), T == 'größer'(x,y), op(0, xfx, 'größer').
:- format(atom(A), "~a~w~s~c~2c|", ['ä','ö',"üß",8364,228]), A == 'äöüß€ää|'.
:- format(atom(A), "~`─t~w~10||~n~t~w~5|", ['ä','€']), A == '─────────ä|\n    €'.
:- format(chars(L), "ä€", []), L == ['ä','€'], format(codes(L1), "ä€", []), L1 == [228,8364], format(codes(L2,[1]), "ä€", []), L2 == [228,8364,1], format(chars(L3,T), "ä€", []), T = [], L3 == ['ä','€'].
:- uc_out((put_char('ä'), put_code(8364), put_char('😀')), A), A == 'ä€😀'.
:- uc_out((write('äöü'), format("~t~w~6|", [x])), A), A == 'äöü  x'.
:- uc_err(put_char('ää'), type_error(character,_)), uc_err(put_code(0xd800), representation_error(character_code)).

% ---- names and variables without quotes
:- op(700, xfx, größer).
:- op(200, fy, γ).
käse(emmentaler, 'Schweiz').
käse(gorgonzola, italien).
größer(X, Y) :- X > Y.
längster([], Länge, Länge).
längster([Wort|Wörter], L0, Länge) :- atom_length(Wort, L1), ( L1 größer L0 -> Neu = L1 ; Neu = L0 ), längster(Wörter, Neu, Länge).
地址(東京, 日本).
всё(Мир, Мир).
:- findall(Käse, käse(Käse,_), Sorten), Sorten == [emmentaler,gorgonzola], längster([äöü,x,straße], 0, Länge), Länge == 6.
:- 地址(X, 日本), X == '東京', всё(мир, Y), Y == 'мир', atom(中), atom(ª), var(_ä), var(Ä), var(Straße2ß_).
:- read_from_atom('f(Ä, ä, Äb, _ß, Ä, \x1c5\x) .', f(A,B,C,D,E,F)), var(A), B == 'ä', var(C), var(D), A == E, A \== C, var(F).
:- uc_all(A, (member(T, [größer(x,δ), γ(δ), γ(γ(1)), mod(δ,ε), -(δ), 1-ä, [ä|ö], {ü}, ä:b, größer(1,2), γ('Ä'), \+ ä]), writeq_to_atom(A, T)),
     ['x größer δ','γ δ','γ γ 1','δ mod ε','-δ','1-ä','[ä|ö]','{ü}','ä:b','1 größer 2','γ\'Ä\'','\\+ä']).
:- \+ ( member(T, ['€', 'a€', '→', '²', 'x\xa0\y', '\x301\', '\x200b\']), atom_concat(T, ' .', T1), \+ uc_err(read_from_atom(T1, _), syntax_error(_)) ).
:- op(0, xfx, größer), op(0, fy, γ).

% ---- files
uc_file('/tmp/mi_regr_unicode_ä€.tmp').
uc_bytes(L) :- uc_file(F), open(F, write, S, [type(binary)]), ( member(B, L), put_byte(S, B), fail ; true ), close(S).
uc_read(S, L) :- catch(get_code(S, C), error(E,_), C = E), ( C == -1 -> L = [] ; L = [C|L1], uc_read(S, L1) ).
uc_codes(L) :- uc_file(F), open(F, read, S), uc_read(S, L), close(S).
:- uc_file(F), open(F, write, S), put_char(S, 'ä'), put_code(S, 8364), write(S, '😀'), nl(S), close(S),
   open(F, read, S1, [type(binary)]), findall(B, (repeat, get_byte(S1, B), ( B == -1 -> ! ; true )), Bs), close(S1),
   Bs == [195,164,226,130,172,240,159,152,128,10,-1].
:- uc_codes(L), L == [228,8364,128512,10].
:- uc_file(F), open(F, read, S), peek_char(S,A), peek_code(S,B), get_char(S,C), peek_code(S,D), peek_char(S,D1), get_code(S,E), get_char(S,'😀'), peek_char(S,G), get_char(S,'\n'), peek_char(S,H), get_char(S,H), close(S),
   [A,B,C,D,D1,E,G,H] == ['ä',228,'ä',8364,'€',8364,'\n',end_of_file].
% bytes that are no UTF-8: an error for each piece, and reading goes on after it
:- E = representation_error(character), uc_bytes([97,228,98,128,255,195,195,164,226,130,99,192,128,237,160,128,244,144,128,128,97,226]), uc_codes(L0),
   findall(X, (member(X, L0), integer(X)), L), L == [97,98,228,99,97], length(L0, N), N > 9, \+ ( member(X, L0), \+ integer(X), X \== E ).
:- E = representation_error(character), uc_bytes([228,97]), uc_file(F), open(F, read, S), uc_err(peek_char(S,_), E), uc_err(peek_char(S,_), E), uc_err(get_char(S,_), E), get_char(S, C), close(S), C == a.
% a source with byte order mark, Latin-1 in a comment (allowed), in an atom (that clause is lost), and what follows
uc_source(T) :- uc_file(F), atom_codes(T, Cs), findall(B, (member(C, Cs), uc_byte(C, B)), Bs), uc_bytes(Bs), open(F, read, S), uc_terms(S, L), close(S), retractall(uc_got(_)), assertz(uc_got(L)).
uc_byte(C, B) :- C < 128, !, B = C.
uc_byte(0xfeff, B) :- !, member(B, [239,187,191]).
uc_byte(C, C).                                                                                % Latin-1
uc_terms(S, L) :- catch(read(S, T), error(E,_), T = E), ( T == end_of_file -> L = [] ; T = syntax_error(_) -> L = [bad|L1], uc_terms(S, L1) ; L = [T|L1], uc_terms(S, L1) ).
:- dynamic(uc_got/1).
:- uc_source('\xfeff\a. % \xe4\\nb. /* \xe4\\xfc\ */ c.\n\'x\xe4\y\'. d.\ne(\xe4\). f.\n'), uc_got(L), L == [a,b,c,bad,d,bad,f].
% file names: ? and [...] stand for one character
:- uc_all(P, ( member(P, ['mi_regr_unicode_??.tmp','mi_regr_unicode_[à-ö]*','mi_regr_unicode_?.tmp','mi_regr_unicode_[!ä]*','mi_regr_unicode_ä[€].tmp']),
               file_member_of_directory('/tmp', P, _, _) ), ['mi_regr_unicode_??.tmp','mi_regr_unicode_[à-ö]*','mi_regr_unicode_ä[€].tmp']).
:- uc_file(F), delete_file(F).

% ---- jitted
uc_j1('Käse', "ä€", 0'ß, 'Größe'(x)).
uc_j2('ä', 1). uc_j2('€', 2). uc_j2('😀', 3). uc_j2(b, 4). uc_j2('ö', 5). uc_j2('ß', 6).
'uc_größe'(X, N) :- atom_length(X, N), N > 1.
'uc_größe'('€', 'ä').
'uc_größ€'('ä').
uc_j3(A, R) :- atom_chars(A, [C|_]), char_code(C, N), atom_codes(B, [N,N]), ( uc_j2(C, K) -> true ; K = none ), sub_atom(A, 0, 1, _, D), atom_length(A, L), R = r(C,N,B,K,D,L).
uc_jit(L) :- findall(X, ( uc_j1(A,B,C,D), X = [A,B,C,D] ; member(Y,['ä',b,'ß','€€','😀x','ø']), ( X = Y ; uc_j2(Y,X) ; uc_j3(Y,X) ; 'uc_größe'(Y,X) ) ; 'uc_größ€'(X) ), L).
:- uc_jit(L1), length(L1, N), N > 15, mi_jit:compile_all, uc_jit(L2), L1 == L2.
