
parse_clpz(C,_) :-
   cyclic_term(C),
   !,
   domain_error(clpz_expression,C).

parse_clpz(F,B) :-
   var(F),
   !,
   non_monotonic(F),
   constrain_to_integer(F),
   F=B.

parse_clpz(D,B) :-
   integer(D),
   !,
   B=D.

parse_clpz(?(D),B) :-
   !,
   must_be_fd_integer(D),
   B=D.

parse_clpz(#D,B) :-
   !,
   must_be_fd_integer(D),
   B=D.

parse_clpz(A+B,C) :-
   !,
   parse_clpz(A,D),
   parse_clpz(B,E),
   make_propagator(pplus(D,E,C),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(C,F),
   trigger_once(F).

parse_clpz(C,B) :-
   power_var_num(C,D,E),
   !,
   make_propagator(pexp(D,E,B),F),
   init_propagator(D,F),
   init_propagator(E,F),
   init_propagator(B,F),
   trigger_once(F).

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

parse_clpz(B,_) :-
   true,
   !,
   domain_error(clpz_expression,B).

parse_reified_clpz(H,_,B,C,D) :-
   cyclic_term(H),
   C=F,
   !,
   F=G,
   domain_error(clpz_expression,H),
   G=I,
   a(B,I,D).

parse_reified_clpz(M,B,C,D,E) :-
   var(M),
   D=G,
   !,
   G=H,
   non_monotonic(M),
   H=J,
   constrain_to_integer(M),
   J=L,
   B=M,
   L=N,
   C=1,
   N=O,
   a(C,O,E).

parse_reified_clpz(I,B,C,D,E) :-
   integer(I),
   D=G,
   !,
   G=H,
   B=I,
   H=J,
   C=1,
   J=K,
   a(C,K,E).

parse_reified_clpz(?(I),B,C,D,E) :-
   !,
   D=F,
   must_be_fd_integer(I),
   F=H,
   B=I,
   H=J,
   C=1,
   J=K,
   a(C,K,E).

parse_reified_clpz(#I,B,C,D,E) :-
   !,
   D=F,
   must_be_fd_integer(I),
   F=H,
   B=I,
   H=J,
   C=1,
   J=K,
   a(C,K,E).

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

parse_reified_clpz(G,_,B,C,D) :-
   true,
   C=E,
   !,
   E=F,
   domain_error(clpz_expression,G),
   F=H,
   a(B,H,D).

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
      H=C
   ;  v_or_i(A),
      H=A
   ),
   (  nonvar(B),
      (  B= ?(E)
      ;  B= #E
      )
   -> must_be_fd_integer(E),
      I=E
   ;  v_or_i(B),
      I=B
   ),
   true,
   !,
   constrain_to_integer(H),
   H=I.

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      Q=C
   ;  v_or_i(A),
      Q=A
   ),
   nonvar(B),
   B=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(pplus(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      Q=C
   ;  v_or_i(B),
      Q=B
   ),
   nonvar(A),
   A=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(pplus(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      O=C
   ;  v_or_i(A),
      O=A
   ),
   nonvar(B),
   B=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      Q=G
   ;  v_or_i(E),
      Q=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(pplus(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      O=C
   ;  v_or_i(B),
      O=B
   ),
   nonvar(A),
   A=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      Q=G
   ;  v_or_i(E),
      Q=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(pplus(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      Q=C
   ;  v_or_i(A),
      Q=A
   ),
   nonvar(B),
   B=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(ptimes(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      Q=C
   ;  v_or_i(B),
      Q=B
   ),
   nonvar(A),
   A=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(ptimes(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      L=C
   ;  v_or_i(A),
      L=A
   ),
   nonvar(B),
   B= -E,
   (  nonvar(E),
      (  E= ?(F)
      ;  E= #F
      )
   -> must_be_fd_integer(F),
      K=F
   ;  v_or_i(E),
      K=E
   ),
   true,
   !,
   make_propagator(ptimes(-1,K,L),J),
   init_propagator(K,J),
   init_propagator(L,J),
   trigger_once(J).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      L=C
   ;  v_or_i(B),
      L=B
   ),
   nonvar(A),
   A= -E,
   (  nonvar(E),
      (  E= ?(F)
      ;  E= #F
      )
   -> must_be_fd_integer(F),
      K=F
   ;  v_or_i(E),
      K=E
   ),
   true,
   !,
   make_propagator(ptimes(-1,K,L),J),
   init_propagator(K,J),
   init_propagator(L,J),
   trigger_once(J).

clpz_equal_(A,B) :-
   E=A,
   F=B,
   left_right_linsum_const(E,F,J,K,L),
   !,
   scalar_product_(#=,J,K,L).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      P=C
   ;  v_or_i(A),
      P=A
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
      L=H
   ;  v_or_i(G),
      L=G
   ),
   J=F,
   P==L,
   !,
   parse_clpz(J,M),
   make_propagator(x_eq_abs_plus_v(P,M),O),
   init_propagator(P,O),
   init_propagator(M,O),
   trigger_once(O).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      P=C
   ;  v_or_i(B),
      P=B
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
      L=H
   ;  v_or_i(G),
      L=G
   ),
   J=F,
   P==L,
   !,
   parse_clpz(J,M),
   make_propagator(x_eq_abs_plus_v(P,M),O),
   init_propagator(P,O),
   init_propagator(M,O),
   trigger_once(O).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      R=C
   ;  v_or_i(A),
      R=A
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
      L=H
   ;  v_or_i(G),
      L=G
   ),
   M=F,
   R==L,
   !,
   parse_clpz(-M,S),
   make_propagator(x_eq_abs_plus_v(R,S),Q),
   init_propagator(R,Q),
   init_propagator(S,Q),
   trigger_once(Q).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      R=C
   ;  v_or_i(B),
      R=B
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
      L=H
   ;  v_or_i(G),
      L=G
   ),
   M=F,
   R==L,
   !,
   parse_clpz(-M,S),
   make_propagator(x_eq_abs_plus_v(R,S),Q),
   init_propagator(R,Q),
   init_propagator(S,Q),
   trigger_once(Q).

clpz_equal_(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      G=C
   ;  v_or_i(A),
      G=A
   ),
   F=B,
   true,
   !,
   parse_clpz(F,G).

clpz_equal_(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      G=C
   ;  v_or_i(B),
      G=B
   ),
   F=A,
   true,
   !,
   parse_clpz(F,G).

clpz_equal_(A,B) :-
   E=A,
   G=B,
   true,
   !,
   parse_clpz(E,H),
   parse_clpz(G,H).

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
   H=C,
   J=D,
   integer(B),
   G=B,
   true,
   !,
   parse_clpz(H,I),
   parse_clpz(J,K),
   O is-G,
   make_propagator(x_leq_y_plus_c(K,I,O),N),
   init_propagator(K,N),
   init_propagator(I,N),
   init_propagator(O,N),
   trigger_once(N).

clpz_geq_(A,B) :-
   integer(A),
   I=A,
   nonvar(B),
   B=D+E,
   F=D,
   integer(E),
   J=E,
   true,
   !,
   K is I-J,
   clpz_geq_(K,F).

clpz_geq_(A,B) :-
   nonvar(A),
   A=abs(C),
   nonvar(C),
   C=D-E,
   I=D,
   K=E,
   M=B,
   true,
   !,
   parse_clpz(I,S),
   parse_clpz(K,Q),
   parse_clpz(M,N),
   abs(#R)#= #T,
   Q+R#=S,
   N#=<T.

clpz_geq_(A,B) :-
   nonvar(A),
   A=abs(C),
   F=C,
   integer(B),
   E=B,
   true,
   !,
   parse_clpz(F,G),
   (  E>0
   -> H is-E,
      G in inf..H\/E..sup
   ;  true
   ).

clpz_geq_(A,B) :-
   integer(A),
   M=A,
   nonvar(B),
   B=abs(D),
   F=D,
   true,
   !,
   parse_clpz(F,K),
   M>=0,
   L is-M,
   K in L..M.

clpz_geq_(A,B) :-
   E=A,
   G=B,
   true,
   !,
   parse_clpz(E,I),
   parse_clpz(G,H),
   geq(I,H).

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
      F=C
   ;  v_or_i(A),
      F=A
   ),
   integer(B),
   G=B,
   true,
   !,
   neq_num(F,G).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      F=C
   ;  v_or_i(B),
      F=B
   ),
   integer(A),
   G=A,
   true,
   !,
   neq_num(F,G).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      G=C
   ;  v_or_i(A),
      G=A
   ),
   (  nonvar(B),
      (  B= ?(E)
      ;  B= #E
      )
   -> must_be_fd_integer(E),
      H=E
   ;  v_or_i(B),
      H=B
   ),
   true,
   !,
   neq(G,H).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      O=C
   ;  v_or_i(A),
      O=A
   ),
   nonvar(B),
   B=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      P=G
   ;  v_or_i(E),
      P=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      Q=I
   ;  v_or_i(F),
      Q=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      O=C
   ;  v_or_i(B),
      O=B
   ),
   nonvar(A),
   A=E+F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      P=G
   ;  v_or_i(E),
      P=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      Q=I
   ;  v_or_i(F),
      Q=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      P=C
   ;  v_or_i(A),
      P=A
   ),
   nonvar(B),
   B=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      Q=I
   ;  v_or_i(F),
      Q=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      P=C
   ;  v_or_i(B),
      P=B
   ),
   nonvar(A),
   A=E-F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      Q=I
   ;  v_or_i(F),
      Q=F
   ),
   true,
   !,
   make_propagator(x_neq_y_plus_z(O,P,Q),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(Q,N),
   trigger_once(N).

clpz_neq(A,B) :-
   (  nonvar(A),
      (  A= ?(C)
      ;  A= #C
      )
   -> must_be_fd_integer(C),
      Q=C
   ;  v_or_i(A),
      Q=A
   ),
   nonvar(B),
   B=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(ptimes(O,P,M),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(M,N),
   trigger_once(N),
   neq(Q,M).

clpz_neq(A,B) :-
   (  nonvar(B),
      (  B= ?(C)
      ;  B= #C
      )
   -> must_be_fd_integer(C),
      Q=C
   ;  v_or_i(B),
      Q=B
   ),
   nonvar(A),
   A=E*F,
   (  nonvar(E),
      (  E= ?(G)
      ;  E= #G
      )
   -> must_be_fd_integer(G),
      O=G
   ;  v_or_i(E),
      O=E
   ),
   (  nonvar(F),
      (  F= ?(I)
      ;  F= #I
      )
   -> must_be_fd_integer(I),
      P=I
   ;  v_or_i(F),
      P=F
   ),
   true,
   !,
   make_propagator(ptimes(O,P,M),N),
   init_propagator(O,N),
   init_propagator(P,N),
   init_propagator(M,N),
   trigger_once(N),
   neq(Q,M).

clpz_neq(A,B) :-
   integer(A),
   S=A,
   nonvar(B),
   B=abs(D),
   nonvar(D),
   D=E-F,
   I=E,
   K=F,
   true,
   !,
   parse_clpz(I,Q),
   parse_clpz(K,R),
   make_propagator(absdiff_neq(Q,R,S),P),
   init_propagator(Q,P),
   init_propagator(R,P),
   init_propagator(S,P),
   trigger_once(P).

clpz_neq(A,B) :-
   integer(B),
   S=B,
   nonvar(A),
   A=abs(D),
   nonvar(D),
   D=E-F,
   I=E,
   K=F,
   true,
   !,
   parse_clpz(I,Q),
   parse_clpz(K,R),
   make_propagator(absdiff_neq(Q,R,S),P),
   init_propagator(Q,P),
   init_propagator(R,P),
   init_propagator(S,P),
   trigger_once(P).

clpz_neq(A,B) :-
   E=A,
   F=B,
   left_right_linsum_const(E,F,J,K,L),
   !,
   scalar_product_(#\=,J,K,L).

clpz_neq(A,B) :-
   H=A,
   nonvar(B),
   B=D+E,
   J=D,
   L=E,
   true,
   !,
   parse_clpz(H,R),
   parse_clpz(J,S),
   parse_clpz(L,T),
   make_propagator(x_neq_y_plus_z(R,S,T),Q),
   init_propagator(R,Q),
   init_propagator(S,Q),
   init_propagator(T,Q),
   trigger_once(Q).

clpz_neq(A,B) :-
   H=B,
   nonvar(A),
   A=D+E,
   J=D,
   L=E,
   true,
   !,
   parse_clpz(H,R),
   parse_clpz(J,S),
   parse_clpz(L,T),
   make_propagator(x_neq_y_plus_z(R,S,T),Q),
   init_propagator(R,Q),
   init_propagator(S,Q),
   init_propagator(T,Q),
   trigger_once(Q).

clpz_neq(A,B) :-
   H=A,
   nonvar(B),
   B=D-E,
   J=D,
   L=E,
   true,
   !,
   parse_clpz(H,S),
   parse_clpz(J,R),
   parse_clpz(L,T),
   make_propagator(x_neq_y_plus_z(R,S,T),Q),
   init_propagator(R,Q),
   init_propagator(S,Q),
   init_propagator(T,Q),
   trigger_once(Q).

clpz_neq(A,B) :-
   H=B,
   nonvar(A),
   A=D-E,
   J=D,
   L=E,
   true,
   !,
   parse_clpz(H,S),
   parse_clpz(J,R),
   parse_clpz(L,T),
   make_propagator(x_neq_y_plus_z(R,S,T),Q),
   init_propagator(R,Q),
   init_propagator(S,Q),
   init_propagator(T,Q),
   trigger_once(Q).

clpz_neq(A,B) :-
   E=A,
   G=B,
   true,
   !,
   parse_clpz(E,I),
   parse_clpz(G,J),
   neq(I,J).
