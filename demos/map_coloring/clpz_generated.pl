
parse_clpz(A,_) :-
   cyclic_term(A),
   !,
   domain_error(clpz_expression,A).

parse_clpz(A,B) :-
   var(A),
   !,
   non_monotonic(A),
   constrain_to_integer(A),
   A=B.

parse_clpz(A,B) :-
   integer(A),
   !,
   B=A.

parse_clpz(?(A),B) :-
   !,
   must_be_fd_integer(A),
   B=A.

parse_clpz(#A,B) :-
   !,
   must_be_fd_integer(A),
   B=A.

parse_clpz(A+B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pplus(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A,B) :-
   power_var_num(A,C,D),
   !,
   make_propagator(pexp(C,D,B),E),
   init_propagator(C,E),
   init_propagator(D,E),
   init_propagator(B,E),
   trigger_once(E).

parse_clpz(A*B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(ptimes(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A-B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pplus(C,E,D),F),
   init_propagator(C,F),
   init_propagator(E,F),
   init_propagator(D,F),
   trigger_once(F).

parse_clpz(-A,B) :-
   !,
   parse_clpz(A,C),
   make_propagator(ptimes(-1,C,B),D),
   init_propagator(C,D),
   init_propagator(B,D),
   trigger_once(D).

parse_clpz(max(A,B),C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   D#=< #C,
   E#=<C,
   make_propagator(pmax(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(min(A,B),C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   D#>= #C,
   E#>=C,
   make_propagator(pmin(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A mod B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   E#\=0,
   make_propagator(pmod(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A rem B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   E#\=0,
   make_propagator(prem(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(abs(A),B) :-
   !,
   parse_clpz(A,C),
   #B#>=0,
   make_propagator(pabs(C,B),D),
   init_propagator(C,D),
   init_propagator(B,D),
   trigger_once(D).

parse_clpz(A/B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   E#\=0,
   make_propagator(prdiv(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A//B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   E#\=0,
   make_propagator(ptzdiv(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A div B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   #C#=(D-D mod E)//E.

parse_clpz(A^B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pexp(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(\A,B) :-
   !,
   parse_clpz(A,C),
   make_propagator(pfunction(\,C,B),D),
   init_propagator(C,D),
   init_propagator(B,D),
   trigger_once(D).

parse_clpz(msb(A),B) :-
   !,
   parse_clpz(A,C),
   make_propagator(pfunction(msb,C,B),D),
   init_propagator(C,D),
   init_propagator(B,D),
   trigger_once(D).

parse_clpz(lsb(A),B) :-
   !,
   parse_clpz(A,C),
   make_propagator(pfunction(lsb,C,B),D),
   init_propagator(C,D),
   init_propagator(B,D),
   trigger_once(D).

parse_clpz(popcount(A),B) :-
   !,
   parse_clpz(A,C),
   make_propagator(pfunction(popcount,C,B),D),
   init_propagator(C,D),
   init_propagator(B,D),
   trigger_once(D).

parse_clpz(A<<B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pfunction(<<,D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A>>B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pfunction(>>,D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A/\B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pfunction(/\,D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A\/B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pfunction(\/,D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(xor(A,B),C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pfunction(xor,D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(A,_) :-
   true,
   !,
   domain_error(clpz_expression,A).

parse_reified_clpz(A,_,B,C,D) :-
   cyclic_term(A),
   C=E,
   !,
   E=F,
   domain_error(clpz_expression,A),
   F=G,
   a(B,G,D).

parse_reified_clpz(A,B,C,D,E) :-
   var(A),
   D=F,
   !,
   F=G,
   non_monotonic(A),
   G=H,
   constrain_to_integer(A),
   H=I,
   B=A,
   I=J,
   C=1,
   J=K,
   a(C,K,E).

parse_reified_clpz(A,B,C,D,E) :-
   integer(A),
   D=F,
   !,
   F=G,
   B=A,
   G=H,
   C=1,
   H=I,
   a(C,I,E).

parse_reified_clpz(?(A),B,C,D,E) :-
   !,
   D=F,
   must_be_fd_integer(A),
   F=G,
   B=A,
   G=H,
   C=1,
   H=I,
   a(C,I,E).

parse_reified_clpz(#A,B,C,D,E) :-
   !,
   D=F,
   must_be_fd_integer(A),
   F=G,
   B=A,
   G=H,
   C=1,
   H=I,
   a(C,I,E).

parse_reified_clpz(A+B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pplus(H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(A*B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(ptimes(H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(A-B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pplus(C,K,H),X),
   O=Y,
   init_propagator(C,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(H,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(-A,B,C,D,E) :-
   !,
   D=F,
   parse_reified_clpz(A,G,H,F,I),
   C=H,
   I=J,
   make_propagator(ptimes(-1,G,B),K),
   J=L,
   init_propagator(G,K),
   L=M,
   init_propagator(B,K),
   M=N,
   trigger_once(K),
   N=O,
   (  propagator_state(K,P),
      get_mutable(dead,P),
      O=Q
   -> Q=R
   ;  O=[p(K)|R]
   ),
   a(B,R,S),
   a(C,S,E).

parse_reified_clpz(max(A,B),C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pgeq(C,H),X),
   O=Y,
   init_propagator(C,X),
   Y=Z,
   init_propagator(H,X),
   Z=AA,
   trigger_once(X),
   AA=AB,
   (  propagator_state(X,AC),
      get_mutable(dead,AC),
      AB=AD
   -> AD=AE
   ;  AB=[p(X)|AE]
   ),
   make_propagator(pgeq(C,K),AF),
   AE=AG,
   init_propagator(C,AF),
   AG=AH,
   init_propagator(K,AF),
   AH=AI,
   trigger_once(AF),
   AI=AJ,
   (  propagator_state(AF,AK),
      get_mutable(dead,AK),
      AJ=AL
   -> AL=AM
   ;  AJ=[p(AF)|AM]
   ),
   make_propagator(pmax(H,K,C),AN),
   AM=AO,
   init_propagator(H,AN),
   AO=AP,
   init_propagator(K,AN),
   AP=AQ,
   init_propagator(C,AN),
   AQ=AR,
   trigger_once(AN),
   AR=AS,
   (  propagator_state(AN,AT),
      get_mutable(dead,AT),
      AS=AU
   -> AU=AV
   ;  AS=[p(AN)|AV]
   ),
   a(H,K,C,AV,AW),
   a(D,AW,F).

parse_reified_clpz(min(A,B),C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pgeq(H,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(C,X),
   Z=AA,
   trigger_once(X),
   AA=AB,
   (  propagator_state(X,AC),
      get_mutable(dead,AC),
      AB=AD
   -> AD=AE
   ;  AB=[p(X)|AE]
   ),
   make_propagator(pgeq(K,C),AF),
   AE=AG,
   init_propagator(K,AF),
   AG=AH,
   init_propagator(C,AF),
   AH=AI,
   trigger_once(AF),
   AI=AJ,
   (  propagator_state(AF,AK),
      get_mutable(dead,AK),
      AJ=AL
   -> AL=AM
   ;  AJ=[p(AF)|AM]
   ),
   make_propagator(pmin(H,K,C),AN),
   AM=AO,
   init_propagator(H,AN),
   AO=AP,
   init_propagator(K,AN),
   AP=AQ,
   init_propagator(C,AN),
   AQ=AR,
   trigger_once(AN),
   AR=AS,
   (  propagator_state(AN,AT),
      get_mutable(dead,AT),
      AS=AU
   -> AU=AV
   ;  AS=[p(AN)|AV]
   ),
   a(H,K,C,AV,AW),
   a(D,AW,F).

parse_reified_clpz(abs(A),B,C,D,E) :-
   !,
   D=F,
   parse_reified_clpz(A,G,H,F,I),
   #B#>=0,
   I=J,
   C=H,
   J=K,
   make_propagator(pabs(G,B),L),
   K=M,
   init_propagator(G,L),
   M=N,
   init_propagator(B,L),
   N=O,
   trigger_once(L),
   O=P,
   (  propagator_state(L,Q),
      get_mutable(dead,Q),
      P=R
   -> R=S
   ;  P=[p(L)|S]
   ),
   a(G,B,S,T),
   a(C,T,E).

parse_reified_clpz(A/B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,_,G,I),
   parse_reified_clpz(B,J,_,I,K),
   make_propagator(preified_slash(H,J,D,C),L),
   K=M,
   init_propagator(H,L),
   M=N,
   init_propagator(J,L),
   N=O,
   init_propagator(D,L),
   O=P,
   init_propagator(C,L),
   P=Q,
   trigger_once(L),
   Q=R,
   (  propagator_state(L,S),
      get_mutable(dead,S),
      R=T
   -> T=U
   ;  R=[p(L)|U]
   ),
   a(H,J,C,U,V),
   a(D,V,F).

parse_reified_clpz(A//B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> O=1,
      N=P
   ;  make_propagator(reified_and(I,[],L,[],O),Q),
      M=R,
      init_propagator(I,Q),
      R=S,
      init_propagator(L,Q),
      S=T,
      init_propagator(O,Q),
      T=U,
      trigger_once(Q),
      U=V,
      (  propagator_state(Q,W),
         get_mutable(dead,W),
         V=X
      -> X=P
      ;  V=[p(Q)|P]
      )
   ),
   P=[p(Y)|Z],
   make_propagator(ptzdiv(AA,AB,AC),Y),
   Z=AD,
   make_propagator(pskeleton(H,K,AE,[AA,AB,AC]-Y,C,ptzdiv),AF),
   AD=AG,
   init_propagator(H,AF),
   AG=AH,
   init_propagator(K,AF),
   AH=AI,
   init_propagator(AE,AF),
   AI=AJ,
   init_propagator(C,AF),
   AJ=AK,
   trigger_once(AF),
   AK=AL,
   (  propagator_state(AF,AM),
      get_mutable(dead,AM),
      AL=AN
   -> AN=AO
   ;  AL=[p(AF)|AO]
   ),
   make_propagator(reified_and(O,[],AE,[],D),AP),
   AO=AQ,
   init_propagator(O,AP),
   AQ=AR,
   init_propagator(AE,AP),
   AR=AS,
   init_propagator(D,AP),
   AS=AT,
   trigger_once(AP),
   AT=AU,
   (  propagator_state(AP,AV),
      get_mutable(dead,AV),
      AU=AW
   -> AW=AX
   ;  AU=[p(AP)|AX]
   ),
   a(AE,AX,AY),
   a(H,K,C,AY,AZ),
   a(D,AZ,F).

parse_reified_clpz(A div B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> O=1,
      N=P
   ;  make_propagator(reified_and(I,[],L,[],O),Q),
      M=R,
      init_propagator(I,Q),
      R=S,
      init_propagator(L,Q),
      S=T,
      init_propagator(O,Q),
      T=U,
      trigger_once(Q),
      U=V,
      (  propagator_state(Q,W),
         get_mutable(dead,W),
         V=X
      -> X=P
      ;  V=[p(Q)|P]
      )
   ),
   P=[p(Y)|Z],
   make_propagator(pdiv(AA,AB,AC),Y),
   Z=AD,
   make_propagator(pskeleton(H,K,AE,[AA,AB,AC]-Y,C,pdiv),AF),
   AD=AG,
   init_propagator(H,AF),
   AG=AH,
   init_propagator(K,AF),
   AH=AI,
   init_propagator(AE,AF),
   AI=AJ,
   init_propagator(C,AF),
   AJ=AK,
   trigger_once(AF),
   AK=AL,
   (  propagator_state(AF,AM),
      get_mutable(dead,AM),
      AL=AN
   -> AN=AO
   ;  AL=[p(AF)|AO]
   ),
   make_propagator(reified_and(O,[],AE,[],D),AP),
   AO=AQ,
   init_propagator(O,AP),
   AQ=AR,
   init_propagator(AE,AP),
   AR=AS,
   init_propagator(D,AP),
   AS=AT,
   trigger_once(AP),
   AT=AU,
   (  propagator_state(AP,AV),
      get_mutable(dead,AV),
      AU=AW
   -> AW=AX
   ;  AU=[p(AP)|AX]
   ),
   a(AE,AX,AY),
   a(H,K,C,AY,AZ),
   a(D,AZ,F).

parse_reified_clpz(A mod B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> O=1,
      N=P
   ;  make_propagator(reified_and(I,[],L,[],O),Q),
      M=R,
      init_propagator(I,Q),
      R=S,
      init_propagator(L,Q),
      S=T,
      init_propagator(O,Q),
      T=U,
      trigger_once(Q),
      U=V,
      (  propagator_state(Q,W),
         get_mutable(dead,W),
         V=X
      -> X=P
      ;  V=[p(Q)|P]
      )
   ),
   P=[p(Y)|Z],
   make_propagator(pmod(AA,AB,AC),Y),
   Z=AD,
   make_propagator(pskeleton(H,K,AE,[AA,AB,AC]-Y,C,pmod),AF),
   AD=AG,
   init_propagator(H,AF),
   AG=AH,
   init_propagator(K,AF),
   AH=AI,
   init_propagator(AE,AF),
   AI=AJ,
   init_propagator(C,AF),
   AJ=AK,
   trigger_once(AF),
   AK=AL,
   (  propagator_state(AF,AM),
      get_mutable(dead,AM),
      AL=AN
   -> AN=AO
   ;  AL=[p(AF)|AO]
   ),
   make_propagator(reified_and(O,[],AE,[],D),AP),
   AO=AQ,
   init_propagator(O,AP),
   AQ=AR,
   init_propagator(AE,AP),
   AR=AS,
   init_propagator(D,AP),
   AS=AT,
   trigger_once(AP),
   AT=AU,
   (  propagator_state(AP,AV),
      get_mutable(dead,AV),
      AU=AW
   -> AW=AX
   ;  AU=[p(AP)|AX]
   ),
   a(AE,AX,AY),
   a(H,K,C,AY,AZ),
   a(D,AZ,F).

parse_reified_clpz(A rem B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> O=1,
      N=P
   ;  make_propagator(reified_and(I,[],L,[],O),Q),
      M=R,
      init_propagator(I,Q),
      R=S,
      init_propagator(L,Q),
      S=T,
      init_propagator(O,Q),
      T=U,
      trigger_once(Q),
      U=V,
      (  propagator_state(Q,W),
         get_mutable(dead,W),
         V=X
      -> X=P
      ;  V=[p(Q)|P]
      )
   ),
   P=[p(Y)|Z],
   make_propagator(prem(AA,AB,AC),Y),
   Z=AD,
   make_propagator(pskeleton(H,K,AE,[AA,AB,AC]-Y,C,prem),AF),
   AD=AG,
   init_propagator(H,AF),
   AG=AH,
   init_propagator(K,AF),
   AH=AI,
   init_propagator(AE,AF),
   AI=AJ,
   init_propagator(C,AF),
   AJ=AK,
   trigger_once(AF),
   AK=AL,
   (  propagator_state(AF,AM),
      get_mutable(dead,AM),
      AL=AN
   -> AN=AO
   ;  AL=[p(AF)|AO]
   ),
   make_propagator(reified_and(O,[],AE,[],D),AP),
   AO=AQ,
   init_propagator(O,AP),
   AQ=AR,
   init_propagator(AE,AP),
   AR=AS,
   init_propagator(D,AP),
   AS=AT,
   trigger_once(AP),
   AT=AU,
   (  propagator_state(AP,AV),
      get_mutable(dead,AV),
      AU=AW
   -> AW=AX
   ;  AU=[p(AP)|AX]
   ),
   a(AE,AX,AY),
   a(H,K,C,AY,AZ),
   a(D,AZ,F).

parse_reified_clpz(A^B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pexp(H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(\A,B,C,D,E) :-
   !,
   D=F,
   parse_reified_clpz(A,G,H,F,I),
   C=H,
   I=J,
   make_propagator(pfunction(\,G,B),K),
   J=L,
   init_propagator(G,K),
   L=M,
   init_propagator(B,K),
   M=N,
   trigger_once(K),
   N=O,
   (  propagator_state(K,P),
      get_mutable(dead,P),
      O=Q
   -> Q=R
   ;  O=[p(K)|R]
   ),
   a(G,B,R,S),
   a(C,S,E).

parse_reified_clpz(msb(A),B,C,D,E) :-
   !,
   D=F,
   parse_reified_clpz(A,G,H,F,I),
   C=H,
   I=J,
   make_propagator(pfunction(msb,G,B),K),
   J=L,
   init_propagator(G,K),
   L=M,
   init_propagator(B,K),
   M=N,
   trigger_once(K),
   N=O,
   (  propagator_state(K,P),
      get_mutable(dead,P),
      O=Q
   -> Q=R
   ;  O=[p(K)|R]
   ),
   a(G,B,R,S),
   a(C,S,E).

parse_reified_clpz(lsb(A),B,C,D,E) :-
   !,
   D=F,
   parse_reified_clpz(A,G,H,F,I),
   C=H,
   I=J,
   make_propagator(pfunction(lsb,G,B),K),
   J=L,
   init_propagator(G,K),
   L=M,
   init_propagator(B,K),
   M=N,
   trigger_once(K),
   N=O,
   (  propagator_state(K,P),
      get_mutable(dead,P),
      O=Q
   -> Q=R
   ;  O=[p(K)|R]
   ),
   a(G,B,R,S),
   a(C,S,E).

parse_reified_clpz(popcount(A),B,C,D,E) :-
   !,
   D=F,
   parse_reified_clpz(A,G,H,F,I),
   C=H,
   I=J,
   make_propagator(pfunction(popcount,G,B),K),
   J=L,
   init_propagator(G,K),
   L=M,
   init_propagator(B,K),
   M=N,
   trigger_once(K),
   N=O,
   (  propagator_state(K,P),
      get_mutable(dead,P),
      O=Q
   -> Q=R
   ;  O=[p(K)|R]
   ),
   a(G,B,R,S),
   a(C,S,E).

parse_reified_clpz(A<<B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pfunction(<<,H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(A>>B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pfunction(>>,H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(A/\B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pfunction(/\,H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(A\/B,C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pfunction(\/,H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(xor(A,B),C,D,E,F) :-
   !,
   E=G,
   parse_reified_clpz(A,H,I,G,J),
   parse_reified_clpz(B,K,L,J,M),
   (  I==1,
      L==1,
      M=N
   -> D=1,
      N=O
   ;  make_propagator(reified_and(I,[],L,[],D),P),
      M=Q,
      init_propagator(I,P),
      Q=R,
      init_propagator(L,P),
      R=S,
      init_propagator(D,P),
      S=T,
      trigger_once(P),
      T=U,
      (  propagator_state(P,V),
         get_mutable(dead,V),
         U=W
      -> W=O
      ;  U=[p(P)|O]
      )
   ),
   make_propagator(pfunction(xor,H,K,C),X),
   O=Y,
   init_propagator(H,X),
   Y=Z,
   init_propagator(K,X),
   Z=AA,
   init_propagator(C,X),
   AA=AB,
   trigger_once(X),
   AB=AC,
   (  propagator_state(X,AD),
      get_mutable(dead,AD),
      AC=AE
   -> AE=AF
   ;  AC=[p(X)|AF]
   ),
   a(H,K,C,AF,AG),
   a(D,AG,F).

parse_reified_clpz(A,_,B,C,D) :-
   true,
   C=E,
   !,
   E=F,
   domain_error(clpz_expression,A),
   F=G,
   a(B,G,D).

clpz_equal_(A,B) :-
   (  cyclic_term(A)
   -> domain_error(clpz_expression,A)
   ;  cyclic_term(B)
   -> domain_error(clpz_expression,B)
   ;  false
   ).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   (  nonvar(B),
      (  B= ?(E)
      ;  B= #E
      )
   -> must_be_fd_integer(E),
      F=E
   ;  v_or_i(B),
      F=B
   ),
   true,
   !,
   constrain_to_integer(D),
   D=F.

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(pplus(H,J,D),K),
   init_propagator(H,K),
   init_propagator(J,K),
   init_propagator(D,K),
   trigger_once(K).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(pplus(H,J,D),K),
   init_propagator(H,K),
   init_propagator(J,K),
   init_propagator(D,K),
   trigger_once(K).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(pplus(D,J,H),K),
   init_propagator(D,K),
   init_propagator(J,K),
   init_propagator(H,K),
   trigger_once(K).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(pplus(D,J,H),K),
   init_propagator(D,K),
   init_propagator(J,K),
   init_propagator(H,K),
   trigger_once(K).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(ptimes(H,J,D),K),
   init_propagator(H,K),
   init_propagator(J,K),
   init_propagator(D,K),
   trigger_once(K).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(ptimes(H,J,D),K),
   init_propagator(H,K),
   init_propagator(J,K),
   init_propagator(D,K),
   trigger_once(K).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B= -E,
   (  nonvar(E),
      (  E= ?(F)
      ;  E= #F
      )
   -> must_be_fd_integer(F),
      G=F
   ;  v_or_i(E),
      G=E
   ),
   true,
   !,
   make_propagator(ptimes(-1,G,D),H),
   init_propagator(G,H),
   init_propagator(D,H),
   trigger_once(H).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A= -E,
   (  nonvar(E),
      (  E= ?(F)
      ;  E= #F
      )
   -> must_be_fd_integer(F),
      G=F
   ;  v_or_i(E),
      G=E
   ),
   true,
   !,
   make_propagator(ptimes(-1,G,D),H),
   init_propagator(G,H),
   init_propagator(D,H),
   trigger_once(H).

clpz_equal_(A,B) :-
   C=A,
   D=B,
   left_right_linsum_const(C,D,E,F,G),
   !,
   scalar_product_(#=,E,F,G).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E+F,
   nonvar(E),
   E=abs(G),
   (  nonvar(G),
      (  G= ?(H)
      ;  G= #H
      )
   -> must_be_fd_integer(H),
      I=H
   ;  v_or_i(G),
      I=G
   ),
   J=F,
   D==I,
   !,
   parse_clpz(J,K),
   make_propagator(x_eq_abs_plus_v(D,K),L),
   init_propagator(D,L),
   init_propagator(K,L),
   trigger_once(L).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E+F,
   nonvar(E),
   E=abs(G),
   (  nonvar(G),
      (  G= ?(H)
      ;  G= #H
      )
   -> must_be_fd_integer(H),
      I=H
   ;  v_or_i(G),
      I=G
   ),
   J=F,
   D==I,
   !,
   parse_clpz(J,K),
   make_propagator(x_eq_abs_plus_v(D,K),L),
   init_propagator(D,L),
   init_propagator(K,L),
   trigger_once(L).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E-F,
   nonvar(E),
   E=abs(G),
   (  nonvar(G),
      (  G= ?(H)
      ;  G= #H
      )
   -> must_be_fd_integer(H),
      I=H
   ;  v_or_i(G),
      I=G
   ),
   J=F,
   D==I,
   !,
   parse_clpz(-J,K),
   make_propagator(x_eq_abs_plus_v(D,K),L),
   init_propagator(D,L),
   init_propagator(K,L),
   trigger_once(L).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E-F,
   nonvar(E),
   E=abs(G),
   (  nonvar(G),
      (  G= ?(H)
      ;  G= #H
      )
   -> must_be_fd_integer(H),
      I=H
   ;  v_or_i(G),
      I=G
   ),
   J=F,
   D==I,
   !,
   parse_clpz(-J,K),
   make_propagator(x_eq_abs_plus_v(D,K),L),
   init_propagator(D,L),
   init_propagator(K,L),
   trigger_once(L).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   E=B,
   true,
   !,
   parse_clpz(E,D).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   E=A,
   true,
   !,
   parse_clpz(E,D).

clpz_equal_(A,B) :-
   C=A,
   D=B,
   true,
   !,
   parse_clpz(C,E),
   parse_clpz(D,E).

clpz_geq_(A,B) :-
   (  cyclic_term(A)
   -> domain_error(clpz_expression,A)
   ;  cyclic_term(B)
   -> domain_error(clpz_expression,B)
   ;  false
   ).

clpz_geq_(A,B) :-
   C=A,
   D=B,
   left_right_linsum_const(C,D,E,F,G),
   !,
   (  E=[1],
      F=[H]
   -> geq(H,G)
   ;  (  E=[-1],
         F=[H]
-> I is-G,
         geq(I,H)
      ;  (  E=[1,1],
            F=[H,J]
-> #H+ #J#= #K,
            geq(K,G)
         ;  (  E=[1,-1],
               F=[H,J]
-> (  G=:=0
 -> geq(H,J)
               ;  L is-G,
                  propagator_init_trigger(x_leq_y_plus_c(J,H,L))
               )
            ;  (  E=[-1,1],
                  F=[H,J]
-> (  G=:=0
 -> geq(J,H)
                  ;  L is-G,
                     propagator_init_trigger(x_leq_y_plus_c(H,J,L))
                  )
               ;  (  E=[-1,-1],
                     F=[H,J]
-> #H+ #J#= #K,
                     I is-G,
                     geq(I,K)
                  ;  scalar_product_(#>=,E,F,G)
                  )
               )
            )
         )
      )
   ).

clpz_geq_(A,B) :-
   nonvar(A),
   A=C-D,
   E=C,
   F=D,
   integer(B),
   G=B,
   true,
   !,
   parse_clpz(E,H),
   parse_clpz(F,I),
   J is-G,
   make_propagator(x_leq_y_plus_c(I,H,J),K),
   init_propagator(I,K),
   init_propagator(H,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_geq_(A,B) :-
   integer(A),
   C=A,
   nonvar(B),
   B=D+E,
   F=D,
   integer(E),
   G=E,
   true,
   !,
   H is C-G,
   clpz_geq_(H,F).

clpz_geq_(A,B) :-
   nonvar(A),
   A=abs(C),
   nonvar(C),
   C=D-E,
   F=D,
   G=E,
   H=B,
   true,
   !,
   parse_clpz(F,I),
   parse_clpz(G,J),
   parse_clpz(H,K),
   abs(#L)#= #M,
   J+L#=I,
   K#=<M.

clpz_geq_(A,B) :-
   nonvar(A),
   A=abs(C),
   D=C,
   integer(B),
   E=B,
   true,
   !,
   parse_clpz(D,F),
   (  E>0
   -> G is-E,
      F in inf..G\/E..sup
   ;  true
   ).

clpz_geq_(A,B) :-
   integer(A),
   C=A,
   nonvar(B),
   B=abs(D),
   E=D,
   true,
   !,
   parse_clpz(E,F),
   C>=0,
   G is-C,
   F in G..C.

clpz_geq_(A,B) :-
   C=A,
   D=B,
   true,
   !,
   parse_clpz(C,E),
   parse_clpz(D,F),
   geq(E,F).

clpz_neq(A,B) :-
   (  cyclic_term(A)
   -> domain_error(clpz_expression,A)
   ;  cyclic_term(B)
   -> domain_error(clpz_expression,B)
   ;  false
   ).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   integer(B),
   E=B,
   true,
   !,
   neq_num(D,E).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   integer(A),
   E=A,
   true,
   !,
   neq_num(D,E).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   (  nonvar(B),
      (  B= ?(E)
      ;  B= #E
      )
   -> must_be_fd_integer(E),
      F=E
   ;  v_or_i(B),
      F=B
   ),
   true,
   !,
   neq(D,F).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(D,H,J),K),
   init_propagator(D,K),
   init_propagator(H,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(D,H,J),K),
   init_propagator(D,K),
   init_propagator(H,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(H,D,J),K),
   init_propagator(H,K),
   init_propagator(D,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(H,D,J),K),
   init_propagator(H,K),
   init_propagator(D,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(A),
      D=A
   ),
   nonvar(B),
   B=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(ptimes(H,J,K),L),
   init_propagator(H,L),
   init_propagator(J,L),
   init_propagator(K,L),
   trigger_once(L),
   neq(D,K).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      D=C
   ;  v_or_i(B),
      D=B
   ),
   nonvar(A),
   A=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      H=G
   ;  v_or_i(E),
      H=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      J=I
   ;  v_or_i(F),
      J=F
   ),
   true,
   !,
   make_propagator(ptimes(H,J,K),L),
   init_propagator(H,L),
   init_propagator(J,L),
   init_propagator(K,L),
   trigger_once(L),
   neq(D,K).

clpz_neq(A,B) :-
   integer(A),
   C=A,
   nonvar(B),
   B=abs(D),
   nonvar(D),
   D=E-F,
   G=E,
   H=F,
   true,
   !,
   parse_clpz(G,I),
   parse_clpz(H,J),
   make_propagator(absdiff_neq(I,J,C),K),
   init_propagator(I,K),
   init_propagator(J,K),
   init_propagator(C,K),
   trigger_once(K).

clpz_neq(A,B) :-
   integer(B),
   C=B,
   nonvar(A),
   A=abs(D),
   nonvar(D),
   D=E-F,
   G=E,
   H=F,
   true,
   !,
   parse_clpz(G,I),
   parse_clpz(H,J),
   make_propagator(absdiff_neq(I,J,C),K),
   init_propagator(I,K),
   init_propagator(J,K),
   init_propagator(C,K),
   trigger_once(K).

clpz_neq(A,B) :-
   C=A,
   D=B,
   left_right_linsum_const(C,D,E,F,G),
   !,
   scalar_product_(#\=,E,F,G).

clpz_neq(A,B) :-
   C=A,
   nonvar(B),
   B=D+E,
   F=D,
   G=E,
   true,
   !,
   parse_clpz(C,H),
   parse_clpz(F,I),
   parse_clpz(G,J),
   make_propagator(x_neq_y_plus_z(H,I,J),K),
   init_propagator(H,K),
   init_propagator(I,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   C=B,
   nonvar(A),
   A=D+E,
   F=D,
   G=E,
   true,
   !,
   parse_clpz(C,H),
   parse_clpz(F,I),
   parse_clpz(G,J),
   make_propagator(x_neq_y_plus_z(H,I,J),K),
   init_propagator(H,K),
   init_propagator(I,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   C=A,
   nonvar(B),
   B=D-E,
   F=D,
   G=E,
   true,
   !,
   parse_clpz(C,H),
   parse_clpz(F,I),
   parse_clpz(G,J),
   make_propagator(x_neq_y_plus_z(I,H,J),K),
   init_propagator(I,K),
   init_propagator(H,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   C=B,
   nonvar(A),
   A=D-E,
   F=D,
   G=E,
   true,
   !,
   parse_clpz(C,H),
   parse_clpz(F,I),
   parse_clpz(G,J),
   make_propagator(x_neq_y_plus_z(I,H,J),K),
   init_propagator(I,K),
   init_propagator(H,K),
   init_propagator(J,K),
   trigger_once(K).

clpz_neq(A,B) :-
   C=A,
   D=B,
   true,
   !,
   parse_clpz(C,E),
   parse_clpz(D,F),
   neq(E,F).
