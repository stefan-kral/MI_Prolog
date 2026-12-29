import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
P=['0','1','12','007','9','.','.','e','E','e10','-','+',' ',"'",'x','b','o','a','f','_','\\n','0x','0b','0\'','1.5','1.0e','\\\\','\\t','/**/','%','inf','nan','z',"''",'(',')','4611686018427387904','99999999999999999999','e400','-0','.0','1.0']
print(':- set_prolog_flag(double_quotes,codes).')
for k in range(N): print("t(%d,'%s')."%(k,''.join(r.choice(P) for _ in range(r.randint(1,5))).replace("'","\\'")))
print(r'''
g(1,A,N) :- atom_codes(A,Cs), number_codes(N,Cs).
g(2,A,N) :- atom_chars(A,Cs), number_chars(N,Cs).
g(3,A,N) :- atom_codes(A,Cs), atom_codes(B,Cs), ( B == A -> N = B ; N = differs ).
g(4,A,N) :- atom_length(A,N).
run :- t(K,A), m(M,[1,2,3,4]), catch((g(M,A,N)->R=N;R=no),error(E,_),(E=..[F|_],R=F)), write(K), write(' '), write(M), write(' '), writeq(R), nl, fail.
run.
m(X,[X|_]). m(X,[_|L]) :- m(X,L).''')
