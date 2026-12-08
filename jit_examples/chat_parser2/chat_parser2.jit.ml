[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* pres+fin *)
let k4 : plTerm = (`Compound2 ("+", (`Atom "pres" : plTerm), (`Atom "fin" : plTerm)) : plTerm)
(* 1+sin *)
let k6 : plTerm = (`Compound2 ("+", (`Int (Z.of_int (1)) : plTerm), (`Atom "sin" : plTerm)) : plTerm)
(* 2+sin *)
let k7 : plTerm = (`Compound2 ("+", (`Int (Z.of_int (2)) : plTerm), (`Atom "sin" : plTerm)) : plTerm)
(* 3+sin *)
let k8 : plTerm = (`Compound2 ("+", (`Int (Z.of_int (3)) : plTerm), (`Atom "sin" : plTerm)) : plTerm)
(* past+fin *)
let k10 : plTerm = (`Compound2 ("+", (`Atom "past" : plTerm), (`Atom "fin" : plTerm)) : plTerm)
(* past+part *)
let k12 : plTerm = (`Compound2 ("+", (`Atom "past" : plTerm), (`Atom "part" : plTerm)) : plTerm)
(* pres+part *)
let k13 : plTerm = (`Compound2 ("+", (`Atom "pres" : plTerm), (`Atom "part" : plTerm)) : plTerm)
(* prep(eastof) *)
let k14 : plTerm = (`Compound1 ("prep", (`Atom "eastof" : plTerm)) : plTerm)
(* prep(westof) *)
let k15 : plTerm = (`Compound1 ("prep", (`Atom "westof" : plTerm)) : plTerm)
(* prep(northof) *)
let k16 : plTerm = (`Compound1 ("prep", (`Atom "northof" : plTerm)) : plTerm)
(* prep(southof) *)
let k17 : plTerm = (`Compound1 ("prep", (`Atom "southof" : plTerm)) : plTerm)
(* 3+plu *)
let k32 : plTerm = (`Compound2 ("+", (`Int (Z.of_int (3)) : plTerm), (`Atom "plu" : plTerm)) : plTerm)
(* [what,rivers,are,there,?] *)
let k36 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "rivers" : plTerm), `Cons ((`Atom "are" : plTerm), `Cons ((`Atom "there" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))) : plTerm)
(* [does,afghanistan,border,china,?] *)
let k37 : plTerm = (`Cons ((`Atom "does" : plTerm), `Cons ((`Atom "afghanistan" : plTerm), `Cons ((`Atom "border" : plTerm), `Cons ((`Atom "china" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))) : plTerm)
(* [what,is,the,capital,of,upper_volta,?] *)
let k38 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "capital" : plTerm), `Cons ((`Atom "of" : plTerm), `Cons ((`Atom "upper_volta" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))))) : plTerm)
(* [where,is,the,largest,country,?] *)
let k39 : plTerm = (`Cons ((`Atom "where" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "largest" : plTerm), `Cons ((`Atom "country" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))) : plTerm)
(* [which,country,@,s,capital,is,london,?] *)
let k40 : plTerm = (`Cons ((`Atom "which" : plTerm), `Cons ((`Atom "country" : plTerm), `Cons ((`Atom "@" : plTerm), `Cons ((`Atom "s" : plTerm), `Cons ((`Atom "capital" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "london" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))) : plTerm)
(* [which,countries,are,european,?] *)
let k41 : plTerm = (`Cons ((`Atom "which" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "are" : plTerm), `Cons ((`Atom "european" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))) : plTerm)
(* [how,large,is,the,smallest,american,country,?] *)
let k42 : plTerm = (`Cons ((`Atom "how" : plTerm), `Cons ((`Atom "large" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "smallest" : plTerm), `Cons ((`Atom "american" : plTerm), `Cons ((`Atom "country" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))) : plTerm)
(* [what,is,the,ocean,that,borders,african,countries,and,that,borders ... *)
let k43 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "ocean" : plTerm), `Cons ((`Atom "that" : plTerm), `Cons ((`Atom "borders" : plTerm), `Cons ((`Atom "african" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "and" : plTerm), `Cons ((`Atom "that" : plTerm), `Cons ((`Atom "borders" : plTerm), `Cons ((`Atom "asian" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))))))))) : plTerm)
(* [what,are,the,capitals,of,the,countries,bordering,the,baltic,?] *)
let k44 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "are" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "capitals" : plTerm), `Cons ((`Atom "of" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "bordering" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "baltic" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))))))))) : plTerm)
(* [which,countries,are,bordered,by,two,seas,?] *)
let k45 : plTerm = (`Cons ((`Atom "which" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "are" : plTerm), `Cons ((`Atom "bordered" : plTerm), `Cons ((`Atom "by" : plTerm), `Cons ((`Atom "two" : plTerm), `Cons ((`Atom "seas" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))) : plTerm)
(* [how,many,countries,does,the,danube,flow,through,?] *)
let k46 : plTerm = (`Cons ((`Atom "how" : plTerm), `Cons ((`Atom "many" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "does" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "danube" : plTerm), `Cons ((`Atom "flow" : plTerm), `Cons ((`Atom "through" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))))))) : plTerm)
(* [what,is,the,total,area,of,countries,south,of,the,equator,and,not, ... *)
let k47 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "total" : plTerm), `Cons ((`Atom "area" : plTerm), `Cons ((`Atom "of" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "south" : plTerm), `Cons ((`Atom "of" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "equator" : plTerm), `Cons ((`Atom "and" : plTerm), `Cons ((`Atom "not" : plTerm), `Cons ((`Atom "in" : plTerm), `Cons ((`Atom "australasia" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))))))))))) : plTerm)
(* [what,is,the,average,area,of,the,countries,in,each,continent,?] *)
let k48 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "is" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "average" : plTerm), `Cons ((`Atom "area" : plTerm), `Cons ((`Atom "of" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "in" : plTerm), `Cons ((`Atom "each" : plTerm), `Cons ((`Atom "continent" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))))))) : plTerm)
(* [is,there,more,than,one,country,in,each,continent,?] *)
let k49 : plTerm = (`Cons ((`Atom "is" : plTerm), `Cons ((`Atom "there" : plTerm), `Cons ((`Atom "more" : plTerm), `Cons ((`Atom "than" : plTerm), `Cons ((`Atom "one" : plTerm), `Cons ((`Atom "country" : plTerm), `Cons ((`Atom "in" : plTerm), `Cons ((`Atom "each" : plTerm), `Cons ((`Atom "continent" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm))))))))))) : plTerm)
(* [is,there,some,ocean,that,does,not,border,any,country,?] *)
let k50 : plTerm = (`Cons ((`Atom "is" : plTerm), `Cons ((`Atom "there" : plTerm), `Cons ((`Atom "some" : plTerm), `Cons ((`Atom "ocean" : plTerm), `Cons ((`Atom "that" : plTerm), `Cons ((`Atom "does" : plTerm), `Cons ((`Atom "not" : plTerm), `Cons ((`Atom "border" : plTerm), `Cons ((`Atom "any" : plTerm), `Cons ((`Atom "country" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))))))))) : plTerm)
(* [what,are,the,countries,from,which,a,river,flows,into,the,black_sea,?] *)
let k51 : plTerm = (`Cons ((`Atom "what" : plTerm), `Cons ((`Atom "are" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "countries" : plTerm), `Cons ((`Atom "from" : plTerm), `Cons ((`Atom "which" : plTerm), `Cons ((`Atom "a" : plTerm), `Cons ((`Atom "river" : plTerm), `Cons ((`Atom "flows" : plTerm), `Cons ((`Atom "into" : plTerm), `Cons ((`Atom "the" : plTerm), `Cons ((`Atom "black_sea" : plTerm), `Cons ((`Atom "?" : plTerm), (`Nil () : plTerm)))))))))))))) : plTerm)
let r52 = Jit.find_ref "user" "findall" 3
(* #(0,0,1,0) *)
let k53 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* imp+fin *)
let k62 : plTerm = (`Compound2 ("+", (`Atom "imp" : plTerm), (`Atom "fin" : plTerm)) : plTerm)
(* #(0,1,0) *)
let k68 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* #(1,1,0,0) *)
let k76 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* #(0,0,0,1) *)
let k92 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm array)) : plTerm)
(* not+less *)
let k93 : plTerm = (`Compound2 ("+", (`Atom "not" : plTerm), (`Atom "less" : plTerm)) : plTerm)
(* not+more *)
let k94 : plTerm = (`Compound2 ("+", (`Atom "not" : plTerm), (`Atom "more" : plTerm)) : plTerm)
(* #(0,0,1) *)
let k96 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm array)) : plTerm)
(* #(1,0,0) *)
let k98 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* aux+have *)
let k102 : plTerm = (`Compound2 ("+", (`Atom "aux" : plTerm), (`Atom "have" : plTerm)) : plTerm)
(* aux+be *)
let k103 : plTerm = (`Compound2 ("+", (`Atom "aux" : plTerm), (`Atom "be" : plTerm)) : plTerm)
(* aux+ditrans *)
let k104 : plTerm = (`Compound2 ("+", (`Atom "aux" : plTerm), (`Atom "ditrans" : plTerm)) : plTerm)
(* main+intrans *)
let k105 : plTerm = (`Compound2 ("+", (`Atom "main" : plTerm), (`Atom "intrans" : plTerm)) : plTerm)
(* main+trans *)
let k106 : plTerm = (`Compound2 ("+", (`Atom "main" : plTerm), (`Atom "trans" : plTerm)) : plTerm)
(* [prog] *)
let k110 : plTerm = (`Cons ((`Atom "prog" : plTerm), (`Nil () : plTerm)) : plTerm)
(* #(0,0,0,0) *)
let k144 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* 1+plu *)
let k206 : plTerm = (`Compound2 ("+", (`Int (Z.of_int (1)) : plTerm), (`Atom "plu" : plTerm)) : plTerm)
(* prep(in) *)
let k209 : plTerm = (`Compound1 ("prep", (`Atom "in" : plTerm)) : plTerm)
(* prep(at) *)
let k210 : plTerm = (`Compound1 ("prep", (`Atom "at" : plTerm)) : plTerm)
(* #(1,1,1,0) *)
let k211 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* #(1,0,1,1) *)
let k241 : plTerm = (`CompoundN ("#", (Obj.magic ((`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm array)) : plTerm)
(* [void] *)
let k248 : plTerm = (`Cons ((`Atom "void" : plTerm), (`Nil () : plTerm)) : plTerm)
(* prep(of) *)
let k269 : plTerm = (`Compound1 ("prep", (`Atom "of" : plTerm)) : plTerm)
(* def+proper *)
let k270 : plTerm = (`Compound2 ("+", (`Atom "def" : plTerm), (`Atom "proper" : plTerm)) : plTerm)
(* indef+common *)
let k277 : plTerm = (`Compound2 ("+", (`Atom "indef" : plTerm), (`Atom "common" : plTerm)) : plTerm)



(* ==========================================================================
   user:pers_pron/5

   %% clause 0:  pers_pron(i,V0,1,sin,subj).
   %% clause 1:  pers_pron(you,V0,2,V1,V2).
   %% clause 2:  pers_pron(he,masc,3,sin,subj).
   %% clause 3:  pers_pron(she,fem,3,sin,subj).
   %% clause 4:  pers_pron(it,neut,3,sin,V0).
   %% clause 5:  pers_pron(we,V0,1,plu,subj).
   %% clause 6:  pers_pron(them,V0,3,plu,subj).
   %% clause 7:  pers_pron(me,V0,1,sin,compl(V1)).
   %% clause 8:  pers_pron(him,masc,3,sin,compl(V0)).
   %% clause 9:  pers_pron(her,fem,3,sin,compl(V0)).
   %% clause 10:  pers_pron(us,V0,1,plu,compl(V1)).
   %% clause 11:  pers_pron(them,V0,3,plu,compl(V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c3 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c4 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c5 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c6 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c7 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c8 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c9 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c10 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c11 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "he" -> p10_c2 a0 a1 a2 a3 a4 ctx cc alt | "her" -> p10_c9 a0 a1 a2 a3 a4 ctx cc alt | "him" -> p10_c8 a0 a1 a2 a3 a4 ctx cc alt | "i" -> p10_c0 a0 a1 a2 a3 a4 ctx cc alt | "it" -> p10_c4 a0 a1 a2 a3 a4 ctx cc alt | "me" -> p10_c7 a0 a1 a2 a3 a4 ctx cc alt | "she" -> p10_c3 a0 a1 a2 a3 a4 ctx cc alt | "them" -> p10_c6 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p10_c11 a0 a1 a2 a3 a4 ctx cc alt) alt) | "us" -> p10_c10 a0 a1 a2 a3 a4 ctx cc alt | "we" -> p10_c5 a0 a1 a2 a3 a4 ctx cc alt | "you" -> p10_c1 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pers_pron(i,V0,1,sin,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: i *)
  match Jit.match_atomic a0 (`Atom "i" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: subj *)
  match Jit.match_atomic a4 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "i" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  pers_pron(you,V0,2,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: you *)
  match Jit.match_atomic a0 (`Atom "you" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 2 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (2)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  p10_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "you" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  pers_pron(he,masc,3,sin,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: he *)
  match Jit.match_atomic a0 (`Atom "he" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: masc *)
  match Jit.match_atomic a1 (`Atom "masc" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: subj *)
  match Jit.match_atomic a4 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "he" : plTerm) (fun alt -> Jit.unify a1 (`Atom "masc" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c2_body ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  pers_pron(she,fem,3,sin,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c3 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c3_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: she *)
  match Jit.match_atomic a0 (`Atom "she" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: fem *)
  match Jit.match_atomic a1 (`Atom "fem" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: subj *)
  match Jit.match_atomic a4 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c3_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "she" : plTerm) (fun alt -> Jit.unify a1 (`Atom "fem" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c3_body ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  pers_pron(it,neut,3,sin,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c4 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c4_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: it *)
  match Jit.match_atomic a0 (`Atom "it" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: neut *)
  match Jit.match_atomic a1 (`Atom "neut" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: V0 *)
  let v0 = a4 in
  p10_c4_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c4_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "it" : plTerm) (fun alt -> Jit.unify a1 (`Atom "neut" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 v0 (fun alt -> flush_wakeups (fun alt -> p10_c4_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c4_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  pers_pron(we,V0,1,plu,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c5 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c5_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: we *)
  match Jit.match_atomic a0 (`Atom "we" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: plu *)
  match Jit.match_atomic a3 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: subj *)
  match Jit.match_atomic a4 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c5_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "we" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "plu" : plTerm) (fun alt -> Jit.unify a4 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c5_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c5_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  pers_pron(them,V0,3,plu,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c6 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c6_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: them *)
  match Jit.match_atomic a0 (`Atom "them" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c6_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c6_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: plu *)
  match Jit.match_atomic a3 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c6_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: subj *)
  match Jit.match_atomic a4 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c6_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c6_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "them" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "plu" : plTerm) (fun alt -> Jit.unify a4 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c6_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c6_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  pers_pron(me,V0,1,sin,compl(V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c7 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c7_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: me *)
  match Jit.match_atomic a0 (`Atom "me" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c7_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c7_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c7_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: compl(V1) *)
  let st, v1 = match pl_deref a4 with
    | `Compound1 ("compl", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compl" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "compl" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c7_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c7_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c7_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "me" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 ((pl_callable "compl" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c7_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c7_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  pers_pron(him,masc,3,sin,compl(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c8 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c8_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: him *)
  match Jit.match_atomic a0 (`Atom "him" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c8_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: masc *)
  match Jit.match_atomic a1 (`Atom "masc" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c8_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c8_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c8_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: compl(V0) *)
  let st, v0 = match pl_deref a4 with
    | `Compound1 ("compl", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compl" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compl" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c8_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c8_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c8_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "him" : plTerm) (fun alt -> Jit.unify a1 (`Atom "masc" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 ((pl_callable "compl" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c8_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c8_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  pers_pron(her,fem,3,sin,compl(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c9 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c9_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: her *)
  match Jit.match_atomic a0 (`Atom "her" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c9_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: fem *)
  match Jit.match_atomic a1 (`Atom "fem" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c9_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c9_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c9_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: compl(V0) *)
  let st, v0 = match pl_deref a4 with
    | `Compound1 ("compl", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compl" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compl" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c9_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c9_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c9_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "her" : plTerm) (fun alt -> Jit.unify a1 (`Atom "fem" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a4 ((pl_callable "compl" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c9_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c9_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  pers_pron(us,V0,1,plu,compl(V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c10 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c10_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: us *)
  match Jit.match_atomic a0 (`Atom "us" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c10_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c10_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: plu *)
  match Jit.match_atomic a3 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c10_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: compl(V1) *)
  let st, v1 = match pl_deref a4 with
    | `Compound1 ("compl", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compl" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "compl" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c10_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c10_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c10_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "us" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "plu" : plTerm) (fun alt -> Jit.unify a4 ((pl_callable "compl" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c10_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c10_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  pers_pron(them,V0,3,plu,compl(V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c11 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c11_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: them *)
  match Jit.match_atomic a0 (`Atom "them" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c11_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c11_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: plu *)
  match Jit.match_atomic a3 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p10_c11_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: compl(V1) *)
  let st, v1 = match pl_deref a4 with
    | `Compound1 ("compl", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compl" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "compl" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c11_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p10_c11_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c11_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "them" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "plu" : plTerm) (fun alt -> Jit.unify a4 ((pl_callable "compl" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c11_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c11_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:gap/1

   %% clause 0:  gap(x(gap,V0,V1,V2)).
   %% clause 1:  gap([]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p12_c0 a0 ctx cc (plPushAlt (fun alt -> p12_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p12_c1 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("x", 4) -> p12_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  gap(x(gap,V0,V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: x(gap,V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x19 = xs.(0) in let v0 = xs.(1) in let v1 = xs.(2) in let v2 = xs.(3) in
        match Jit.match_atomic x19 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 ctx cc alt | Ok ->
  p12_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "x" [| (`Atom "gap" : plTerm); v0; v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  gap([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 ctx cc alt | Ok ->
  p12_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> flush_wakeups (fun alt -> p12_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:terminal/5

   %% clause 0:  terminal(V0,V1,V1,x(V2,terminal,V0,V3),V3).
   %% clause 1:  terminal(V0,[V0|V1],V1,V2,V2):-gap(V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p97 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p97_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p97_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  terminal(V0,V1,V1,x(V2,terminal,V0,V3),V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p97_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p97_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p97_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: x(V2,terminal,V0,V3) *)
  let st, v2, v3 = match pl_deref a3 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let v2 = xs.(0) in let x129 = xs.(1) in let x130 = xs.(2) in let v3 = xs.(3) in
        match Jit.match_atomic x129 (`Atom "terminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        match Jit.unify_sync v0 x130 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v3))
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| v2; (`Atom "terminal" : plTerm); v0; v3 |]) :> plTerm), v2, v3)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p97_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p97_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p97_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p97_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "x" [| v2; (`Atom "terminal" : plTerm); v0; v3 |]) :> plTerm) (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p97_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p97_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  terminal(V0,[V0|V1],V1,V2,V2):-gap(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p97_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p97_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V0|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h131 = head_of_CONS c and v1 = tail_of_CONS c in
        match Jit.unify_sync v0 h131 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p97_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p97_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p97_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p97_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p97_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v0 v1) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> flush_wakeups (fun alt -> p97_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p97_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: gap(V2) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:pers_pron/7

   %% clause 0:  pers_pron(pronoun(V0),V2+V1,V3,V4,V5,V6,V7):-terminal(V8,V4,V5,V6,V7),pers_pron(V8,V0,V2,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("pronoun", 1) -> p0_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pers_pron(pronoun(V0),V2+V1,V3,V4,V5,V6,V7):-terminal(V8,V4,V5,V6,V7),pers_pron(V8,V0,V2,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: pronoun(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("pronoun", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pronoun" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "pronoun" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V2+V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("+", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  p0_c0_body v0 v2 v1 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "pronoun" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "+" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v2 v1 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v2 v1 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: terminal(V8,V4,V5,V6,V7) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v8) (v4) (v5) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: pers_pron(V8,V0,V2,V1,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v0) (v2) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:or/3

   %% clause 0:  or(1,V0,1).
   %% clause 1:  or(0,1,1).
   %% clause 2:  or(0,0,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> if Z.equal z (Z.of_int (0)) then p17_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c2 a0 a1 a2 ctx cc alt) alt) else if Z.equal z (Z.of_int (1)) then p17_c0 a0 a1 a2 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  or(1,V0,1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  or(0,1,1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c1_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  or(0,0,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 0 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: 0 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (0)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c2_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c2_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:myplus/3

   %% clause 0:  myplus(#(V0,V1,V2,V3),#(V4,V5,V6,V7),#(V8,V9,V10,V11)):-or(V0,V4,V8),or(V1,V5,V9),or(V2,V6,V10),or(V3,V7,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p118 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p118_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p118_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  myplus(#(V0,V1,V2,V3),#(V4,V5,V6,V7),#(V8,V9,V10,V11)):-or(V0,V4,V8),or(V1,V5,V9),or(V2,V6,V10),or(V3,V7,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p118_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p118_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: #(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p118_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: #(V4,V5,V6,V7) *)
  let st, v4, v5, v6, v7 = match pl_deref a1 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        let v4 = xs.(0) in let v5 = xs.(1) in let v6 = xs.(2) in let v7 = xs.(3) in
        (Ok, v4, v5, v6, v7)
    | `V _ as v ->
        let v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v4; v5; v6; v7 |]) :> plTerm); (Ok, v4, v5, v6, v7)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p118_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: #(V8,V9,V10,V11) *)
  let st, v8, v9, v10, v11 = match pl_deref a2 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        let v8 = xs.(0) in let v9 = xs.(1) in let v10 = xs.(2) in let v11 = xs.(3) in
        (Ok, v8, v9, v10, v11)
    | `V _ as v ->
        let v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v8; v9; v10; v11 |]) :> plTerm); (Ok, v8, v9, v10, v11)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p118_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p118_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p118_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "#" [| v4; v5; v6; v7 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "#" [| v8; v9; v10; v11 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p118_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p118_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  (* jit: or(V0,V4,V8) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: or(V1,V5,V9) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v5) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: or(V2,V6,V10) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v6) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: or(V3,V7,V11) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v3) (v7) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:anot/3

   %% clause 0:  anot(V0,0,V0).
   %% clause 1:  anot(V0,1,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p86 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p86_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p86_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  anot(V0,0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p86_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p86_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 0 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p86_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p86_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p86_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p86_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p86_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p86_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  anot(V0,1,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p86_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p86_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 1 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p86_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: 0 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p86_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p86_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p86_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (0)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p86_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p86_c1_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:minus/3

   %% clause 0:  minus(#(V0,V1,V2,V3),#(V4,V5,V6,V7),#(V8,V9,V10,V11)):-anot(V0,V4,V8),anot(V1,V5,V9),anot(V2,V6,V10),anot(V3,V7,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p16_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  minus(#(V0,V1,V2,V3),#(V4,V5,V6,V7),#(V8,V9,V10,V11)):-anot(V0,V4,V8),anot(V1,V5,V9),anot(V2,V6,V10),anot(V3,V7,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: #(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: #(V4,V5,V6,V7) *)
  let st, v4, v5, v6, v7 = match pl_deref a1 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        let v4 = xs.(0) in let v5 = xs.(1) in let v6 = xs.(2) in let v7 = xs.(3) in
        (Ok, v4, v5, v6, v7)
    | `V _ as v ->
        let v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v4; v5; v6; v7 |]) :> plTerm); (Ok, v4, v5, v6, v7)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: #(V8,V9,V10,V11) *)
  let st, v8, v9, v10, v11 = match pl_deref a2 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        let v8 = xs.(0) in let v9 = xs.(1) in let v10 = xs.(2) in let v11 = xs.(3) in
        (Ok, v8, v9, v10, v11)
    | `V _ as v ->
        let v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v8; v9; v10; v11 |]) :> plTerm); (Ok, v8, v9, v10, v11)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "#" [| v4; v5; v6; v7 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "#" [| v8; v9; v10; v11 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  (* jit: anot(V0,V4,V8) => direct_call(p86) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p86 (v0) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: anot(V1,V5,V9) => direct_call(p86) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p86 (v1) (v5) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: anot(V2,V6,V10) => direct_call(p86) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p86 (v2) (v6) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: anot(V3,V7,V11) => direct_call(p86) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p86 (v3) (v7) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:trace1/1

   %% clause 0:  trace1(#(0,0,1,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p26_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p26_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  trace1(#(0,0,1,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(0,0,1,0) *)
  match Jit.match_ground a0 k53 with
  | Fail -> plFail alt | Slow -> p26_c0_slow a0 ctx cc alt | Ok ->
  p26_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k53 (fun alt -> flush_wakeups (fun alt -> p26_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:empty/1

   %% clause 0:  empty(#(0,0,0,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p105 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p105_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p105_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  empty(#(0,0,0,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p105_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p105_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(0,0,0,0) *)
  match Jit.match_ground a0 k144 with
  | Fail -> plFail alt | Slow -> p105_c0_slow a0 ctx cc alt | Ok ->
  p105_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p105_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k144 (fun alt -> flush_wakeups (fun alt -> p105_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p105_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:is_pp/1

   %% clause 0:  is_pp(#(1,V0,V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p117 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p117_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p117_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_pp(#(1,V0,V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p117_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p117_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(1,V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        (let x207 = xs.(0) in let v0 = xs.(1) in let v1 = xs.(2) in let v2 = xs.(3) in
        match Jit.match_atomic x207 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| (`Int (Z.of_int (1)) : plTerm); v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p117_c0_slow a0 ctx cc alt | Ok ->
  p117_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p117_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| (`Int (Z.of_int (1)) : plTerm); v0; v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p117_c0_body v0 v1 v2 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p117_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:ag_number/2

   %% clause 0:  ag_number(1,sin).
   %% clause 1:  ag_number(V0,plu):-V0>1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p115 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p115_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p115_c1 a0 a1 ctx cc alt) alt)
  | `Int z -> if Z.equal z (Z.of_int (1)) then p115_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p115_c1 a0 a1 ctx cc alt) alt) else p115_c1 a0 a1 ctx cc alt
  | _ -> p115_c1 a0 a1 ctx cc alt

(* clause 0:  ag_number(1,sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p115_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p115_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p115_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sin *)
  match Jit.match_atomic a1 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p115_c0_slow a0 a1 ctx cc alt | Ok ->
  p115_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p115_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "sin" : plTerm) (fun alt -> flush_wakeups (fun alt -> p115_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p115_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  ag_number(V0,plu):-V0>1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p115_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p115_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plu *)
  match Jit.match_atomic a1 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p115_c1_slow a0 a1 ctx cc alt | Ok ->
  p115_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p115_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "plu" : plTerm) (fun alt -> flush_wakeups (fun alt -> p115_c1_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p115_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: V0>1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (1)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:tr_number/2

   %% clause 0:  tr_number(nb(V0),V0).
   %% clause 1:  tr_number(one,1).
   %% clause 2:  tr_number(two,2).
   %% clause 3:  tr_number(three,3).
   %% clause 4:  tr_number(four,4).
   %% clause 5:  tr_number(five,5).
   %% clause 6:  tr_number(six,6).
   %% clause 7:  tr_number(seven,7).
   %% clause 8:  tr_number(eight,8).
   %% clause 9:  tr_number(nine,9).
   %% clause 10:  tr_number(ten,10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c10 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "eight" -> p15_c8 a0 a1 ctx cc alt | "five" -> p15_c5 a0 a1 ctx cc alt | "four" -> p15_c4 a0 a1 ctx cc alt | "nine" -> p15_c9 a0 a1 ctx cc alt | "one" -> p15_c1 a0 a1 ctx cc alt | "seven" -> p15_c7 a0 a1 ctx cc alt | "six" -> p15_c6 a0 a1 ctx cc alt | "ten" -> p15_c10 a0 a1 ctx cc alt | "three" -> p15_c3 a0 a1 ctx cc alt | "two" -> p15_c2 a0 a1 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("nb", 1) -> p15_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  tr_number(nb(V0),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nb(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("nb", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "nb" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "nb" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 ctx cc alt | Ok ->
  p15_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "nb" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  tr_number(one,1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: one *)
  match Jit.match_atomic a0 (`Atom "one" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 ctx cc alt | Ok ->
  p15_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "one" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  tr_number(two,2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: two *)
  match Jit.match_atomic a0 (`Atom "two" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (2)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c2_slow a0 a1 ctx cc alt | Ok ->
  p15_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "two" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (2)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  tr_number(three,3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: three *)
  match Jit.match_atomic a0 (`Atom "three" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c3_slow a0 a1 ctx cc alt | Ok ->
  p15_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "three" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (3)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  tr_number(four,4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: four *)
  match Jit.match_atomic a0 (`Atom "four" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 4 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (4)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c4_slow a0 a1 ctx cc alt | Ok ->
  p15_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "four" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (4)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  tr_number(five,5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: five *)
  match Jit.match_atomic a0 (`Atom "five" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 5 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (5)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c5_slow a0 a1 ctx cc alt | Ok ->
  p15_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "five" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (5)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  tr_number(six,6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: six *)
  match Jit.match_atomic a0 (`Atom "six" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 6 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (6)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c6_slow a0 a1 ctx cc alt | Ok ->
  p15_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "six" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (6)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  tr_number(seven,7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: seven *)
  match Jit.match_atomic a0 (`Atom "seven" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 7 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (7)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c7_slow a0 a1 ctx cc alt | Ok ->
  p15_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "seven" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (7)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c7_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  tr_number(eight,8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: eight *)
  match Jit.match_atomic a0 (`Atom "eight" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 8 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (8)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c8_slow a0 a1 ctx cc alt | Ok ->
  p15_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "eight" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (8)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c8_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  tr_number(nine,9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nine *)
  match Jit.match_atomic a0 (`Atom "nine" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 9 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (9)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c9_slow a0 a1 ctx cc alt | Ok ->
  p15_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "nine" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (9)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c9_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  tr_number(ten,10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ten *)
  match Jit.match_atomic a0 (`Atom "ten" : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 10 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (10)) : plTerm) with
  | Fail -> plFail alt | Slow -> p15_c10_slow a0 a1 ctx cc alt | Ok ->
  p15_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ten" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (10)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c10_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c10_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:number/3

   %% clause 0:  number(V0,V1,V2):-tr_number(V0,V1),ag_number(V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p103 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p103_c0 a0 a1 a2 ctx cc alt

(* clause 0:  number(V0,V1,V2):-tr_number(V0,V1),ag_number(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p103_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p103_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p103_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p103_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p103_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p103_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: tr_number(V0,V1) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: ag_number(V1,V2) => direct_call(p115) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p115 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:number/6

   %% clause 0:  number(nb(V0),V1,V2,V3,V4,V5):-terminal(V6,V2,V3,V4,V5),number(V6,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p34 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p34_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("nb", 1) -> p34_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  number(nb(V0),V1,V2,V3,V4,V5):-terminal(V6,V2,V3,V4,V5),number(V6,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: nb(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("nb", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "nb" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "nb" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p34_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p34_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "nb" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p34_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p34_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: terminal(V6,V2,V3,V4,V5) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V6,V0,V1) => direct_call(p103) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p103 (v6) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:@/1

   %% clause 0:  @(how).
   %% clause 1:  @(whose).
   %% clause 2:  @(there).
   %% clause 3:  @(of).
   %% clause 4:  @(@).
   %% clause 5:  @(',').
   %% clause 6:  @(s).
   %% clause 7:  @(than).
   %% clause 8:  @(at).
   %% clause 9:  @(the).
   %% clause 10:  @(not).
   %% clause 11:  @(as).
   %% clause 12:  @(that).
   %% clause 13:  @(less).
   %% clause 14:  @(more).
   %% clause 15:  @(least).
   %% clause 16:  @(most).
   %% clause 17:  @(many).
   %% clause 18:  @(where).
   %% clause 19:  @(when).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc (plPushAlt (fun alt -> p7_c1 a0 ctx cc (plPushAlt (fun alt -> p7_c2 a0 ctx cc (plPushAlt (fun alt -> p7_c3 a0 ctx cc (plPushAlt (fun alt -> p7_c4 a0 ctx cc (plPushAlt (fun alt -> p7_c5 a0 ctx cc (plPushAlt (fun alt -> p7_c6 a0 ctx cc (plPushAlt (fun alt -> p7_c7 a0 ctx cc (plPushAlt (fun alt -> p7_c8 a0 ctx cc (plPushAlt (fun alt -> p7_c9 a0 ctx cc (plPushAlt (fun alt -> p7_c10 a0 ctx cc (plPushAlt (fun alt -> p7_c11 a0 ctx cc (plPushAlt (fun alt -> p7_c12 a0 ctx cc (plPushAlt (fun alt -> p7_c13 a0 ctx cc (plPushAlt (fun alt -> p7_c14 a0 ctx cc (plPushAlt (fun alt -> p7_c15 a0 ctx cc (plPushAlt (fun alt -> p7_c16 a0 ctx cc (plPushAlt (fun alt -> p7_c17 a0 ctx cc (plPushAlt (fun alt -> p7_c18 a0 ctx cc (plPushAlt (fun alt -> p7_c19 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "," -> p7_c5 a0 ctx cc alt | "@" -> p7_c4 a0 ctx cc alt | "as" -> p7_c11 a0 ctx cc alt | "at" -> p7_c8 a0 ctx cc alt | "how" -> p7_c0 a0 ctx cc alt | "least" -> p7_c15 a0 ctx cc alt | "less" -> p7_c13 a0 ctx cc alt | "many" -> p7_c17 a0 ctx cc alt | "more" -> p7_c14 a0 ctx cc alt | "most" -> p7_c16 a0 ctx cc alt | "not" -> p7_c10 a0 ctx cc alt | "of" -> p7_c3 a0 ctx cc alt | "s" -> p7_c6 a0 ctx cc alt | "than" -> p7_c7 a0 ctx cc alt | "that" -> p7_c12 a0 ctx cc alt | "the" -> p7_c9 a0 ctx cc alt | "there" -> p7_c2 a0 ctx cc alt | "when" -> p7_c19 a0 ctx cc alt | "where" -> p7_c18 a0 ctx cc alt | "whose" -> p7_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  @(how). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: how *)
  match Jit.match_atomic a0 (`Atom "how" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 ctx cc alt | Ok ->
  p7_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "how" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  @(whose). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: whose *)
  match Jit.match_atomic a0 (`Atom "whose" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 ctx cc alt | Ok ->
  p7_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "whose" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  @(there). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: there *)
  match Jit.match_atomic a0 (`Atom "there" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c2_slow a0 ctx cc alt | Ok ->
  p7_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "there" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  @(of). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: of *)
  match Jit.match_atomic a0 (`Atom "of" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c3_slow a0 ctx cc alt | Ok ->
  p7_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "of" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  @(@). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: @ *)
  match Jit.match_atomic a0 (`Atom "@" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c4_slow a0 ctx cc alt | Ok ->
  p7_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "@" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  @(','). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: ',' *)
  match Jit.match_atomic a0 (`Atom "," : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c5_slow a0 ctx cc alt | Ok ->
  p7_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "," : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  @(s). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: s *)
  match Jit.match_atomic a0 (`Atom "s" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c6_slow a0 ctx cc alt | Ok ->
  p7_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "s" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  @(than). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: than *)
  match Jit.match_atomic a0 (`Atom "than" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c7_slow a0 ctx cc alt | Ok ->
  p7_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "than" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  @(at). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: at *)
  match Jit.match_atomic a0 (`Atom "at" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c8_slow a0 ctx cc alt | Ok ->
  p7_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "at" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  @(the). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: the *)
  match Jit.match_atomic a0 (`Atom "the" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c9_slow a0 ctx cc alt | Ok ->
  p7_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "the" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c9_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  @(not). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c10 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c10_slow a0 ctx cc alt | [] ->
  (* arg 1: not *)
  match Jit.match_atomic a0 (`Atom "not" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c10_slow a0 ctx cc alt | Ok ->
  p7_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c10_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "not" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c10_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  @(as). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c11 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c11_slow a0 ctx cc alt | [] ->
  (* arg 1: as *)
  match Jit.match_atomic a0 (`Atom "as" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c11_slow a0 ctx cc alt | Ok ->
  p7_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c11_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "as" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c11_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  @(that). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c12_slow a0 ctx cc alt | [] ->
  (* arg 1: that *)
  match Jit.match_atomic a0 (`Atom "that" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c12_slow a0 ctx cc alt | Ok ->
  p7_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c12_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "that" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c12_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  @(less). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c13 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c13_slow a0 ctx cc alt | [] ->
  (* arg 1: less *)
  match Jit.match_atomic a0 (`Atom "less" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c13_slow a0 ctx cc alt | Ok ->
  p7_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c13_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "less" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c13_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  @(more). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c14 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c14_slow a0 ctx cc alt | [] ->
  (* arg 1: more *)
  match Jit.match_atomic a0 (`Atom "more" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c14_slow a0 ctx cc alt | Ok ->
  p7_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c14_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "more" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c14_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c14_body (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  @(least). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c15 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c15_slow a0 ctx cc alt | [] ->
  (* arg 1: least *)
  match Jit.match_atomic a0 (`Atom "least" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c15_slow a0 ctx cc alt | Ok ->
  p7_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c15_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "least" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c15_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c15_body (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  @(most). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c16 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c16_slow a0 ctx cc alt | [] ->
  (* arg 1: most *)
  match Jit.match_atomic a0 (`Atom "most" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c16_slow a0 ctx cc alt | Ok ->
  p7_c16_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c16_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "most" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c16_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c16_body (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  @(many). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c17 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c17_slow a0 ctx cc alt | [] ->
  (* arg 1: many *)
  match Jit.match_atomic a0 (`Atom "many" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c17_slow a0 ctx cc alt | Ok ->
  p7_c17_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c17_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "many" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c17_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c17_body (ctx:pl_context) cc alt =
  cc alt

(* clause 18:  @(where). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c18 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c18_slow a0 ctx cc alt | [] ->
  (* arg 1: where *)
  match Jit.match_atomic a0 (`Atom "where" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c18_slow a0 ctx cc alt | Ok ->
  p7_c18_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c18_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "where" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c18_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c18_body (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  @(when). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c19 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c19_slow a0 ctx cc alt | [] ->
  (* arg 1: when *)
  match Jit.match_atomic a0 (`Atom "when" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c19_slow a0 ctx cc alt | Ok ->
  p7_c19_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c19_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "when" : plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c19_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c19_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:@/5

   %% clause 0:  @(V0,V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),@(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p68 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p68_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  @(V0,V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),@(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p68_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p68_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: terminal(V0,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:sup_adv/5

   %% clause 0:  sup_adv(least,V0,V1,V2,V3):- @(least,V0,V1,V2,V3).
   %% clause 1:  sup_adv(most,V0,V1,V2,V3):- @(most,V0,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p114 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p114_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p114_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> (match s with "least" -> p114_c0 a0 a1 a2 a3 a4 ctx cc alt | "most" -> p114_c1 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sup_adv(least,V0,V1,V2,V3):- @(least,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p114_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p114_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: least *)
  match Jit.match_atomic a0 (`Atom "least" : plTerm) with
  | Fail -> plFail alt | Slow -> p114_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p114_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p114_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "least" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p114_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p114_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(least,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "least" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  sup_adv(most,V0,V1,V2,V3):- @(most,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p114_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p114_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: most *)
  match Jit.match_atomic a0 (`Atom "most" : plTerm) with
  | Fail -> plFail alt | Slow -> p114_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p114_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p114_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "most" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p114_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p114_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(most,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "most" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:comp_adv/5

   %% clause 0:  comp_adv(less,V0,V1,V2,V3):- @(less,V0,V1,V2,V3).
   %% clause 1:  comp_adv(more,V0,V1,V2,V3):- @(more,V0,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p142 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p142_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p142_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> (match s with "less" -> p142_c0 a0 a1 a2 a3 a4 ctx cc alt | "more" -> p142_c1 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  comp_adv(less,V0,V1,V2,V3):- @(less,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p142_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p142_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: less *)
  match Jit.match_atomic a0 (`Atom "less" : plTerm) with
  | Fail -> plFail alt | Slow -> p142_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p142_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p142_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "less" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p142_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p142_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(less,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "less" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  comp_adv(more,V0,V1,V2,V3):- @(more,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p142_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p142_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: more *)
  match Jit.match_atomic a0 (`Atom "more" : plTerm) with
  | Fail -> plFail alt | Slow -> p142_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p142_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p142_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "more" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p142_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p142_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(more,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "more" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:neg_adv/6

   %% clause 0:  neg_adv(V0,not+V0,V1,V2,V3,V4):- @(not,V1,V2,V3,V4).
   %% clause 1:  neg_adv(V0,V0,V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  neg_adv(V0,not+V0,V1,V2,V3,V4):- @(not,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: not+V0 *)
  let st = match pl_deref a1 with
    | `Compound2 ("+", x2, x3) ->
        (match Jit.match_atomic x2 (`Atom "not" : plTerm) with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x3 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| (`Atom "not" : plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "+" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p3_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "+" [| (`Atom "not" : plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: @(not,V1,V2,V3,V4) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "not" : plTerm)) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  neg_adv(V0,V0,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p3_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v2 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:sup_op/2

   %% clause 0:  sup_op(least,not+less).
   %% clause 1:  sup_op(most,not+more).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p62 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p62_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p62_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "least" -> p62_c0 a0 a1 ctx cc alt | "most" -> p62_c1 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sup_op(least,not+less). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p62_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: least *)
  match Jit.match_atomic a0 (`Atom "least" : plTerm) with
  | Fail -> plFail alt | Slow -> p62_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not+less *)
  match Jit.match_ground a1 k93 with
  | Fail -> plFail alt | Slow -> p62_c0_slow a0 a1 ctx cc alt | Ok ->
  p62_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "least" : plTerm) (fun alt -> Jit.unify a1 k93 (fun alt -> flush_wakeups (fun alt -> p62_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p62_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  sup_op(most,not+more). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p62_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: most *)
  match Jit.match_atomic a0 (`Atom "most" : plTerm) with
  | Fail -> plFail alt | Slow -> p62_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not+more *)
  match Jit.match_ground a1 k94 with
  | Fail -> plFail alt | Slow -> p62_c1_slow a0 a1 ctx cc alt | Ok ->
  p62_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "most" : plTerm) (fun alt -> Jit.unify a1 k94 (fun alt -> flush_wakeups (fun alt -> p62_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p62_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:quant/6

   %% clause 0:  quant(V0,indef,V1,V2,V3,V4):-neg_adv(V7,V0,V1,V8,V3,V9),comp_adv(V7,V8,V5,V9,V6),@(than,V5,V2,V6,V4).
   %% clause 1:  quant(V0,indef,V1,V2,V3,V4):- @(at,V1,V6,V3,V7),sup_adv(V5,V6,V2,V7,V4),sup_op(V5,V0).
   %% clause 2:  quant(the,def,V0,V1,V2,V3):- @(the,V0,V1,V2,V3).
   %% clause 3:  quant(same,indef,V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p42 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p42_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "same" -> p42_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | "the" -> p42_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | _ -> p42_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt))
  | _ -> p42_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p42_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  quant(V0,indef,V1,V2,V3,V4):-neg_adv(V7,V0,V1,V8,V3,V9),comp_adv(V7,V8,V5,V9,V6),@(than,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: indef *)
  match Jit.match_atomic a1 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p42_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p42_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "indef" : plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p42_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: neg_adv(V7,V0,V1,V8,V3,V9) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v7) (v0) (v1) (v8) (v3) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: comp_adv(V7,V8,V5,V9,V6) => direct_call(p142) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p142 (v7) (v8) (v5) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(than,V5,V2,V6,V4) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "than" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  quant(V0,indef,V1,V2,V3,V4):- @(at,V1,V6,V3,V7),sup_adv(V5,V6,V2,V7,V4),sup_op(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: indef *)
  match Jit.match_atomic a1 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p42_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p42_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "indef" : plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p42_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (* jit: @(at,V1,V6,V3,V7) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "at" : plTerm)) (v1) (v6) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sup_adv(V5,V6,V2,V7,V4) => direct_call(p114) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p114 (v5) (v6) (v2) (v7) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sup_op(V5,V0) => direct_call(p62) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  quant(the,def,V0,V1,V2,V3):- @(the,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: the *)
  match Jit.match_atomic a0 (`Atom "the" : plTerm) with
  | Fail -> plFail alt | Slow -> p42_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: def *)
  match Jit.match_atomic a1 (`Atom "def" : plTerm) with
  | Fail -> plFail alt | Slow -> p42_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  p42_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "the" : plTerm) (fun alt -> Jit.unify a1 (`Atom "def" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups (fun alt -> p42_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(the,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "the" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  quant(same,indef,V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: same *)
  match Jit.match_atomic a0 (`Atom "same" : plTerm) with
  | Fail -> plFail alt | Slow -> p42_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: indef *)
  match Jit.match_atomic a1 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p42_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p42_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: V1 *)
  match Jit.unify_sync v1 a5 with
  | Fail -> plFail alt | Slow -> p42_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p42_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "same" : plTerm) (fun alt -> Jit.unify a1 (`Atom "indef" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v1 (fun alt -> flush_wakeups (fun alt -> p42_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c3_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:quant_phrase/7

   %% clause 0:  quant_phrase(quant(V1,V0),V2,V3,V4,V5,V6,V7):-quant(V1,V3,V4,V8,V6,V9),number(V0,V2,V8,V5,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p107 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p107_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("quant", 2) -> p107_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quant_phrase(quant(V1,V0),V2,V3,V4,V5,V6,V7):-quant(V1,V3,V4,V8,V6,V9),number(V0,V2,V8,V5,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p107_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p107_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: quant(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("quant", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quant" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "quant" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p107_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  p107_c0_body v1 v0 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p107_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quant" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> flush_wakeups (fun alt -> p107_c0_body v1 v0 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p107_c0_body v1 v0 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: quant(V1,V3,V4,V8,V6,V9) => direct_call(p42) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v1) (v3) (v4) (v8) (v6) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V0,V2,V8,V5,V9,V7) => direct_call(p34) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v0) (v2) (v8) (v5) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:virtual/3

   %% clause 0:  virtual(V0,x(V1,nonterminal,V0,V2),V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p37 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p37_c0 a0 a1 a2 ctx cc alt

(* clause 0:  virtual(V0,x(V1,nonterminal,V0,V2),V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: x(V1,nonterminal,V0,V2) *)
  let st, v1, v2 = match pl_deref a1 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let v1 = xs.(0) in let x71 = xs.(1) in let x72 = xs.(2) in let v2 = xs.(3) in
        match Jit.match_atomic x71 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        match Jit.unify_sync v0 x72 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| v1; (`Atom "nonterminal" : plTerm); v0; v2 |]) :> plTerm), v1, v2)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  match Jit.unify_sync v2 a2 with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "x" [| v1; (`Atom "nonterminal" : plTerm); v0; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p37_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:det/4

   %% clause 0:  det(the,V0,the(V0),def).
   %% clause 1:  det(a,sin,a,indef).
   %% clause 2:  det(an,sin,a,indef).
   %% clause 3:  det(every,sin,every,indef).
   %% clause 4:  det(some,V0,some,indef).
   %% clause 5:  det(any,V0,any,indef).
   %% clause 6:  det(all,plu,all,indef).
   %% clause 7:  det(each,sin,each,indef).
   %% clause 8:  det(no,V0,no,indef).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p64 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p64_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c5 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c6 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c7 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p64_c8 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "a" -> p64_c1 a0 a1 a2 a3 ctx cc alt | "all" -> p64_c6 a0 a1 a2 a3 ctx cc alt | "an" -> p64_c2 a0 a1 a2 a3 ctx cc alt | "any" -> p64_c5 a0 a1 a2 a3 ctx cc alt | "each" -> p64_c7 a0 a1 a2 a3 ctx cc alt | "every" -> p64_c3 a0 a1 a2 a3 ctx cc alt | "no" -> p64_c8 a0 a1 a2 a3 ctx cc alt | "some" -> p64_c4 a0 a1 a2 a3 ctx cc alt | "the" -> p64_c0 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  det(the,V0,the(V0),def). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: the *)
  match Jit.match_atomic a0 (`Atom "the" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: the(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("the", x95) ->
        (match Jit.unify_sync v0 x95 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "the" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "the" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p64_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: def *)
  match Jit.match_atomic a3 (`Atom "def" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "the" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "the" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a3 (`Atom "def" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c0_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  det(a,sin,a,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: a *)
  match Jit.match_atomic a0 (`Atom "a" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: sin *)
  match Jit.match_atomic a1 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: a *)
  match Jit.match_atomic a2 (`Atom "a" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "a" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a2 (`Atom "a" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c1_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  det(an,sin,a,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: an *)
  match Jit.match_atomic a0 (`Atom "an" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: sin *)
  match Jit.match_atomic a1 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: a *)
  match Jit.match_atomic a2 (`Atom "a" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "an" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a2 (`Atom "a" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c2_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  det(every,sin,every,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: every *)
  match Jit.match_atomic a0 (`Atom "every" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: sin *)
  match Jit.match_atomic a1 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: every *)
  match Jit.match_atomic a2 (`Atom "every" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "every" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a2 (`Atom "every" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c3_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  det(some,V0,some,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: some *)
  match Jit.match_atomic a0 (`Atom "some" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: some *)
  match Jit.match_atomic a2 (`Atom "some" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c4_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "some" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "some" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c4_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c4_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  det(any,V0,any,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c5_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: any *)
  match Jit.match_atomic a0 (`Atom "any" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: any *)
  match Jit.match_atomic a2 (`Atom "any" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "any" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "any" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c5_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c5_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  det(all,plu,all,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c6_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: all *)
  match Jit.match_atomic a0 (`Atom "all" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: plu *)
  match Jit.match_atomic a1 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: all *)
  match Jit.match_atomic a2 (`Atom "all" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c6_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "all" : plTerm) (fun alt -> Jit.unify a1 (`Atom "plu" : plTerm) (fun alt -> Jit.unify a2 (`Atom "all" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c6_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  det(each,sin,each,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c7_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: each *)
  match Jit.match_atomic a0 (`Atom "each" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: sin *)
  match Jit.match_atomic a1 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: each *)
  match Jit.match_atomic a2 (`Atom "each" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c7_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "each" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sin" : plTerm) (fun alt -> Jit.unify a2 (`Atom "each" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c7_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  det(no,V0,no,indef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c8_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atomic a0 (`Atom "no" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: no *)
  match Jit.match_atomic a2 (`Atom "no" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p64_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p64_c8_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c8_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "no" : plTerm) (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p64_c8_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c8_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:det/7

   %% clause 0:  det(V0,V1,V2,V3,V3,V4,V5):-virtual(det(V0,V1,V2),V4,V5).
   %% clause 1:  det(det(V0),V1,V2,V3,V4,V5,V6):-terminal(V7,V3,V4,V5,V6),det(V7,V1,V0,V2).
   %% clause 2:  det(generic,V0,generic,V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "generic" -> p23_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | _ -> p23_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("det", 1) -> p23_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | _ -> p23_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt)
  | _ -> p23_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  det(V0,V1,V2,V3,V3,V4,V5):-virtual(det(V0,V1,V2),V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p23_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: virtual(det(V0,V1,V2),V4,V5) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "det" [| v0; v1; v2 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  det(det(V0),V1,V2,V3,V4,V5,V6):-terminal(V7,V3,V4,V5,V6),det(V7,V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: det(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("det", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "det" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "det" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p23_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "det" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: terminal(V7,V3,V4,V5,V6) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v7) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: det(V7,V1,V0,V2) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v7) (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  det(generic,V0,generic,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: generic *)
  match Jit.match_atomic a0 (`Atom "generic" : plTerm) with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: generic *)
  match Jit.match_atomic a2 (`Atom "generic" : plTerm) with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  p23_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "generic" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "generic" : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v2 (fun alt -> flush_wakeups (fun alt -> p23_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:determiner/7

   %% clause 0:  determiner(V0,V1,V2,V3,V4,V5,V6):-det(V0,V1,V2,V3,V4,V5,V6).
   %% clause 1:  determiner(V0,V1,V2,V3,V4,V5,V6):-quant_phrase(V0,V1,V2,V3,V4,V5,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p122 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p122_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p122_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  determiner(V0,V1,V2,V3,V4,V5,V6):-det(V0,V1,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p122_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p122_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p122_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p122_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p122_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p122_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: det(V0,V1,V2,V3,V4,V5,V6) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  determiner(V0,V1,V2,V3,V4,V5,V6):-quant_phrase(V0,V1,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p122_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p122_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p122_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p122_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p122_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p122_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: quant_phrase(V0,V1,V2,V3,V4,V5,V6) => direct_call(p107) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p107 (v0) (v1) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:np_all/1

   %% clause 0:  np_all(#(1,1,1,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p130 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p130_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p130_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  np_all(#(1,1,1,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p130_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p130_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(1,1,1,0) *)
  match Jit.match_ground a0 k211 with
  | Fail -> plFail alt | Slow -> p130_c0_slow a0 ctx cc alt | Ok ->
  p130_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p130_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k211 (fun alt -> flush_wakeups (fun alt -> p130_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p130_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:s_all/1

   %% clause 0:  s_all(#(1,0,1,1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p136 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p136_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p136_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  s_all(#(1,0,1,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p136_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p136_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(1,0,1,1) *)
  match Jit.match_ground a0 k241 with
  | Fail -> plFail alt | Slow -> p136_c0_slow a0 ctx cc alt | Ok ->
  p136_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p136_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k241 (fun alt -> flush_wakeups (fun alt -> p136_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p136_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:adj/2

   %% clause 0:  adj(minimum,restr).
   %% clause 1:  adj(maximum,restr).
   %% clause 2:  adj(average,restr).
   %% clause 3:  adj(total,restr).
   %% clause 4:  adj(african,restr).
   %% clause 5:  adj(american,restr).
   %% clause 6:  adj(asian,restr).
   %% clause 7:  adj(european,restr).
   %% clause 8:  adj(great,quant).
   %% clause 9:  adj(big,quant).
   %% clause 10:  adj(small,quant).
   %% clause 11:  adj(large,quant).
   %% clause 12:  adj(old,quant).
   %% clause 13:  adj(new,quant).
   %% clause 14:  adj(populous,quant).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p139 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p139_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p139_c14 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "african" -> p139_c4 a0 a1 ctx cc alt | "american" -> p139_c5 a0 a1 ctx cc alt | "asian" -> p139_c6 a0 a1 ctx cc alt | "average" -> p139_c2 a0 a1 ctx cc alt | "big" -> p139_c9 a0 a1 ctx cc alt | "european" -> p139_c7 a0 a1 ctx cc alt | "great" -> p139_c8 a0 a1 ctx cc alt | "large" -> p139_c11 a0 a1 ctx cc alt | "maximum" -> p139_c1 a0 a1 ctx cc alt | "minimum" -> p139_c0 a0 a1 ctx cc alt | "new" -> p139_c13 a0 a1 ctx cc alt | "old" -> p139_c12 a0 a1 ctx cc alt | "populous" -> p139_c14 a0 a1 ctx cc alt | "small" -> p139_c10 a0 a1 ctx cc alt | "total" -> p139_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  adj(minimum,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: minimum *)
  match Jit.match_atomic a0 (`Atom "minimum" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c0_slow a0 a1 ctx cc alt | Ok ->
  p139_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "minimum" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  adj(maximum,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: maximum *)
  match Jit.match_atomic a0 (`Atom "maximum" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c1_slow a0 a1 ctx cc alt | Ok ->
  p139_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "maximum" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  adj(average,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: average *)
  match Jit.match_atomic a0 (`Atom "average" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c2_slow a0 a1 ctx cc alt | Ok ->
  p139_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "average" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  adj(total,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: total *)
  match Jit.match_atomic a0 (`Atom "total" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c3_slow a0 a1 ctx cc alt | Ok ->
  p139_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "total" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  adj(african,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: african *)
  match Jit.match_atomic a0 (`Atom "african" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c4_slow a0 a1 ctx cc alt | Ok ->
  p139_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "african" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  adj(american,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: american *)
  match Jit.match_atomic a0 (`Atom "american" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c5_slow a0 a1 ctx cc alt | Ok ->
  p139_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "american" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  adj(asian,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: asian *)
  match Jit.match_atomic a0 (`Atom "asian" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c6_slow a0 a1 ctx cc alt | Ok ->
  p139_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "asian" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  adj(european,restr). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: european *)
  match Jit.match_atomic a0 (`Atom "european" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: restr *)
  match Jit.match_atomic a1 (`Atom "restr" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c7_slow a0 a1 ctx cc alt | Ok ->
  p139_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "european" : plTerm) (fun alt -> Jit.unify a1 (`Atom "restr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c7_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  adj(great,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: great *)
  match Jit.match_atomic a0 (`Atom "great" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c8_slow a0 a1 ctx cc alt | Ok ->
  p139_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "great" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c8_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  adj(big,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: big *)
  match Jit.match_atomic a0 (`Atom "big" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c9_slow a0 a1 ctx cc alt | Ok ->
  p139_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "big" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c9_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  adj(small,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: small *)
  match Jit.match_atomic a0 (`Atom "small" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c10_slow a0 a1 ctx cc alt | Ok ->
  p139_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "small" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c10_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  adj(large,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: large *)
  match Jit.match_atomic a0 (`Atom "large" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c11_slow a0 a1 ctx cc alt | Ok ->
  p139_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c11_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "large" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c11_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  adj(old,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: old *)
  match Jit.match_atomic a0 (`Atom "old" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c12_slow a0 a1 ctx cc alt | Ok ->
  p139_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c12_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "old" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c12_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  adj(new,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: new *)
  match Jit.match_atomic a0 (`Atom "new" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c13_slow a0 a1 ctx cc alt | Ok ->
  p139_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c13_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "new" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c13_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  adj(populous,quant). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p139_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p139_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: populous *)
  match Jit.match_atomic a0 (`Atom "populous" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quant *)
  match Jit.match_atomic a1 (`Atom "quant" : plTerm) with
  | Fail -> plFail alt | Slow -> p139_c14_slow a0 a1 ctx cc alt | Ok ->
  p139_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p139_c14_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "populous" : plTerm) (fun alt -> Jit.unify a1 (`Atom "quant" : plTerm) (fun alt -> flush_wakeups (fun alt -> p139_c14_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p139_c14_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:adj/6

   %% clause 0:  adj(V0,adj(V1),V2,V3,V4,V5):-terminal(V1,V2,V3,V4,V5),adj(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p156 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p156_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  adj(V0,adj(V1),V2,V3,V4,V5):-terminal(V1,V2,V3,V4,V5),adj(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p156_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p156_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: adj(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("adj", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "adj" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "adj" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p156_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p156_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p156_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "adj" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p156_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p156_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: terminal(V1,V2,V3,V4,V5) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adj(V1,V0) => direct_call(p139) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p139 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:sup_adj/2

   %% clause 0:  sup_adj(biggest,big).
   %% clause 1:  sup_adj(smallest,small).
   %% clause 2:  sup_adj(largest,large).
   %% clause 3:  sup_adj(oldest,old).
   %% clause 4:  sup_adj(newest,new).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p144 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p144_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p144_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p144_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p144_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p144_c4 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "biggest" -> p144_c0 a0 a1 ctx cc alt | "largest" -> p144_c2 a0 a1 ctx cc alt | "newest" -> p144_c4 a0 a1 ctx cc alt | "oldest" -> p144_c3 a0 a1 ctx cc alt | "smallest" -> p144_c1 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sup_adj(biggest,big). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p144_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p144_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: biggest *)
  match Jit.match_atomic a0 (`Atom "biggest" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: big *)
  match Jit.match_atomic a1 (`Atom "big" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c0_slow a0 a1 ctx cc alt | Ok ->
  p144_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p144_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "biggest" : plTerm) (fun alt -> Jit.unify a1 (`Atom "big" : plTerm) (fun alt -> flush_wakeups (fun alt -> p144_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p144_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  sup_adj(smallest,small). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p144_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p144_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: smallest *)
  match Jit.match_atomic a0 (`Atom "smallest" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: small *)
  match Jit.match_atomic a1 (`Atom "small" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c1_slow a0 a1 ctx cc alt | Ok ->
  p144_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p144_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "smallest" : plTerm) (fun alt -> Jit.unify a1 (`Atom "small" : plTerm) (fun alt -> flush_wakeups (fun alt -> p144_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p144_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  sup_adj(largest,large). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p144_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p144_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: largest *)
  match Jit.match_atomic a0 (`Atom "largest" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: large *)
  match Jit.match_atomic a1 (`Atom "large" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c2_slow a0 a1 ctx cc alt | Ok ->
  p144_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p144_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "largest" : plTerm) (fun alt -> Jit.unify a1 (`Atom "large" : plTerm) (fun alt -> flush_wakeups (fun alt -> p144_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p144_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  sup_adj(oldest,old). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p144_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p144_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: oldest *)
  match Jit.match_atomic a0 (`Atom "oldest" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: old *)
  match Jit.match_atomic a1 (`Atom "old" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c3_slow a0 a1 ctx cc alt | Ok ->
  p144_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p144_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "oldest" : plTerm) (fun alt -> Jit.unify a1 (`Atom "old" : plTerm) (fun alt -> flush_wakeups (fun alt -> p144_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p144_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  sup_adj(newest,new). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p144_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p144_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: newest *)
  match Jit.match_atomic a0 (`Atom "newest" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: new *)
  match Jit.match_atomic a1 (`Atom "new" : plTerm) with
  | Fail -> plFail alt | Slow -> p144_c4_slow a0 a1 ctx cc alt | Ok ->
  p144_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p144_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "newest" : plTerm) (fun alt -> Jit.unify a1 (`Atom "new" : plTerm) (fun alt -> flush_wakeups (fun alt -> p144_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p144_c4_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:sup_adj/5

   %% clause 0:  sup_adj(adj(V0),V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),sup_adj(V5,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("adj", 1) -> p2_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sup_adj(adj(V0),V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),sup_adj(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: adj(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("adj", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "adj" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "adj" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p2_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "adj" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: terminal(V5,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sup_adj(V5,V0) => direct_call(p144) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p144 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:sup_phrase/5

   %% clause 0:  sup_phrase(sup(most,V0),V1,V2,V3,V4):-sup_adj(V0,V1,V2,V3,V4).
   %% clause 1:  sup_phrase(sup(V1,V0),V2,V3,V4,V5):-sup_adv(V1,V2,V6,V4,V7),adj(quant,V0,V6,V3,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p38_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("sup", 2) -> p38_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sup_phrase(sup(most,V0),V1,V2,V3,V4):-sup_adj(V0,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: sup(most,V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("sup", x73, v0) ->
        (match Jit.match_atomic x73 (`Atom "most" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sup" [| (`Atom "most" : plTerm); v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sup" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p38_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p38_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sup" [| (`Atom "most" : plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p38_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: sup_adj(V0,V1,V2,V3,V4) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  sup_phrase(sup(V1,V0),V2,V3,V4,V5):-sup_adv(V1,V2,V6,V4,V7),adj(quant,V0,V6,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: sup(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("sup", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sup" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "sup" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p38_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  p38_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sup" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> flush_wakeups (fun alt -> p38_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (* jit: sup_adv(V1,V2,V6,V4,V7) => direct_call(p114) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p114 (v1) (v2) (v6) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adj(quant,V0,V6,V3,V7,V5) => direct_call(p156) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p156 ((`Atom "quant" : plTerm)) (v0) (v6) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:pre_adj/5

   %% clause 0:  pre_adj(V0,V1,V2,V3,V4):-adj(V5,V0,V1,V2,V3,V4).
   %% clause 1:  pre_adj(V0,V1,V2,V3,V4):-sup_phrase(V0,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p126 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p126_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p126_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  pre_adj(V0,V1,V2,V3,V4):-adj(V5,V0,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p126_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p126_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p126_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p126_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p126_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p126_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: adj(V5,V0,V1,V2,V3,V4) => direct_call(p156) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p156 (v5) (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  pre_adj(V0,V1,V2,V3,V4):-sup_phrase(V0,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p126_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p126_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p126_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p126_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p126_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p126_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: sup_phrase(V0,V1,V2,V3,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:adjs/5

   %% clause 0:  adjs([V1|V0],V2,V3,V4,V5):-pre_adj(V1,V2,V6,V4,V7),adjs(V0,V6,V3,V7,V5).
   %% clause 1:  adjs([],V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p28_c1 a0 a1 a2 a3 a4 ctx cc alt
  | #is_CONS -> p28_c0 a0 a1 a2 a3 a4 ctx cc alt
  | _ -> plFail alt

(* clause 0:  adjs([V1|V0],V2,V3,V4,V5):-pre_adj(V1,V2,V6,V4,V7),adjs(V0,V6,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  p28_c0_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (* jit: pre_adj(V1,V2,V6,V4,V7) => direct_call(p126) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p126 (v1) (v2) (v6) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adjs(V0,V6,V3,V7,V5) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (v6) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  adjs([],V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p28_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> flush_wakeups (fun alt -> p28_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:noun_sin/1

   %% clause 0:  noun_sin(average).
   %% clause 1:  noun_sin(total).
   %% clause 2:  noun_sin(sum).
   %% clause 3:  noun_sin(degree).
   %% clause 4:  noun_sin(sqmile).
   %% clause 5:  noun_sin(ksqmile).
   %% clause 6:  noun_sin(thousand).
   %% clause 7:  noun_sin(million).
   %% clause 8:  noun_sin(time).
   %% clause 9:  noun_sin(place).
   %% clause 10:  noun_sin(area).
   %% clause 11:  noun_sin(capital).
   %% clause 12:  noun_sin(city).
   %% clause 13:  noun_sin(continent).
   %% clause 14:  noun_sin(country).
   %% clause 15:  noun_sin(latitude).
   %% clause 16:  noun_sin(longitude).
   %% clause 17:  noun_sin(ocean).
   %% clause 18:  noun_sin(person).
   %% clause 19:  noun_sin(population).
   %% clause 20:  noun_sin(region).
   %% clause 21:  noun_sin(river).
   %% clause 22:  noun_sin(sea).
   %% clause 23:  noun_sin(seamass).
   %% clause 24:  noun_sin(number).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p132 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p132_c0 a0 ctx cc (plPushAlt (fun alt -> p132_c1 a0 ctx cc (plPushAlt (fun alt -> p132_c2 a0 ctx cc (plPushAlt (fun alt -> p132_c3 a0 ctx cc (plPushAlt (fun alt -> p132_c4 a0 ctx cc (plPushAlt (fun alt -> p132_c5 a0 ctx cc (plPushAlt (fun alt -> p132_c6 a0 ctx cc (plPushAlt (fun alt -> p132_c7 a0 ctx cc (plPushAlt (fun alt -> p132_c8 a0 ctx cc (plPushAlt (fun alt -> p132_c9 a0 ctx cc (plPushAlt (fun alt -> p132_c10 a0 ctx cc (plPushAlt (fun alt -> p132_c11 a0 ctx cc (plPushAlt (fun alt -> p132_c12 a0 ctx cc (plPushAlt (fun alt -> p132_c13 a0 ctx cc (plPushAlt (fun alt -> p132_c14 a0 ctx cc (plPushAlt (fun alt -> p132_c15 a0 ctx cc (plPushAlt (fun alt -> p132_c16 a0 ctx cc (plPushAlt (fun alt -> p132_c17 a0 ctx cc (plPushAlt (fun alt -> p132_c18 a0 ctx cc (plPushAlt (fun alt -> p132_c19 a0 ctx cc (plPushAlt (fun alt -> p132_c20 a0 ctx cc (plPushAlt (fun alt -> p132_c21 a0 ctx cc (plPushAlt (fun alt -> p132_c22 a0 ctx cc (plPushAlt (fun alt -> p132_c23 a0 ctx cc (plPushAlt (fun alt -> p132_c24 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "area" -> p132_c10 a0 ctx cc alt | "average" -> p132_c0 a0 ctx cc alt | "capital" -> p132_c11 a0 ctx cc alt | "city" -> p132_c12 a0 ctx cc alt | "continent" -> p132_c13 a0 ctx cc alt | "country" -> p132_c14 a0 ctx cc alt | "degree" -> p132_c3 a0 ctx cc alt | "ksqmile" -> p132_c5 a0 ctx cc alt | "latitude" -> p132_c15 a0 ctx cc alt | "longitude" -> p132_c16 a0 ctx cc alt | "million" -> p132_c7 a0 ctx cc alt | "number" -> p132_c24 a0 ctx cc alt | "ocean" -> p132_c17 a0 ctx cc alt | "person" -> p132_c18 a0 ctx cc alt | "place" -> p132_c9 a0 ctx cc alt | "population" -> p132_c19 a0 ctx cc alt | "region" -> p132_c20 a0 ctx cc alt | "river" -> p132_c21 a0 ctx cc alt | "sea" -> p132_c22 a0 ctx cc alt | "seamass" -> p132_c23 a0 ctx cc alt | "sqmile" -> p132_c4 a0 ctx cc alt | "sum" -> p132_c2 a0 ctx cc alt | "thousand" -> p132_c6 a0 ctx cc alt | "time" -> p132_c8 a0 ctx cc alt | "total" -> p132_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  noun_sin(average). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: average *)
  match Jit.match_atomic a0 (`Atom "average" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c0_slow a0 ctx cc alt | Ok ->
  p132_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "average" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  noun_sin(total). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: total *)
  match Jit.match_atomic a0 (`Atom "total" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c1_slow a0 ctx cc alt | Ok ->
  p132_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "total" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  noun_sin(sum). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: sum *)
  match Jit.match_atomic a0 (`Atom "sum" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c2_slow a0 ctx cc alt | Ok ->
  p132_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "sum" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  noun_sin(degree). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: degree *)
  match Jit.match_atomic a0 (`Atom "degree" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c3_slow a0 ctx cc alt | Ok ->
  p132_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "degree" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  noun_sin(sqmile). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: sqmile *)
  match Jit.match_atomic a0 (`Atom "sqmile" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c4_slow a0 ctx cc alt | Ok ->
  p132_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "sqmile" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  noun_sin(ksqmile). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: ksqmile *)
  match Jit.match_atomic a0 (`Atom "ksqmile" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c5_slow a0 ctx cc alt | Ok ->
  p132_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ksqmile" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  noun_sin(thousand). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: thousand *)
  match Jit.match_atomic a0 (`Atom "thousand" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c6_slow a0 ctx cc alt | Ok ->
  p132_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "thousand" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  noun_sin(million). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: million *)
  match Jit.match_atomic a0 (`Atom "million" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c7_slow a0 ctx cc alt | Ok ->
  p132_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "million" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  noun_sin(time). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: time *)
  match Jit.match_atomic a0 (`Atom "time" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c8_slow a0 ctx cc alt | Ok ->
  p132_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "time" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  noun_sin(place). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: place *)
  match Jit.match_atomic a0 (`Atom "place" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c9_slow a0 ctx cc alt | Ok ->
  p132_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "place" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c9_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  noun_sin(area). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c10 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c10_slow a0 ctx cc alt | [] ->
  (* arg 1: area *)
  match Jit.match_atomic a0 (`Atom "area" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c10_slow a0 ctx cc alt | Ok ->
  p132_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c10_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "area" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c10_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  noun_sin(capital). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c11 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c11_slow a0 ctx cc alt | [] ->
  (* arg 1: capital *)
  match Jit.match_atomic a0 (`Atom "capital" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c11_slow a0 ctx cc alt | Ok ->
  p132_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c11_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "capital" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c11_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  noun_sin(city). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c12_slow a0 ctx cc alt | [] ->
  (* arg 1: city *)
  match Jit.match_atomic a0 (`Atom "city" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c12_slow a0 ctx cc alt | Ok ->
  p132_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c12_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "city" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c12_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  noun_sin(continent). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c13 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c13_slow a0 ctx cc alt | [] ->
  (* arg 1: continent *)
  match Jit.match_atomic a0 (`Atom "continent" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c13_slow a0 ctx cc alt | Ok ->
  p132_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c13_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "continent" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c13_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  noun_sin(country). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c14 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c14_slow a0 ctx cc alt | [] ->
  (* arg 1: country *)
  match Jit.match_atomic a0 (`Atom "country" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c14_slow a0 ctx cc alt | Ok ->
  p132_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c14_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "country" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c14_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c14_body (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  noun_sin(latitude). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c15 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c15_slow a0 ctx cc alt | [] ->
  (* arg 1: latitude *)
  match Jit.match_atomic a0 (`Atom "latitude" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c15_slow a0 ctx cc alt | Ok ->
  p132_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c15_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "latitude" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c15_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c15_body (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  noun_sin(longitude). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c16 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c16_slow a0 ctx cc alt | [] ->
  (* arg 1: longitude *)
  match Jit.match_atomic a0 (`Atom "longitude" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c16_slow a0 ctx cc alt | Ok ->
  p132_c16_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c16_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "longitude" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c16_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c16_body (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  noun_sin(ocean). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c17 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c17_slow a0 ctx cc alt | [] ->
  (* arg 1: ocean *)
  match Jit.match_atomic a0 (`Atom "ocean" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c17_slow a0 ctx cc alt | Ok ->
  p132_c17_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c17_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ocean" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c17_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c17_body (ctx:pl_context) cc alt =
  cc alt

(* clause 18:  noun_sin(person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c18 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c18_slow a0 ctx cc alt | [] ->
  (* arg 1: person *)
  match Jit.match_atomic a0 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c18_slow a0 ctx cc alt | Ok ->
  p132_c18_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c18_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c18_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c18_body (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  noun_sin(population). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c19 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c19_slow a0 ctx cc alt | [] ->
  (* arg 1: population *)
  match Jit.match_atomic a0 (`Atom "population" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c19_slow a0 ctx cc alt | Ok ->
  p132_c19_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c19_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "population" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c19_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c19_body (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  noun_sin(region). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c20 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c20_slow a0 ctx cc alt | [] ->
  (* arg 1: region *)
  match Jit.match_atomic a0 (`Atom "region" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c20_slow a0 ctx cc alt | Ok ->
  p132_c20_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c20_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "region" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c20_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c20_body (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  noun_sin(river). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c21 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c21_slow a0 ctx cc alt | [] ->
  (* arg 1: river *)
  match Jit.match_atomic a0 (`Atom "river" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c21_slow a0 ctx cc alt | Ok ->
  p132_c21_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c21_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "river" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c21_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c21_body (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  noun_sin(sea). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c22 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c22_slow a0 ctx cc alt | [] ->
  (* arg 1: sea *)
  match Jit.match_atomic a0 (`Atom "sea" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c22_slow a0 ctx cc alt | Ok ->
  p132_c22_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c22_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "sea" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c22_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c22_body (ctx:pl_context) cc alt =
  cc alt

(* clause 23:  noun_sin(seamass). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c23 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c23_slow a0 ctx cc alt | [] ->
  (* arg 1: seamass *)
  match Jit.match_atomic a0 (`Atom "seamass" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c23_slow a0 ctx cc alt | Ok ->
  p132_c23_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c23_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "seamass" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c23_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c23_body (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  noun_sin(number). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p132_c24 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p132_c24_slow a0 ctx cc alt | [] ->
  (* arg 1: number *)
  match Jit.match_atomic a0 (`Atom "number" : plTerm) with
  | Fail -> plFail alt | Slow -> p132_c24_slow a0 ctx cc alt | Ok ->
  p132_c24_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p132_c24_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "number" : plTerm) (fun alt -> flush_wakeups (fun alt -> p132_c24_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p132_c24_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:noun_plu/2

   %% clause 0:  noun_plu(averages,average).
   %% clause 1:  noun_plu(totals,total).
   %% clause 2:  noun_plu(sums,sum).
   %% clause 3:  noun_plu(degrees,degree).
   %% clause 4:  noun_plu(sqmiles,sqmile).
   %% clause 5:  noun_plu(ksqmiles,ksqmile).
   %% clause 6:  noun_plu(million,million).
   %% clause 7:  noun_plu(thousand,thousand).
   %% clause 8:  noun_plu(times,time).
   %% clause 9:  noun_plu(places,place).
   %% clause 10:  noun_plu(areas,area).
   %% clause 11:  noun_plu(capitals,capital).
   %% clause 12:  noun_plu(cities,city).
   %% clause 13:  noun_plu(continents,continent).
   %% clause 14:  noun_plu(countries,country).
   %% clause 15:  noun_plu(latitudes,latitude).
   %% clause 16:  noun_plu(longitudes,longitude).
   %% clause 17:  noun_plu(oceans,ocean).
   %% clause 18:  noun_plu(persons,person).
   %% clause 19:  noun_plu(people,person).
   %% clause 20:  noun_plu(populations,population).
   %% clause 21:  noun_plu(regions,region).
   %% clause 22:  noun_plu(rivers,river).
   %% clause 23:  noun_plu(seas,sea).
   %% clause 24:  noun_plu(seamasses,seamass).
   %% clause 25:  noun_plu(numbers,number).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p53 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p53_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c24 a0 a1 ctx cc (plPushAlt (fun alt -> p53_c25 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "areas" -> p53_c10 a0 a1 ctx cc alt | "averages" -> p53_c0 a0 a1 ctx cc alt | "capitals" -> p53_c11 a0 a1 ctx cc alt | "cities" -> p53_c12 a0 a1 ctx cc alt | "continents" -> p53_c13 a0 a1 ctx cc alt | "countries" -> p53_c14 a0 a1 ctx cc alt | "degrees" -> p53_c3 a0 a1 ctx cc alt | "ksqmiles" -> p53_c5 a0 a1 ctx cc alt | "latitudes" -> p53_c15 a0 a1 ctx cc alt | "longitudes" -> p53_c16 a0 a1 ctx cc alt | "million" -> p53_c6 a0 a1 ctx cc alt | "numbers" -> p53_c25 a0 a1 ctx cc alt | "oceans" -> p53_c17 a0 a1 ctx cc alt | "people" -> p53_c19 a0 a1 ctx cc alt | "persons" -> p53_c18 a0 a1 ctx cc alt | "places" -> p53_c9 a0 a1 ctx cc alt | "populations" -> p53_c20 a0 a1 ctx cc alt | "regions" -> p53_c21 a0 a1 ctx cc alt | "rivers" -> p53_c22 a0 a1 ctx cc alt | "seamasses" -> p53_c24 a0 a1 ctx cc alt | "seas" -> p53_c23 a0 a1 ctx cc alt | "sqmiles" -> p53_c4 a0 a1 ctx cc alt | "sums" -> p53_c2 a0 a1 ctx cc alt | "thousand" -> p53_c7 a0 a1 ctx cc alt | "times" -> p53_c8 a0 a1 ctx cc alt | "totals" -> p53_c1 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  noun_plu(averages,average). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: averages *)
  match Jit.match_atomic a0 (`Atom "averages" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: average *)
  match Jit.match_atomic a1 (`Atom "average" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c0_slow a0 a1 ctx cc alt | Ok ->
  p53_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "averages" : plTerm) (fun alt -> Jit.unify a1 (`Atom "average" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  noun_plu(totals,total). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: totals *)
  match Jit.match_atomic a0 (`Atom "totals" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: total *)
  match Jit.match_atomic a1 (`Atom "total" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c1_slow a0 a1 ctx cc alt | Ok ->
  p53_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "totals" : plTerm) (fun alt -> Jit.unify a1 (`Atom "total" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  noun_plu(sums,sum). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sums *)
  match Jit.match_atomic a0 (`Atom "sums" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sum *)
  match Jit.match_atomic a1 (`Atom "sum" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c2_slow a0 a1 ctx cc alt | Ok ->
  p53_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "sums" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sum" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  noun_plu(degrees,degree). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: degrees *)
  match Jit.match_atomic a0 (`Atom "degrees" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: degree *)
  match Jit.match_atomic a1 (`Atom "degree" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c3_slow a0 a1 ctx cc alt | Ok ->
  p53_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "degrees" : plTerm) (fun alt -> Jit.unify a1 (`Atom "degree" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  noun_plu(sqmiles,sqmile). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sqmiles *)
  match Jit.match_atomic a0 (`Atom "sqmiles" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sqmile *)
  match Jit.match_atomic a1 (`Atom "sqmile" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c4_slow a0 a1 ctx cc alt | Ok ->
  p53_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "sqmiles" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sqmile" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  noun_plu(ksqmiles,ksqmile). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ksqmiles *)
  match Jit.match_atomic a0 (`Atom "ksqmiles" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: ksqmile *)
  match Jit.match_atomic a1 (`Atom "ksqmile" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c5_slow a0 a1 ctx cc alt | Ok ->
  p53_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ksqmiles" : plTerm) (fun alt -> Jit.unify a1 (`Atom "ksqmile" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  noun_plu(million,million). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: million *)
  match Jit.match_atomic a0 (`Atom "million" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: million *)
  match Jit.match_atomic a1 (`Atom "million" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c6_slow a0 a1 ctx cc alt | Ok ->
  p53_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "million" : plTerm) (fun alt -> Jit.unify a1 (`Atom "million" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  noun_plu(thousand,thousand). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: thousand *)
  match Jit.match_atomic a0 (`Atom "thousand" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: thousand *)
  match Jit.match_atomic a1 (`Atom "thousand" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c7_slow a0 a1 ctx cc alt | Ok ->
  p53_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "thousand" : plTerm) (fun alt -> Jit.unify a1 (`Atom "thousand" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c7_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  noun_plu(times,time). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times *)
  match Jit.match_atomic a0 (`Atom "times" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: time *)
  match Jit.match_atomic a1 (`Atom "time" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c8_slow a0 a1 ctx cc alt | Ok ->
  p53_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "times" : plTerm) (fun alt -> Jit.unify a1 (`Atom "time" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c8_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  noun_plu(places,place). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: places *)
  match Jit.match_atomic a0 (`Atom "places" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: place *)
  match Jit.match_atomic a1 (`Atom "place" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c9_slow a0 a1 ctx cc alt | Ok ->
  p53_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "places" : plTerm) (fun alt -> Jit.unify a1 (`Atom "place" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c9_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  noun_plu(areas,area). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: areas *)
  match Jit.match_atomic a0 (`Atom "areas" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: area *)
  match Jit.match_atomic a1 (`Atom "area" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c10_slow a0 a1 ctx cc alt | Ok ->
  p53_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "areas" : plTerm) (fun alt -> Jit.unify a1 (`Atom "area" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c10_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  noun_plu(capitals,capital). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: capitals *)
  match Jit.match_atomic a0 (`Atom "capitals" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: capital *)
  match Jit.match_atomic a1 (`Atom "capital" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c11_slow a0 a1 ctx cc alt | Ok ->
  p53_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c11_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "capitals" : plTerm) (fun alt -> Jit.unify a1 (`Atom "capital" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c11_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  noun_plu(cities,city). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: cities *)
  match Jit.match_atomic a0 (`Atom "cities" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: city *)
  match Jit.match_atomic a1 (`Atom "city" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c12_slow a0 a1 ctx cc alt | Ok ->
  p53_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c12_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "cities" : plTerm) (fun alt -> Jit.unify a1 (`Atom "city" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c12_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  noun_plu(continents,continent). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: continents *)
  match Jit.match_atomic a0 (`Atom "continents" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: continent *)
  match Jit.match_atomic a1 (`Atom "continent" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c13_slow a0 a1 ctx cc alt | Ok ->
  p53_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c13_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "continents" : plTerm) (fun alt -> Jit.unify a1 (`Atom "continent" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c13_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  noun_plu(countries,country). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: countries *)
  match Jit.match_atomic a0 (`Atom "countries" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: country *)
  match Jit.match_atomic a1 (`Atom "country" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c14_slow a0 a1 ctx cc alt | Ok ->
  p53_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c14_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "countries" : plTerm) (fun alt -> Jit.unify a1 (`Atom "country" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c14_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c14_body (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  noun_plu(latitudes,latitude). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: latitudes *)
  match Jit.match_atomic a0 (`Atom "latitudes" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: latitude *)
  match Jit.match_atomic a1 (`Atom "latitude" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c15_slow a0 a1 ctx cc alt | Ok ->
  p53_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c15_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "latitudes" : plTerm) (fun alt -> Jit.unify a1 (`Atom "latitude" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c15_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c15_body (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  noun_plu(longitudes,longitude). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: longitudes *)
  match Jit.match_atomic a0 (`Atom "longitudes" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: longitude *)
  match Jit.match_atomic a1 (`Atom "longitude" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c16_slow a0 a1 ctx cc alt | Ok ->
  p53_c16_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c16_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "longitudes" : plTerm) (fun alt -> Jit.unify a1 (`Atom "longitude" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c16_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c16_body (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  noun_plu(oceans,ocean). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: oceans *)
  match Jit.match_atomic a0 (`Atom "oceans" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: ocean *)
  match Jit.match_atomic a1 (`Atom "ocean" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c17_slow a0 a1 ctx cc alt | Ok ->
  p53_c17_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c17_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "oceans" : plTerm) (fun alt -> Jit.unify a1 (`Atom "ocean" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c17_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c17_body (ctx:pl_context) cc alt =
  cc alt

(* clause 18:  noun_plu(persons,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: persons *)
  match Jit.match_atomic a0 (`Atom "persons" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: person *)
  match Jit.match_atomic a1 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c18_slow a0 a1 ctx cc alt | Ok ->
  p53_c18_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c18_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "persons" : plTerm) (fun alt -> Jit.unify a1 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c18_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c18_body (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  noun_plu(people,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: people *)
  match Jit.match_atomic a0 (`Atom "people" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: person *)
  match Jit.match_atomic a1 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c19_slow a0 a1 ctx cc alt | Ok ->
  p53_c19_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c19_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "people" : plTerm) (fun alt -> Jit.unify a1 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c19_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c19_body (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  noun_plu(populations,population). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: populations *)
  match Jit.match_atomic a0 (`Atom "populations" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: population *)
  match Jit.match_atomic a1 (`Atom "population" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c20_slow a0 a1 ctx cc alt | Ok ->
  p53_c20_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c20_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "populations" : plTerm) (fun alt -> Jit.unify a1 (`Atom "population" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c20_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c20_body (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  noun_plu(regions,region). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: regions *)
  match Jit.match_atomic a0 (`Atom "regions" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: region *)
  match Jit.match_atomic a1 (`Atom "region" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c21_slow a0 a1 ctx cc alt | Ok ->
  p53_c21_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c21_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "regions" : plTerm) (fun alt -> Jit.unify a1 (`Atom "region" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c21_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c21_body (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  noun_plu(rivers,river). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: rivers *)
  match Jit.match_atomic a0 (`Atom "rivers" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: river *)
  match Jit.match_atomic a1 (`Atom "river" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c22_slow a0 a1 ctx cc alt | Ok ->
  p53_c22_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c22_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "rivers" : plTerm) (fun alt -> Jit.unify a1 (`Atom "river" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c22_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c22_body (ctx:pl_context) cc alt =
  cc alt

(* clause 23:  noun_plu(seas,sea). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: seas *)
  match Jit.match_atomic a0 (`Atom "seas" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sea *)
  match Jit.match_atomic a1 (`Atom "sea" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c23_slow a0 a1 ctx cc alt | Ok ->
  p53_c23_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c23_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "seas" : plTerm) (fun alt -> Jit.unify a1 (`Atom "sea" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c23_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c23_body (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  noun_plu(seamasses,seamass). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: seamasses *)
  match Jit.match_atomic a0 (`Atom "seamasses" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: seamass *)
  match Jit.match_atomic a1 (`Atom "seamass" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c24_slow a0 a1 ctx cc alt | Ok ->
  p53_c24_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c24_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "seamasses" : plTerm) (fun alt -> Jit.unify a1 (`Atom "seamass" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c24_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c24_body (ctx:pl_context) cc alt =
  cc alt

(* clause 25:  noun_plu(numbers,number). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c25_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: numbers *)
  match Jit.match_atomic a0 (`Atom "numbers" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c25_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: number *)
  match Jit.match_atomic a1 (`Atom "number" : plTerm) with
  | Fail -> plFail alt | Slow -> p53_c25_slow a0 a1 ctx cc alt | Ok ->
  p53_c25_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c25_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "numbers" : plTerm) (fun alt -> Jit.unify a1 (`Atom "number" : plTerm) (fun alt -> flush_wakeups (fun alt -> p53_c25_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c25_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:noun_form/3

   %% clause 0:  noun_form(V0,V1,plu):-noun_plu(V0,V1).
   %% clause 1:  noun_form(V0,V0,sin):-noun_sin(V0).
   %% clause 2:  noun_form(proportion,proportion,V0).
   %% clause 3:  noun_form(percentage,percentage,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p120 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p120_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "percentage" -> p120_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c3 a0 a1 a2 ctx cc alt) alt)) alt) | "proportion" -> p120_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p120_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p120_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p120_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  noun_form(V0,V1,plu):-noun_plu(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p120_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p120_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: plu *)
  match Jit.match_atomic a2 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p120_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p120_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p120_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "plu" : plTerm) (fun alt -> flush_wakeups (fun alt -> p120_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p120_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: noun_plu(V0,V1) => direct_call(p53) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p53 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  noun_form(V0,V0,sin):-noun_sin(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p120_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p120_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p120_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: sin *)
  match Jit.match_atomic a2 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p120_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p120_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p120_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "sin" : plTerm) (fun alt -> flush_wakeups (fun alt -> p120_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p120_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: noun_sin(V0) => direct_call(p132) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p132 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  noun_form(proportion,proportion,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p120_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p120_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: proportion *)
  match Jit.match_atomic a0 (`Atom "proportion" : plTerm) with
  | Fail -> plFail alt | Slow -> p120_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: proportion *)
  match Jit.match_atomic a1 (`Atom "proportion" : plTerm) with
  | Fail -> plFail alt | Slow -> p120_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  p120_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p120_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "proportion" : plTerm) (fun alt -> Jit.unify a1 (`Atom "proportion" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p120_c2_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p120_c2_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  noun_form(percentage,percentage,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p120_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p120_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: percentage *)
  match Jit.match_atomic a0 (`Atom "percentage" : plTerm) with
  | Fail -> plFail alt | Slow -> p120_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: percentage *)
  match Jit.match_atomic a1 (`Atom "percentage" : plTerm) with
  | Fail -> plFail alt | Slow -> p120_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  p120_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p120_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "percentage" : plTerm) (fun alt -> Jit.unify a1 (`Atom "percentage" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p120_c3_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p120_c3_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:noun/6

   %% clause 0:  noun(V0,V1,V2,V3,V4,V5):-terminal(V6,V2,V3,V4,V5),noun_form(V6,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p41 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p41_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  noun(V0,V1,V2,V3,V4,V5):-terminal(V6,V2,V3,V4,V5),noun_form(V6,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p41_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p41_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p41_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p41_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: terminal(V6,V2,V3,V4,V5) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: noun_form(V6,V0,V1) => direct_call(p120) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p120 (v6) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:poss_pron/4

   %% clause 0:  poss_pron(my,V0,1,sin).
   %% clause 1:  poss_pron(your,V0,2,V1).
   %% clause 2:  poss_pron(his,masc,3,sin).
   %% clause 3:  poss_pron(her,fem,3,sin).
   %% clause 4:  poss_pron(its,neut,3,sin).
   %% clause 5:  poss_pron(our,V0,1,plu).
   %% clause 6:  poss_pron(their,V0,3,plu).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p87 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p87_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p87_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p87_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p87_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p87_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p87_c5 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p87_c6 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "her" -> p87_c3 a0 a1 a2 a3 ctx cc alt | "his" -> p87_c2 a0 a1 a2 a3 ctx cc alt | "its" -> p87_c4 a0 a1 a2 a3 ctx cc alt | "my" -> p87_c0 a0 a1 a2 a3 ctx cc alt | "our" -> p87_c5 a0 a1 a2 a3 ctx cc alt | "their" -> p87_c6 a0 a1 a2 a3 ctx cc alt | "your" -> p87_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  poss_pron(my,V0,1,sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: my *)
  match Jit.match_atomic a0 (`Atom "my" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p87_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "my" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> flush_wakeups (fun alt -> p87_c0_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  poss_pron(your,V0,2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: your *)
  match Jit.match_atomic a0 (`Atom "your" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 2 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (2)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  p87_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "your" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p87_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  poss_pron(his,masc,3,sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: his *)
  match Jit.match_atomic a0 (`Atom "his" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: masc *)
  match Jit.match_atomic a1 (`Atom "masc" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p87_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "his" : plTerm) (fun alt -> Jit.unify a1 (`Atom "masc" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> flush_wakeups (fun alt -> p87_c2_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  poss_pron(her,fem,3,sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: her *)
  match Jit.match_atomic a0 (`Atom "her" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: fem *)
  match Jit.match_atomic a1 (`Atom "fem" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p87_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "her" : plTerm) (fun alt -> Jit.unify a1 (`Atom "fem" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> flush_wakeups (fun alt -> p87_c3_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  poss_pron(its,neut,3,sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: its *)
  match Jit.match_atomic a0 (`Atom "its" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: neut *)
  match Jit.match_atomic a1 (`Atom "neut" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: sin *)
  match Jit.match_atomic a3 (`Atom "sin" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p87_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "its" : plTerm) (fun alt -> Jit.unify a1 (`Atom "neut" : plTerm) (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "sin" : plTerm) (fun alt -> flush_wakeups (fun alt -> p87_c4_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  poss_pron(our,V0,1,plu). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c5_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: our *)
  match Jit.match_atomic a0 (`Atom "our" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: plu *)
  match Jit.match_atomic a3 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p87_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "our" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "plu" : plTerm) (fun alt -> flush_wakeups (fun alt -> p87_c5_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c5_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  poss_pron(their,V0,3,plu). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p87_c6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p87_c6_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: their *)
  match Jit.match_atomic a0 (`Atom "their" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 3 *)
  match Jit.match_atomic a2 (`Int (Z.of_int (3)) : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: plu *)
  match Jit.match_atomic a3 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p87_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p87_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p87_c6_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "their" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a3 (`Atom "plu" : plTerm) (fun alt -> flush_wakeups (fun alt -> p87_c6_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p87_c6_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:poss_pron/6

   %% clause 0:  poss_pron(pronoun(V0),V2+V1,V3,V4,V5,V6):-terminal(V7,V3,V4,V5,V6),poss_pron(V7,V0,V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p56 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p56_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("pronoun", 1) -> p56_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  poss_pron(pronoun(V0),V2+V1,V3,V4,V5,V6):-terminal(V7,V3,V4,V5,V6),poss_pron(V7,V0,V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: pronoun(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("pronoun", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pronoun" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "pronoun" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V2+V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("+", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  p56_c0_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "pronoun" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "+" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p56_c0_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p56_c0_body v0 v2 v1 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: terminal(V7,V3,V4,V5,V6) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v7) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: poss_pron(V7,V0,V2,V1) => direct_call(p87) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p87 (v7) (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:name/1

   %% clause 0:  name(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p141 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p141_c0 a0 ctx cc alt

(* clause 0:  name(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p141_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p141_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p141_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p141_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p141_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p141_c0_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:opt_the/4

   %% clause 0:  opt_the(V0,V0,V1,V1).
   %% clause 1:  opt_the(V0,V1,V2,V3):- @(the,V0,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p44 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p44_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p44_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  opt_the(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p44_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p44_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p44_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p44_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p44_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  opt_the(V0,V1,V2,V3):- @(the,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p44_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p44_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p44_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(the,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "the" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:name/5

   %% clause 0:  name(V0,V1,V2,V3,V4):-opt_the(V1,V5,V3,V6),terminal(V0,V5,V2,V6,V4),name(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p72 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p72_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  name(V0,V1,V2,V3,V4):-opt_the(V1,V5,V3,V6),terminal(V0,V5,V2,V6,V4),name(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p72_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p72_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p72_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p72_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p72_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p72_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: opt_the(V1,V5,V3,V6) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminal(V0,V5,V2,V6,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: name(V0) => direct_call(p141) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p141 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:quantifier_pron/3

   %% clause 0:  quantifier_pron(everybody,every,person).
   %% clause 1:  quantifier_pron(everyone,every,person).
   %% clause 2:  quantifier_pron(everything,every,thing).
   %% clause 3:  quantifier_pron(somebody,some,person).
   %% clause 4:  quantifier_pron(someone,some,person).
   %% clause 5:  quantifier_pron(something,some,thing).
   %% clause 6:  quantifier_pron(anybody,any,person).
   %% clause 7:  quantifier_pron(anyone,any,person).
   %% clause 8:  quantifier_pron(anything,any,thing).
   %% clause 9:  quantifier_pron(nobody,no,person).
   %% clause 10:  quantifier_pron(nothing,no,thing).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p61 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p61_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "anybody" -> p61_c6 a0 a1 a2 ctx cc alt | "anyone" -> p61_c7 a0 a1 a2 ctx cc alt | "anything" -> p61_c8 a0 a1 a2 ctx cc alt | "everybody" -> p61_c0 a0 a1 a2 ctx cc alt | "everyone" -> p61_c1 a0 a1 a2 ctx cc alt | "everything" -> p61_c2 a0 a1 a2 ctx cc alt | "nobody" -> p61_c9 a0 a1 a2 ctx cc alt | "nothing" -> p61_c10 a0 a1 a2 ctx cc alt | "somebody" -> p61_c3 a0 a1 a2 ctx cc alt | "someone" -> p61_c4 a0 a1 a2 ctx cc alt | "something" -> p61_c5 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quantifier_pron(everybody,every,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: everybody *)
  match Jit.match_atomic a0 (`Atom "everybody" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: every *)
  match Jit.match_atomic a1 (`Atom "every" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "everybody" : plTerm) (fun alt -> Jit.unify a1 (`Atom "every" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c0_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  quantifier_pron(everyone,every,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: everyone *)
  match Jit.match_atomic a0 (`Atom "everyone" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: every *)
  match Jit.match_atomic a1 (`Atom "every" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "everyone" : plTerm) (fun alt -> Jit.unify a1 (`Atom "every" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c1_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  quantifier_pron(everything,every,thing). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: everything *)
  match Jit.match_atomic a0 (`Atom "everything" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: every *)
  match Jit.match_atomic a1 (`Atom "every" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: thing *)
  match Jit.match_atomic a2 (`Atom "thing" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "everything" : plTerm) (fun alt -> Jit.unify a1 (`Atom "every" : plTerm) (fun alt -> Jit.unify a2 (`Atom "thing" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c2_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  quantifier_pron(somebody,some,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: somebody *)
  match Jit.match_atomic a0 (`Atom "somebody" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: some *)
  match Jit.match_atomic a1 (`Atom "some" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "somebody" : plTerm) (fun alt -> Jit.unify a1 (`Atom "some" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c3_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  quantifier_pron(someone,some,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: someone *)
  match Jit.match_atomic a0 (`Atom "someone" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: some *)
  match Jit.match_atomic a1 (`Atom "some" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "someone" : plTerm) (fun alt -> Jit.unify a1 (`Atom "some" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c4_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  quantifier_pron(something,some,thing). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: something *)
  match Jit.match_atomic a0 (`Atom "something" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: some *)
  match Jit.match_atomic a1 (`Atom "some" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: thing *)
  match Jit.match_atomic a2 (`Atom "thing" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "something" : plTerm) (fun alt -> Jit.unify a1 (`Atom "some" : plTerm) (fun alt -> Jit.unify a2 (`Atom "thing" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c5_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  quantifier_pron(anybody,any,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: anybody *)
  match Jit.match_atomic a0 (`Atom "anybody" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: any *)
  match Jit.match_atomic a1 (`Atom "any" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "anybody" : plTerm) (fun alt -> Jit.unify a1 (`Atom "any" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c6_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  quantifier_pron(anyone,any,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: anyone *)
  match Jit.match_atomic a0 (`Atom "anyone" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: any *)
  match Jit.match_atomic a1 (`Atom "any" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "anyone" : plTerm) (fun alt -> Jit.unify a1 (`Atom "any" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c7_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  quantifier_pron(anything,any,thing). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c8_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: anything *)
  match Jit.match_atomic a0 (`Atom "anything" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: any *)
  match Jit.match_atomic a1 (`Atom "any" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: thing *)
  match Jit.match_atomic a2 (`Atom "thing" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "anything" : plTerm) (fun alt -> Jit.unify a1 (`Atom "any" : plTerm) (fun alt -> Jit.unify a2 (`Atom "thing" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c8_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  quantifier_pron(nobody,no,person). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c9_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: nobody *)
  match Jit.match_atomic a0 (`Atom "nobody" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: no *)
  match Jit.match_atomic a1 (`Atom "no" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: person *)
  match Jit.match_atomic a2 (`Atom "person" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "nobody" : plTerm) (fun alt -> Jit.unify a1 (`Atom "no" : plTerm) (fun alt -> Jit.unify a2 (`Atom "person" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c9_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  quantifier_pron(nothing,no,thing). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c10_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: nothing *)
  match Jit.match_atomic a0 (`Atom "nothing" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: no *)
  match Jit.match_atomic a1 (`Atom "no" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: thing *)
  match Jit.match_atomic a2 (`Atom "thing" : plTerm) with
  | Fail -> plFail alt | Slow -> p61_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "nothing" : plTerm) (fun alt -> Jit.unify a1 (`Atom "no" : plTerm) (fun alt -> Jit.unify a2 (`Atom "thing" : plTerm) (fun alt -> flush_wakeups (fun alt -> p61_c10_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c10_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:quantifier_pron/6

   %% clause 0:  quantifier_pron(V0,V1,V2,V3,V4,V5):-terminal(V6,V2,V3,V4,V5),quantifier_pron(V6,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p96 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p96_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  quantifier_pron(V0,V1,V2,V3,V4,V5):-terminal(V6,V2,V3,V4,V5),quantifier_pron(V6,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p96_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p96_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p96_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p96_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p96_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p96_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: terminal(V6,V2,V3,V4,V5) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: quantifier_pron(V6,V0,V1) => direct_call(p61) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v6) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:np_head0/7

   %% clause 0:  np_head0(V0,V1,V2,V3,V3,V4,V5):-virtual(np_head0(V0,V1,V2),V4,V5).
   %% clause 1:  np_head0(name(V0),3+sin,def+proper,V1,V2,V3,V4):-name(V0,V1,V2,V3,V4).
   %% clause 2:  np_head0(np_head(V0,V1,V2),3+V3,V4+common,V5,V6,V7,V8):-determiner(V0,V3,V4,V5,V11,V7,V12),adjs(V1,V11,V9,V12,V10),noun(V2,V3,V9,V6,V10,V8).
   %% clause 3:  np_head0(V0,V1,def+proper,V2,V3,V4,x(nogap,nonterminal,gen_marker,V5)):-poss_pron(V0,V1,V2,V3,V4,V5).
   %% clause 4:  np_head0(np_head(V0,[],V1),3+sin,indef+common,V2,V3,V4,V5):-quantifier_pron(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p155 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p155_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c4 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("name", 1) -> p155_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt) | ("np_head", 3) -> p155_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c4 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)) alt) | _ -> p155_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt))
  | _ -> p155_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p155_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  np_head0(V0,V1,V2,V3,V3,V4,V5):-virtual(np_head0(V0,V1,V2),V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p155_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p155_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p155_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p155_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p155_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p155_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p155_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: virtual(np_head0(V0,V1,V2),V4,V5) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "np_head0" [| v0; v1; v2 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  np_head0(name(V0),3+sin,def+proper,V1,V2,V3,V4):-name(V0,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p155_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p155_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: name(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("name", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "name" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "name" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p155_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: 3+sin *)
  match Jit.match_ground a1 k8 with
  | Fail -> plFail alt | Slow -> p155_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: def+proper *)
  match Jit.match_ground a2 k270 with
  | Fail -> plFail alt | Slow -> p155_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  p155_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p155_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "name" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k8 (fun alt -> Jit.unify a2 k270 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> flush_wakeups (fun alt -> p155_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p155_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: name(V0,V1,V2,V3,V4) => direct_call(p72) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p72 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  np_head0(np_head(V0,V1,V2),3+V3,V4+common,V5,V6,V7,V8):-determiner(V0,V3,V4,V5,V11,V7,V12),adjs(V1,V11,V9,V12,V10),noun(V2,V3,V9,V6,V10,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p155_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p155_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: np_head(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("np_head", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np_head" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "np_head" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p155_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: 3+V3 *)
  let st, v3 = match pl_deref a1 with
    | `Compound2 ("+", x271, v3) ->
        (match Jit.match_atomic x271 (`Int (Z.of_int (3)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v3 |]) :> plTerm); (Ok, v3)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p155_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V4+common *)
  let st, v4 = match pl_deref a2 with
    | `Compound2 ("+", v4, x272) ->
        (match Jit.match_atomic x272 (`Atom "common" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v4; (`Atom "common" : plTerm) |]) :> plTerm); (Ok, v4)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p155_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V5 *)
  let v5 = a3 in
  (* arg 5: V6 *)
  let v6 = a4 in
  (* arg 6: V7 *)
  let v7 = a5 in
  (* arg 7: V8 *)
  let v8 = a6 in
  p155_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p155_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "np_head" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v3 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "+" [| v4; (`Atom "common" : plTerm) |]) :> plTerm) (fun alt -> Jit.unify a3 v5 (fun alt -> Jit.unify a4 v6 (fun alt -> Jit.unify a5 v7 (fun alt -> Jit.unify a6 v8 (fun alt -> flush_wakeups (fun alt -> p155_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p155_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
  (* jit: determiner(V0,V3,V4,V5,V11,V7,V12) => direct_call(p122) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p122 (v0) (v3) (v4) (v5) (v11) (v7) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adjs(V1,V11,V9,V12,V10) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v1) (v11) (v9) (v12) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: noun(V2,V3,V9,V6,V10,V8) => direct_call(p41) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v2) (v3) (v9) (v6) (v10) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  np_head0(V0,V1,def+proper,V2,V3,V4,x(nogap,nonterminal,gen_marker,V5)):-poss_pron(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p155_c3 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p155_c3_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: def+proper *)
  match Jit.match_ground a2 k270 with
  | Fail -> plFail alt | Slow -> p155_c3_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: x(nogap,nonterminal,gen_marker,V5) *)
  let st, v5 = match pl_deref a6 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x273 = xs.(0) in let x274 = xs.(1) in let x275 = xs.(2) in let v5 = xs.(3) in
        match Jit.match_atomic x273 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x274 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x275 (`Atom "gen_marker" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v5))
    | `V _ as v ->
        let v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "gen_marker" : plTerm); v5 |]) :> plTerm); (Ok, v5)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p155_c3_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  p155_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p155_c3_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k270 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "gen_marker" : plTerm); v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p155_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p155_c3_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: poss_pron(V0,V1,V2,V3,V4,V5) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 4:  np_head0(np_head(V0,[],V1),3+sin,indef+common,V2,V3,V4,V5):-quantifier_pron(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p155_c4 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p155_c4_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: np_head(V0,[],V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `CompoundN ("np_head", xs) when Array.length xs = 3 ->
        (let v0 = xs.(0) in let x276 = xs.(1) in let v1 = xs.(2) in
        match Jit.match_atomic x276 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np_head" [| v0; Jit.nil; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "np_head" 3, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p155_c4_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: 3+sin *)
  match Jit.match_ground a1 k8 with
  | Fail -> plFail alt | Slow -> p155_c4_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: indef+common *)
  match Jit.match_ground a2 k277 with
  | Fail -> plFail alt | Slow -> p155_c4_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p155_c4_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p155_c4_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "np_head" [| v0; Jit.nil; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 k8 (fun alt -> Jit.unify a2 k277 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p155_c4_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p155_c4_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: quantifier_pron(V0,V1,V2,V3,V4,V5) => direct_call(p96) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p96 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:an_s/4

   %% clause 0:  an_s(V0,V1,V2,V3):- @(s,V0,V1,V2,V3).
   %% clause 1:  an_s(V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p125 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p125_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p125_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  an_s(V0,V1,V2,V3):- @(s,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p125_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p125_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p125_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p125_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p125_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p125_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(s,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "s" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  an_s(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p125_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p125_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p125_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p125_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p125_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p125_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p125_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p125_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:gen_marker/4

   %% clause 0:  gen_marker(V0,V0,V1,V2):-virtual(gen_marker,V1,V2).
   %% clause 1:  gen_marker(V0,V1,V2,V3):- @(@,V0,V4,V2,V5),an_s(V4,V1,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p99 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p99_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p99_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  gen_marker(V0,V0,V1,V2):-virtual(gen_marker,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p99_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p99_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p99_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p99_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p99_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p99_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p99_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: virtual(gen_marker,V1,V2) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 ((`Atom "gen_marker" : plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  gen_marker(V0,V1,V2,V3):- @(@,V0,V4,V2,V5),an_s(V4,V1,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p99_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p99_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p99_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p99_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p99_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p99_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: @(@,V0,V4,V2,V5) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "@" : plTerm)) (v0) (v4) (v2) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: an_s(V4,V1,V5,V3) => direct_call(p125) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p125 (v4) (v1) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:gen_case/4

   %% clause 0:  gen_case(V0,V1,V2,x(nogap,terminal,the,V3)):-gen_marker(V0,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p51 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p51_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  gen_case(V0,V1,V2,x(nogap,terminal,the,V3)):-gen_marker(V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: x(nogap,terminal,the,V3) *)
  let st, v3 = match pl_deref a3 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x82 = xs.(0) in let x83 = xs.(1) in let x84 = xs.(2) in let v3 = xs.(3) in
        match Jit.match_atomic x82 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x83 (`Atom "terminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x84 (`Atom "the" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "terminal" : plTerm); (`Atom "the" : plTerm); v3 |]) :> plTerm); (Ok, v3)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p51_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p51_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "terminal" : plTerm); (`Atom "the" : plTerm); v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p51_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p51_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: gen_marker(V0,V1,V2,V3) => direct_call(p99) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p99 (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:possessive/14

   %% clause 0:  possessive(V0,V1,V2,[],V3,V4,V5,V6,V7,V8,V9,V10,V11,V12):-gen_case(V9,V19,V11,V20),np_head0(V13,V14,V15,V19,V17,V20,V18),possessive(V13,V14,V15,V16,[pp(poss,np(V1,V0,V3))|V16],V4,V5,V6,V7,V8,V17,V10,V18,V12).
   %% clause 1:  possessive(V0,V1,V2,V3,V4,V0,V1,V2,V3,V4,V5,V5,V6,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p127 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p127_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc (plPushAlt (fun alt -> p127_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt) alt)

(* clause 0:  possessive(V0,V1,V2,[],V3,V4,V5,V6,V7,V8,V9,V10,V11,V12):-gen_case(V9,V19,V11,V20),np_head0(V13,V14,V15,V19,V17,V20,V18),possessive(V13,V14,V15,V16,[pp(poss,np(V1,V0,V3))|V16],V4,V5,V6,V7,V8,V17,V10,V18,V12). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p127_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p127_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p127_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  (* arg 11: V9 *)
  let v9 = a10 in
  (* arg 12: V10 *)
  let v10 = a11 in
  (* arg 13: V11 *)
  let v11 = a12 in
  (* arg 14: V12 *)
  let v12 = a13 in
  p127_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p127_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> Jit.unify a10 v9 (fun alt -> Jit.unify a11 v10 (fun alt -> Jit.unify a12 v11 (fun alt -> Jit.unify a13 v12 (fun alt -> flush_wakeups (fun alt -> p127_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p127_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 (ctx:pl_context) cc alt =
  let v16 = plFreshVar () in let v18 = plFreshVar () in let v17 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in 
  (* jit: gen_case(V9,V19,V11,V20) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v9) (v19) (v11) (v20) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_head0(V13,V14,V15,V19,V17,V20,V18) => direct_call(p155) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p155 (v13) (v14) (v15) (v19) (v17) (v20) (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: possessive(V13,V14,V15,V16,[pp(poss,np(V1,V0,V3))|V16],V ... => direct_call(p127) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p127 (v13) (v14) (v15) (v16) ((Jit.cons ((pl_callable "pp" [| (`Atom "poss" : plTerm); ((pl_callable "np" [| v1; v0; v3 |]) :> plTerm) |]) :> plTerm) v16)) (v4) (v5) (v6) (v7) (v8) (v17) (v10) (v18) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  possessive(V0,V1,V2,V3,V4,V0,V1,V2,V3,V4,V5,V5,V6,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p127_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V0 *)
  match Jit.unify_sync v0 a5 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 7: V1 *)
  match Jit.unify_sync v1 a6 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 8: V2 *)
  match Jit.unify_sync v2 a7 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 9: V3 *)
  match Jit.unify_sync v3 a8 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 10: V4 *)
  match Jit.unify_sync v4 a9 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 11: V5 *)
  let v5 = a10 in
  (* arg 12: V5 *)
  match Jit.unify_sync v5 a11 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  (* arg 13: V6 *)
  let v6 = a12 in
  (* arg 14: V6 *)
  match Jit.unify_sync v6 a13 with
  | Fail -> plFail alt | Slow -> p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 ctx cc alt | Ok ->
  p127_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p127_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v0 (fun alt -> Jit.unify a6 v1 (fun alt -> Jit.unify a7 v2 (fun alt -> Jit.unify a8 v3 (fun alt -> Jit.unify a9 v4 (fun alt -> Jit.unify a10 v5 (fun alt -> Jit.unify a11 v5 (fun alt -> Jit.unify a12 v6 (fun alt -> Jit.unify a13 v6 (fun alt -> flush_wakeups (fun alt -> p127_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p127_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:np_head/9

   %% clause 0:  np_head(V0,V1,V2,V3,V4,V5,V6,V7,V8):-np_head0(V9,V10,V11,V5,V13,V7,V14),possessive(V9,V10,V11,V12,V12,V0,V1,V2,V3,V4,V13,V6,V14,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt

(* clause 0:  np_head(V0,V1,V2,V3,V4,V5,V6,V7,V8):-np_head0(V9,V10,V11,V5,V13,V7,V14),possessive(V9,V10,V11,V12,V12,V0,V1,V2,V3,V4,V13,V6,V14,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: np_head0(V9,V10,V11,V5,V13,V7,V14) => direct_call(p155) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p155 (v9) (v10) (v11) (v5) (v13) (v7) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: possessive(V9,V10,V11,V12,V12,V0,V1,V2,V3,V4,V13,V6,V14,V8) => direct_call(p127) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p127 (v9) (v10) (v11) (v12) (v12) (v0) (v1) (v2) (v3) (v4) (v13) (v6) (v14) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:adverb/1

   %% clause 0:  adverb(yesterday).
   %% clause 1:  adverb(tomorrow).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p11_c0 a0 ctx cc (plPushAlt (fun alt -> p11_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "tomorrow" -> p11_c1 a0 ctx cc alt | "yesterday" -> p11_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  adverb(yesterday). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: yesterday *)
  match Jit.match_atomic a0 (`Atom "yesterday" : plTerm) with
  | Fail -> plFail alt | Slow -> p11_c0_slow a0 ctx cc alt | Ok ->
  p11_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "yesterday" : plTerm) (fun alt -> flush_wakeups (fun alt -> p11_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  adverb(tomorrow). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: tomorrow *)
  match Jit.match_atomic a0 (`Atom "tomorrow" : plTerm) with
  | Fail -> plFail alt | Slow -> p11_c1_slow a0 ctx cc alt | Ok ->
  p11_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "tomorrow" : plTerm) (fun alt -> flush_wakeups (fun alt -> p11_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:adverb/5

   %% clause 0:  adverb(adv(V0),V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),adverb(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("adv", 1) -> p19_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  adverb(adv(V0),V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),adverb(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: adv(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("adv", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "adv" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "adv" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p19_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "adv" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: terminal(V0,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adverb(V0) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:is_adv/1

   %% clause 0:  is_adv(#(V0,V1,V2,1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p20_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p20_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_adv(#(V0,V1,V2,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(V0,V1,V2,1) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        (let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let x35 = xs.(3) in
        match Jit.match_atomic x35 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; v1; v2; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 ctx cc alt | Ok ->
  p20_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v0; v1; v2; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 v2 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:advs/7

   %% clause 0:  advs([V1|V0],V2,V3,V4,V5,V6,V7):-is_adv(V3),adverb(V1,V4,V8,V6,V9),advs(V0,V2,V3,V8,V5,V9,V7).
   %% clause 1:  advs(V0,V0,V1,V2,V2,V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p146 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p146_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p146_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_CONS -> p146_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p146_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | _ -> p146_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  advs([V1|V0],V2,V3,V4,V5,V6,V7):-is_adv(V3),adverb(V1,V4,V8,V6,V9),advs(V0,V2,V3,V8,V5,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p146_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p146_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p146_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  p146_c0_body v1 v0 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p146_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> flush_wakeups (fun alt -> p146_c0_body v1 v0 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p146_c0_body v1 v0 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: is_adv(V3) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adverb(V1,V4,V8,V6,V9) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v4) (v8) (v6) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: advs(V0,V2,V3,V8,V5,V9,V7) => direct_call(p146) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p146 (v0) (v2) (v3) (v8) (v5) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  advs(V0,V0,V1,V2,V2,V3,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p146_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p146_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p146_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p146_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V3 *)
  match Jit.unify_sync v3 a6 with
  | Fail -> plFail alt | Slow -> p146_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  p146_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p146_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v3 (fun alt -> flush_wakeups (fun alt -> p146_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p146_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:adv/1

   %% clause 0:  adv(#(0,0,0,1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p59 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p59_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p59_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  adv(#(0,0,0,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(0,0,0,1) *)
  match Jit.match_ground a0 k92 with
  | Fail -> plFail alt | Slow -> p59_c0_slow a0 ctx cc alt | Ok ->
  p59_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k92 (fun alt -> flush_wakeups (fun alt -> p59_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p59_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:verb_case/1

   %% clause 0:  verb_case(#(0,1,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p33 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p33_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 3) -> p33_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  verb_case(#(0,1,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(0,1,0) *)
  match Jit.match_ground a0 k68 with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 ctx cc alt | Ok ->
  p33_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k68 (fun alt -> flush_wakeups (fun alt -> p33_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:conj/1

   %% clause 0:  conj(and).
   %% clause 1:  conj(or).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p131 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p131_c0 a0 ctx cc (plPushAlt (fun alt -> p131_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "and" -> p131_c0 a0 ctx cc alt | "or" -> p131_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  conj(and). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p131_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p131_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: and *)
  match Jit.match_atomic a0 (`Atom "and" : plTerm) with
  | Fail -> plFail alt | Slow -> p131_c0_slow a0 ctx cc alt | Ok ->
  p131_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p131_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "and" : plTerm) (fun alt -> flush_wakeups (fun alt -> p131_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p131_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  conj(or). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p131_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p131_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: or *)
  match Jit.match_atomic a0 (`Atom "or" : plTerm) with
  | Fail -> plFail alt | Slow -> p131_c1_slow a0 ctx cc alt | Ok ->
  p131_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p131_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "or" : plTerm) (fun alt -> flush_wakeups (fun alt -> p131_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p131_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:conj/7

   %% clause 0:  conj(V0,list,list,V1,V2,V3,V4):-terminal(',',V1,V2,V3,V4).
   %% clause 1:  conj(V0,list,end,V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),conj(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p66 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p66_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  conj(V0,list,list,V1,V2,V3,V4):-terminal(',',V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p66_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: list *)
  match Jit.match_atomic a1 (`Atom "list" : plTerm) with
  | Fail -> plFail alt | Slow -> p66_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: list *)
  match Jit.match_atomic a2 (`Atom "list" : plTerm) with
  | Fail -> plFail alt | Slow -> p66_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  p66_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "list" : plTerm) (fun alt -> Jit.unify a2 (`Atom "list" : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> flush_wakeups (fun alt -> p66_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p66_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: terminal(',',V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 ((`Atom "," : plTerm)) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  conj(V0,list,end,V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),conj(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p66_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: list *)
  match Jit.match_atomic a1 (`Atom "list" : plTerm) with
  | Fail -> plFail alt | Slow -> p66_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: end *)
  match Jit.match_atomic a2 (`Atom "end" : plTerm) with
  | Fail -> plFail alt | Slow -> p66_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  p66_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "list" : plTerm) (fun alt -> Jit.unify a2 (`Atom "end" : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> flush_wakeups (fun alt -> p66_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p66_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: terminal(V0,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: conj(V0) => direct_call(p131) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p131 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:conj/9

   %% clause 0:  conj(conj(V1,V0),conj(V1,V2),V3,V4,conj(V1,V3,V4),V5,V6,V7,V8):-conj(V1,V0,V2,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p147 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p147_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("conj", 2) -> p147_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  conj(conj(V1,V0),conj(V1,V2),V3,V4,conj(V1,V3,V4),V5,V6,V7,V8):-conj(V1,V0,V2,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p147_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p147_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: conj(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("conj", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "conj" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "conj" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p147_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: conj(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("conj", x265, v2) ->
        (match Jit.unify_sync v1 x265 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "conj" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "conj" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p147_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: conj(V1,V3,V4) *)
  let st = match pl_deref a4 with
    | `CompoundN ("conj", xs) when Array.length xs = 3 ->
        (let x266 = xs.(0) in let x267 = xs.(1) in let x268 = xs.(2) in
        match Jit.unify_sync v1 x266 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x267 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v4 x268 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "conj" [| v1; v3; v4 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "conj" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p147_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p147_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p147_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "conj" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "conj" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 ((pl_callable "conj" [| v1; v3; v4 |]) :> plTerm) (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p147_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p147_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: conj(V1,V0,V2,V5,V6,V7,V8) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v1) (v0) (v2) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rel_adj/2

   %% clause 0:  rel_adj(greater,great).
   %% clause 1:  rel_adj(less,small).
   %% clause 2:  rel_adj(bigger,big).
   %% clause 3:  rel_adj(smaller,small).
   %% clause 4:  rel_adj(larger,large).
   %% clause 5:  rel_adj(older,old).
   %% clause 6:  rel_adj(newer,new).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c6 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "bigger" -> p9_c2 a0 a1 ctx cc alt | "greater" -> p9_c0 a0 a1 ctx cc alt | "larger" -> p9_c4 a0 a1 ctx cc alt | "less" -> p9_c1 a0 a1 ctx cc alt | "newer" -> p9_c6 a0 a1 ctx cc alt | "older" -> p9_c5 a0 a1 ctx cc alt | "smaller" -> p9_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  rel_adj(greater,great). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greater *)
  match Jit.match_atomic a0 (`Atom "greater" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: great *)
  match Jit.match_atomic a1 (`Atom "great" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 ctx cc alt | Ok ->
  p9_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "greater" : plTerm) (fun alt -> Jit.unify a1 (`Atom "great" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  rel_adj(less,small). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: less *)
  match Jit.match_atomic a0 (`Atom "less" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: small *)
  match Jit.match_atomic a1 (`Atom "small" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  p9_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "less" : plTerm) (fun alt -> Jit.unify a1 (`Atom "small" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  rel_adj(bigger,big). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: bigger *)
  match Jit.match_atomic a0 (`Atom "bigger" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: big *)
  match Jit.match_atomic a1 (`Atom "big" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 ctx cc alt | Ok ->
  p9_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "bigger" : plTerm) (fun alt -> Jit.unify a1 (`Atom "big" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  rel_adj(smaller,small). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: smaller *)
  match Jit.match_atomic a0 (`Atom "smaller" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: small *)
  match Jit.match_atomic a1 (`Atom "small" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 ctx cc alt | Ok ->
  p9_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "smaller" : plTerm) (fun alt -> Jit.unify a1 (`Atom "small" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  rel_adj(larger,large). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: larger *)
  match Jit.match_atomic a0 (`Atom "larger" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: large *)
  match Jit.match_atomic a1 (`Atom "large" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 ctx cc alt | Ok ->
  p9_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "larger" : plTerm) (fun alt -> Jit.unify a1 (`Atom "large" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  rel_adj(older,old). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: older *)
  match Jit.match_atomic a0 (`Atom "older" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: old *)
  match Jit.match_atomic a1 (`Atom "old" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 ctx cc alt | Ok ->
  p9_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "older" : plTerm) (fun alt -> Jit.unify a1 (`Atom "old" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  rel_adj(newer,new). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: newer *)
  match Jit.match_atomic a0 (`Atom "newer" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: new *)
  match Jit.match_atomic a1 (`Atom "new" : plTerm) with
  | Fail -> plFail alt | Slow -> p9_c6_slow a0 a1 ctx cc alt | Ok ->
  p9_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "newer" : plTerm) (fun alt -> Jit.unify a1 (`Atom "new" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c6_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:rel_adj/5

   %% clause 0:  rel_adj(adj(V0),V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),rel_adj(V5,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p138 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p138_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("adj", 1) -> p138_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  rel_adj(adj(V0),V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),rel_adj(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p138_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p138_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: adj(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("adj", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "adj" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "adj" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p138_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p138_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p138_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "adj" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p138_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p138_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: terminal(V5,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rel_adj(V5,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:comp/6

   %% clause 0:  comp(V0,V1,V2,V3,V4,V5):-comp_adv(V0,V2,V8,V4,V9),adj(quant,V1,V8,V6,V9,V7),@(than,V6,V3,V7,V5).
   %% clause 1:  comp(more,V0,V1,V2,V3,V4):-rel_adj(V0,V1,V5,V3,V6),@(than,V5,V2,V6,V4).
   %% clause 2:  comp(same,V0,V1,V2,V3,V4):- @(as,V1,V7,V3,V8),adj(quant,V0,V7,V5,V8,V6),@(as,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p110 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p110_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p110_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p110_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "more" -> p110_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p110_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | "same" -> p110_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p110_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> p110_c0 a0 a1 a2 a3 a4 a5 ctx cc alt)
  | _ -> p110_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  comp(V0,V1,V2,V3,V4,V5):-comp_adv(V0,V2,V8,V4,V9),adj(quant,V1,V8,V6,V9,V7),@(than,V6,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p110_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p110_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p110_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p110_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p110_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p110_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: comp_adv(V0,V2,V8,V4,V9) => direct_call(p142) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p142 (v0) (v2) (v8) (v4) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adj(quant,V1,V8,V6,V9,V7) => direct_call(p156) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p156 ((`Atom "quant" : plTerm)) (v1) (v8) (v6) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(than,V6,V3,V7,V5) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "than" : plTerm)) (v6) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  comp(more,V0,V1,V2,V3,V4):-rel_adj(V0,V1,V5,V3,V6),@(than,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p110_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p110_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: more *)
  match Jit.match_atomic a0 (`Atom "more" : plTerm) with
  | Fail -> plFail alt | Slow -> p110_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p110_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p110_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "more" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p110_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p110_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: rel_adj(V0,V1,V5,V3,V6) => direct_call(p138) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p138 (v0) (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(than,V5,V2,V6,V4) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "than" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  comp(same,V0,V1,V2,V3,V4):- @(as,V1,V7,V3,V8),adj(quant,V0,V7,V5,V8,V6),@(as,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p110_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p110_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: same *)
  match Jit.match_atomic a0 (`Atom "same" : plTerm) with
  | Fail -> plFail alt | Slow -> p110_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p110_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p110_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "same" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p110_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p110_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: @(as,V1,V7,V3,V8) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "as" : plTerm)) (v1) (v7) (v3) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adj(quant,V0,V7,V5,V8,V6) => direct_call(p156) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p156 ((`Atom "quant" : plTerm)) (v0) (v7) (v5) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(as,V5,V2,V6,V4) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "as" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:np_no_trace/1

   %% clause 0:  np_no_trace(#(1,1,0,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p46 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p46_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p46_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  np_no_trace(#(1,1,0,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p46_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(1,1,0,0) *)
  match Jit.match_ground a0 k76 with
  | Fail -> plFail alt | Slow -> p46_c0_slow a0 ctx cc alt | Ok ->
  p46_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k76 (fun alt -> flush_wakeups (fun alt -> p46_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p46_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:prep_case/1

   %% clause 0:  prep_case(#(0,0,1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p76 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p76_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 3) -> p76_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  prep_case(#(0,0,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p76_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p76_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(0,0,1) *)
  match Jit.match_ground a0 k96 with
  | Fail -> plFail alt | Slow -> p76_c0_slow a0 ctx cc alt | Ok ->
  p76_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p76_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k96 (fun alt -> flush_wakeups (fun alt -> p76_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p76_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:loc_pred/2

   %% clause 0:  loc_pred(east,prep(eastof)).
   %% clause 1:  loc_pred(west,prep(westof)).
   %% clause 2:  loc_pred(north,prep(northof)).
   %% clause 3:  loc_pred(south,prep(southof)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "east" -> p5_c0 a0 a1 ctx cc alt | "north" -> p5_c2 a0 a1 ctx cc alt | "south" -> p5_c3 a0 a1 ctx cc alt | "west" -> p5_c1 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  loc_pred(east,prep(eastof)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: east *)
  match Jit.match_atomic a0 (`Atom "east" : plTerm) with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: prep(eastof) *)
  match Jit.match_ground a1 k14 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 ctx cc alt | Ok ->
  p5_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "east" : plTerm) (fun alt -> Jit.unify a1 k14 (fun alt -> flush_wakeups (fun alt -> p5_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  loc_pred(west,prep(westof)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: west *)
  match Jit.match_atomic a0 (`Atom "west" : plTerm) with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: prep(westof) *)
  match Jit.match_ground a1 k15 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 ctx cc alt | Ok ->
  p5_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "west" : plTerm) (fun alt -> Jit.unify a1 k15 (fun alt -> flush_wakeups (fun alt -> p5_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  loc_pred(north,prep(northof)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: north *)
  match Jit.match_atomic a0 (`Atom "north" : plTerm) with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: prep(northof) *)
  match Jit.match_ground a1 k16 with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 ctx cc alt | Ok ->
  p5_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "north" : plTerm) (fun alt -> Jit.unify a1 k16 (fun alt -> flush_wakeups (fun alt -> p5_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  loc_pred(south,prep(southof)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: south *)
  match Jit.match_atomic a0 (`Atom "south" : plTerm) with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: prep(southof) *)
  match Jit.match_ground a1 k17 with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 a1 ctx cc alt | Ok ->
  p5_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "south" : plTerm) (fun alt -> Jit.unify a1 k17 (fun alt -> flush_wakeups (fun alt -> p5_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c3_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:loc_pred/5

   %% clause 0:  loc_pred(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),loc_pred(V5,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p124 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p124_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  loc_pred(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),loc_pred(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p124_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p124_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p124_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p124_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p124_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p124_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: terminal(V5,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: loc_pred(V5,V0) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:no_args/1

   %% clause 0:  no_args(trans).
   %% clause 1:  no_args(ditrans).
   %% clause 2:  no_args(intrans).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p63 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p63_c0 a0 ctx cc (plPushAlt (fun alt -> p63_c1 a0 ctx cc (plPushAlt (fun alt -> p63_c2 a0 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "ditrans" -> p63_c1 a0 ctx cc alt | "intrans" -> p63_c2 a0 ctx cc alt | "trans" -> p63_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  no_args(trans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: trans *)
  match Jit.match_atomic a0 (`Atom "trans" : plTerm) with
  | Fail -> plFail alt | Slow -> p63_c0_slow a0 ctx cc alt | Ok ->
  p63_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "trans" : plTerm) (fun alt -> flush_wakeups (fun alt -> p63_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  no_args(ditrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: ditrans *)
  match Jit.match_atomic a0 (`Atom "ditrans" : plTerm) with
  | Fail -> plFail alt | Slow -> p63_c1_slow a0 ctx cc alt | Ok ->
  p63_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ditrans" : plTerm) (fun alt -> flush_wakeups (fun alt -> p63_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  no_args(intrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: intrans *)
  match Jit.match_atomic a0 (`Atom "intrans" : plTerm) with
  | Fail -> plFail alt | Slow -> p63_c2_slow a0 ctx cc alt | Ok ->
  p63_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "intrans" : plTerm) (fun alt -> flush_wakeups (fun alt -> p63_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c2_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:neg/6

   %% clause 0:  neg(V0,V1,V2,V2,V3,V4):-virtual(neg(V0,V1),V3,V4).
   %% clause 1:  neg(aux+V0,neg,V1,V2,V3,V4):- @(not,V1,V2,V3,V4).
   %% clause 2:  neg(V0,pos,V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p106 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p106_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p106_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p106_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("+", 2) -> p106_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p106_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p106_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | _ -> p106_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p106_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt))
  | _ -> p106_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p106_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  neg(V0,V1,V2,V2,V3,V4):-virtual(neg(V0,V1),V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p106_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p106_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p106_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p106_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p106_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p106_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p106_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: virtual(neg(V0,V1),V3,V4) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "neg" [| v0; v1 |]) :> plTerm)) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  neg(aux+V0,neg,V1,V2,V3,V4):- @(not,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p106_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p106_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: aux+V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("+", x145, v0) ->
        (match Jit.match_atomic x145 (`Atom "aux" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Atom "aux" : plTerm); v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p106_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: neg *)
  match Jit.match_atomic a1 (`Atom "neg" : plTerm) with
  | Fail -> plFail alt | Slow -> p106_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p106_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p106_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| (`Atom "aux" : plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "neg" : plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p106_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p106_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: @(not,V1,V2,V3,V4) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "not" : plTerm)) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  neg(V0,pos,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p106_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p106_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: pos *)
  match Jit.match_atomic a1 (`Atom "pos" : plTerm) with
  | Fail -> plFail alt | Slow -> p106_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p106_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> p106_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p106_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p106_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "pos" : plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v2 (fun alt -> flush_wakeups (fun alt -> p106_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p106_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:root_form/1

   %% clause 0:  root_form(1+sin).
   %% clause 1:  root_form(2+V0).
   %% clause 2:  root_form(1+plu).
   %% clause 3:  root_form(3+plu).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p116 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p116_c0 a0 ctx cc (plPushAlt (fun alt -> p116_c1 a0 ctx cc (plPushAlt (fun alt -> p116_c2 a0 ctx cc (plPushAlt (fun alt -> p116_c3 a0 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("+", 2) -> p116_c0 a0 ctx cc (plPushAlt (fun alt -> p116_c1 a0 ctx cc (plPushAlt (fun alt -> p116_c2 a0 ctx cc (plPushAlt (fun alt -> p116_c3 a0 ctx cc alt) alt)) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  root_form(1+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p116_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p116_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 1+sin *)
  match Jit.match_ground a0 k6 with
  | Fail -> plFail alt | Slow -> p116_c0_slow a0 ctx cc alt | Ok ->
  p116_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p116_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k6 (fun alt -> flush_wakeups (fun alt -> p116_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p116_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  root_form(2+V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p116_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p116_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 2+V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("+", x205, v0) ->
        (match Jit.match_atomic x205 (`Int (Z.of_int (2)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (2)) : plTerm); v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p116_c1_slow a0 ctx cc alt | Ok ->
  p116_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p116_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| (`Int (Z.of_int (2)) : plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p116_c1_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p116_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  root_form(1+plu). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p116_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p116_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 1+plu *)
  match Jit.match_ground a0 k206 with
  | Fail -> plFail alt | Slow -> p116_c2_slow a0 ctx cc alt | Ok ->
  p116_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p116_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k206 (fun alt -> flush_wakeups (fun alt -> p116_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p116_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  root_form(3+plu). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p116_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p116_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 3+plu *)
  match Jit.match_ground a0 k32 with
  | Fail -> plFail alt | Slow -> p116_c3_slow a0 ctx cc alt | Ok ->
  p116_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p116_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k32 (fun alt -> flush_wakeups (fun alt -> p116_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p116_c3_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:regular_past/2

   %% clause 0:  regular_past(had,have).
   %% clause 1:  regular_past(bordered,border).
   %% clause 2:  regular_past(contained,contain).
   %% clause 3:  regular_past(drained,drain).
   %% clause 4:  regular_past(exceeded,exceed).
   %% clause 5:  regular_past(flowed,flow).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p143 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p143_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p143_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p143_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p143_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p143_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p143_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "bordered" -> p143_c1 a0 a1 ctx cc alt | "contained" -> p143_c2 a0 a1 ctx cc alt | "drained" -> p143_c3 a0 a1 ctx cc alt | "exceeded" -> p143_c4 a0 a1 ctx cc alt | "flowed" -> p143_c5 a0 a1 ctx cc alt | "had" -> p143_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  regular_past(had,have). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p143_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p143_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: had *)
  match Jit.match_atomic a0 (`Atom "had" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: have *)
  match Jit.match_atomic a1 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c0_slow a0 a1 ctx cc alt | Ok ->
  p143_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p143_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "had" : plTerm) (fun alt -> Jit.unify a1 (`Atom "have" : plTerm) (fun alt -> flush_wakeups (fun alt -> p143_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p143_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  regular_past(bordered,border). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p143_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p143_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: bordered *)
  match Jit.match_atomic a0 (`Atom "bordered" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: border *)
  match Jit.match_atomic a1 (`Atom "border" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c1_slow a0 a1 ctx cc alt | Ok ->
  p143_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p143_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "bordered" : plTerm) (fun alt -> Jit.unify a1 (`Atom "border" : plTerm) (fun alt -> flush_wakeups (fun alt -> p143_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p143_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  regular_past(contained,contain). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p143_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p143_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: contained *)
  match Jit.match_atomic a0 (`Atom "contained" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: contain *)
  match Jit.match_atomic a1 (`Atom "contain" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c2_slow a0 a1 ctx cc alt | Ok ->
  p143_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p143_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "contained" : plTerm) (fun alt -> Jit.unify a1 (`Atom "contain" : plTerm) (fun alt -> flush_wakeups (fun alt -> p143_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p143_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  regular_past(drained,drain). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p143_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p143_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: drained *)
  match Jit.match_atomic a0 (`Atom "drained" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: drain *)
  match Jit.match_atomic a1 (`Atom "drain" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c3_slow a0 a1 ctx cc alt | Ok ->
  p143_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p143_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "drained" : plTerm) (fun alt -> Jit.unify a1 (`Atom "drain" : plTerm) (fun alt -> flush_wakeups (fun alt -> p143_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p143_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  regular_past(exceeded,exceed). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p143_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p143_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exceeded *)
  match Jit.match_atomic a0 (`Atom "exceeded" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: exceed *)
  match Jit.match_atomic a1 (`Atom "exceed" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c4_slow a0 a1 ctx cc alt | Ok ->
  p143_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p143_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "exceeded" : plTerm) (fun alt -> Jit.unify a1 (`Atom "exceed" : plTerm) (fun alt -> flush_wakeups (fun alt -> p143_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p143_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  regular_past(flowed,flow). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p143_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p143_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: flowed *)
  match Jit.match_atomic a0 (`Atom "flowed" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: flow *)
  match Jit.match_atomic a1 (`Atom "flow" : plTerm) with
  | Fail -> plFail alt | Slow -> p143_c5_slow a0 a1 ctx cc alt | Ok ->
  p143_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p143_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "flowed" : plTerm) (fun alt -> Jit.unify a1 (`Atom "flow" : plTerm) (fun alt -> flush_wakeups (fun alt -> p143_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p143_c5_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:verb_root/1

   %% clause 0:  verb_root(be).
   %% clause 1:  verb_root(have).
   %% clause 2:  verb_root(do).
   %% clause 3:  verb_root(border).
   %% clause 4:  verb_root(contain).
   %% clause 5:  verb_root(drain).
   %% clause 6:  verb_root(exceed).
   %% clause 7:  verb_root(flow).
   %% clause 8:  verb_root(rise).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p150 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p150_c0 a0 ctx cc (plPushAlt (fun alt -> p150_c1 a0 ctx cc (plPushAlt (fun alt -> p150_c2 a0 ctx cc (plPushAlt (fun alt -> p150_c3 a0 ctx cc (plPushAlt (fun alt -> p150_c4 a0 ctx cc (plPushAlt (fun alt -> p150_c5 a0 ctx cc (plPushAlt (fun alt -> p150_c6 a0 ctx cc (plPushAlt (fun alt -> p150_c7 a0 ctx cc (plPushAlt (fun alt -> p150_c8 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "be" -> p150_c0 a0 ctx cc alt | "border" -> p150_c3 a0 ctx cc alt | "contain" -> p150_c4 a0 ctx cc alt | "do" -> p150_c2 a0 ctx cc alt | "drain" -> p150_c5 a0 ctx cc alt | "exceed" -> p150_c6 a0 ctx cc alt | "flow" -> p150_c7 a0 ctx cc alt | "have" -> p150_c1 a0 ctx cc alt | "rise" -> p150_c8 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  verb_root(be). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c0_slow a0 ctx cc alt | Ok ->
  p150_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  verb_root(have). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: have *)
  match Jit.match_atomic a0 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c1_slow a0 ctx cc alt | Ok ->
  p150_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "have" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  verb_root(do). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: do *)
  match Jit.match_atomic a0 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c2_slow a0 ctx cc alt | Ok ->
  p150_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "do" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  verb_root(border). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: border *)
  match Jit.match_atomic a0 (`Atom "border" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c3_slow a0 ctx cc alt | Ok ->
  p150_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "border" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  verb_root(contain). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: contain *)
  match Jit.match_atomic a0 (`Atom "contain" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c4_slow a0 ctx cc alt | Ok ->
  p150_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "contain" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  verb_root(drain). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: drain *)
  match Jit.match_atomic a0 (`Atom "drain" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c5_slow a0 ctx cc alt | Ok ->
  p150_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "drain" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  verb_root(exceed). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: exceed *)
  match Jit.match_atomic a0 (`Atom "exceed" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c6_slow a0 ctx cc alt | Ok ->
  p150_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "exceed" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  verb_root(flow). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: flow *)
  match Jit.match_atomic a0 (`Atom "flow" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c7_slow a0 ctx cc alt | Ok ->
  p150_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "flow" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  verb_root(rise). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p150_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p150_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: rise *)
  match Jit.match_atomic a0 (`Atom "rise" : plTerm) with
  | Fail -> plFail alt | Slow -> p150_c8_slow a0 ctx cc alt | Ok ->
  p150_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p150_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "rise" : plTerm) (fun alt -> flush_wakeups (fun alt -> p150_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p150_c8_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:regular_pres/1

   %% clause 0:  regular_pres(have).
   %% clause 1:  regular_pres(do).
   %% clause 2:  regular_pres(rise).
   %% clause 3:  regular_pres(border).
   %% clause 4:  regular_pres(contain).
   %% clause 5:  regular_pres(drain).
   %% clause 6:  regular_pres(exceed).
   %% clause 7:  regular_pres(flow).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p52 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p52_c0 a0 ctx cc (plPushAlt (fun alt -> p52_c1 a0 ctx cc (plPushAlt (fun alt -> p52_c2 a0 ctx cc (plPushAlt (fun alt -> p52_c3 a0 ctx cc (plPushAlt (fun alt -> p52_c4 a0 ctx cc (plPushAlt (fun alt -> p52_c5 a0 ctx cc (plPushAlt (fun alt -> p52_c6 a0 ctx cc (plPushAlt (fun alt -> p52_c7 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "border" -> p52_c3 a0 ctx cc alt | "contain" -> p52_c4 a0 ctx cc alt | "do" -> p52_c1 a0 ctx cc alt | "drain" -> p52_c5 a0 ctx cc alt | "exceed" -> p52_c6 a0 ctx cc alt | "flow" -> p52_c7 a0 ctx cc alt | "have" -> p52_c0 a0 ctx cc alt | "rise" -> p52_c2 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  regular_pres(have). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: have *)
  match Jit.match_atomic a0 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c0_slow a0 ctx cc alt | Ok ->
  p52_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "have" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  regular_pres(do). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: do *)
  match Jit.match_atomic a0 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c1_slow a0 ctx cc alt | Ok ->
  p52_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "do" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  regular_pres(rise). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: rise *)
  match Jit.match_atomic a0 (`Atom "rise" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c2_slow a0 ctx cc alt | Ok ->
  p52_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "rise" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  regular_pres(border). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: border *)
  match Jit.match_atomic a0 (`Atom "border" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c3_slow a0 ctx cc alt | Ok ->
  p52_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "border" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  regular_pres(contain). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: contain *)
  match Jit.match_atomic a0 (`Atom "contain" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c4_slow a0 ctx cc alt | Ok ->
  p52_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "contain" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  regular_pres(drain). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: drain *)
  match Jit.match_atomic a0 (`Atom "drain" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c5_slow a0 ctx cc alt | Ok ->
  p52_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "drain" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  regular_pres(exceed). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: exceed *)
  match Jit.match_atomic a0 (`Atom "exceed" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c6_slow a0 ctx cc alt | Ok ->
  p52_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "exceed" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  regular_pres(flow). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: flow *)
  match Jit.match_atomic a0 (`Atom "flow" : plTerm) with
  | Fail -> plFail alt | Slow -> p52_c7_slow a0 ctx cc alt | Ok ->
  p52_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "flow" : plTerm) (fun alt -> flush_wakeups (fun alt -> p52_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c7_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:verb_form/4

   %% clause 0:  verb_form(V0,V0,inf,V1):-verb_root(V0).
   %% clause 1:  verb_form(V0,V0,pres+fin,V1):-regular_pres(V0),root_form(V1),verb_root(V0).
   %% clause 2:  verb_form(V0,V1,past+V2,V3):-regular_past(V0,V1).
   %% clause 3:  verb_form(am,be,pres+fin,1+sin).
   %% clause 4:  verb_form(are,be,pres+fin,2+sin).
   %% clause 5:  verb_form(is,be,pres+fin,3+sin).
   %% clause 6:  verb_form(are,be,pres+fin,V0+plu).
   %% clause 7:  verb_form(was,be,past+fin,1+sin).
   %% clause 8:  verb_form(were,be,past+fin,2+sin).
   %% clause 9:  verb_form(was,be,past+fin,3+sin).
   %% clause 10:  verb_form(were,be,past+fin,V0+plu).
   %% clause 11:  verb_form(been,be,past+part,V0).
   %% clause 12:  verb_form(being,be,pres+part,V0).
   %% clause 13:  verb_form(has,have,pres+fin,3+sin).
   %% clause 14:  verb_form(having,have,pres+part,V0).
   %% clause 15:  verb_form(does,do,pres+fin,3+sin).
   %% clause 16:  verb_form(did,do,past+fin,V0).
   %% clause 17:  verb_form(doing,do,pres+part,V0).
   %% clause 18:  verb_form(done,do,past+part,V0).
   %% clause 19:  verb_form(flows,flow,pres+fin,3+sin).
   %% clause 20:  verb_form(flowing,flow,pres+part,V0).
   %% clause 21:  verb_form(rises,rise,pres+fin,3+sin).
   %% clause 22:  verb_form(rose,rise,past+fin,V0).
   %% clause 23:  verb_form(risen,rise,past+part,V0).
   %% clause 24:  verb_form(borders,border,pres+fin,3+sin).
   %% clause 25:  verb_form(bordering,border,pres+part,V0).
   %% clause 26:  verb_form(contains,contain,pres+fin,3+sin).
   %% clause 27:  verb_form(containing,contain,pres+part,V0).
   %% clause 28:  verb_form(drains,drain,pres+fin,3+sin).
   %% clause 29:  verb_form(draining,drain,pres+part,V0).
   %% clause 30:  verb_form(exceeds,exceed,pres+fin,3+sin).
   %% clause 31:  verb_form(exceeding,exceed,pres+part,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c5 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c6 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c7 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c10 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c11 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c12 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c13 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c14 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c15 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c16 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c17 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c18 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c19 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c20 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c21 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c22 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c23 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c24 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c25 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c26 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c27 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c28 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c29 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c30 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c31 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "am" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "are" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c6 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt) | "been" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c11 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "being" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c12 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "bordering" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c25 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "borders" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c24 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "containing" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c27 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "contains" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c26 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "did" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c16 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "does" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c15 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "doing" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c17 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "done" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c18 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "draining" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c29 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "drains" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c28 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "exceeding" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c31 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "exceeds" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c30 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "flowing" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c20 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "flows" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c19 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "has" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c13 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "having" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c14 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "is" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c5 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "risen" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c23 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "rises" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c21 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "rose" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c22 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt) | "was" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c7 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt) | "were" -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c10 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt))
  | _ -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)

(* clause 0:  verb_form(V0,V0,inf,V1):-verb_root(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: inf *)
  match Jit.match_atomic a2 (`Atom "inf" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  p4_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "inf" : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: verb_root(V0) => direct_call(p150) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p150 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  verb_form(V0,V0,pres+fin,V1):-regular_pres(V0),root_form(V1),verb_root(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  p4_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: regular_pres(V0) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: root_form(V1) => direct_call(p116) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p116 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_root(V0) => direct_call(p150) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p150 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  verb_form(V0,V1,past+V2,V3):-regular_past(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: past+V2 *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("+", x5, v2) ->
        (match Jit.match_atomic x5 (`Atom "past" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Atom "past" : plTerm); v2 |]) :> plTerm); (Ok, v2)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V3 *)
  let v3 = a3 in
  p4_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "+" [| (`Atom "past" : plTerm); v2 |]) :> plTerm) (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: regular_past(V0,V1) => direct_call(p143) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p143 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  verb_form(am,be,pres+fin,1+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: am *)
  match Jit.match_atomic a0 (`Atom "am" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 1+sin *)
  match Jit.match_ground a3 k6 with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "am" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k6 (fun alt -> flush_wakeups (fun alt -> p4_c3_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  verb_form(are,be,pres+fin,2+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: are *)
  match Jit.match_atomic a0 (`Atom "are" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 2+sin *)
  match Jit.match_ground a3 k7 with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "are" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k7 (fun alt -> flush_wakeups (fun alt -> p4_c4_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  verb_form(is,be,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c5_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: is *)
  match Jit.match_atomic a0 (`Atom "is" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "is" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c5_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  verb_form(are,be,pres+fin,V0+plu). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c6_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: are *)
  match Jit.match_atomic a0 (`Atom "are" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0+plu *)
  let st, v0 = match pl_deref a3 with
    | `Compound2 ("+", v0, x9) ->
        (match Jit.match_atomic x9 (`Atom "plu" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0; (`Atom "plu" : plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c6_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c6_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "are" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 ((pl_callable "+" [| v0; (`Atom "plu" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c6_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c6_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  verb_form(was,be,past+fin,1+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c7_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: was *)
  match Jit.match_atomic a0 (`Atom "was" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+fin *)
  match Jit.match_ground a2 k10 with
  | Fail -> plFail alt | Slow -> p4_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 1+sin *)
  match Jit.match_ground a3 k6 with
  | Fail -> plFail alt | Slow -> p4_c7_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c7_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "was" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k10 (fun alt -> Jit.unify a3 k6 (fun alt -> flush_wakeups (fun alt -> p4_c7_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  verb_form(were,be,past+fin,2+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c8_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: were *)
  match Jit.match_atomic a0 (`Atom "were" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+fin *)
  match Jit.match_ground a2 k10 with
  | Fail -> plFail alt | Slow -> p4_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 2+sin *)
  match Jit.match_ground a3 k7 with
  | Fail -> plFail alt | Slow -> p4_c8_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c8_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "were" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k10 (fun alt -> Jit.unify a3 k7 (fun alt -> flush_wakeups (fun alt -> p4_c8_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  verb_form(was,be,past+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c9 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c9_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: was *)
  match Jit.match_atomic a0 (`Atom "was" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c9_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c9_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+fin *)
  match Jit.match_ground a2 k10 with
  | Fail -> plFail alt | Slow -> p4_c9_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c9_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c9_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "was" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k10 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c9_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  verb_form(were,be,past+fin,V0+plu). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c10 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c10_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: were *)
  match Jit.match_atomic a0 (`Atom "were" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c10_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c10_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+fin *)
  match Jit.match_ground a2 k10 with
  | Fail -> plFail alt | Slow -> p4_c10_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0+plu *)
  let st, v0 = match pl_deref a3 with
    | `Compound2 ("+", v0, x11) ->
        (match Jit.match_atomic x11 (`Atom "plu" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0; (`Atom "plu" : plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c10_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c10_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c10_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "were" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k10 (fun alt -> Jit.unify a3 ((pl_callable "+" [| v0; (`Atom "plu" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c10_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c10_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  verb_form(been,be,past+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c11 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c11_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: been *)
  match Jit.match_atomic a0 (`Atom "been" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c11_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c11_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+part *)
  match Jit.match_ground a2 k12 with
  | Fail -> plFail alt | Slow -> p4_c11_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c11_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c11_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "been" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k12 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c11_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c11_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  verb_form(being,be,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c12 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c12_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: being *)
  match Jit.match_atomic a0 (`Atom "being" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c12_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c12_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c12_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c12_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c12_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "being" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c12_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c12_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  verb_form(has,have,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c13 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c13_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: has *)
  match Jit.match_atomic a0 (`Atom "has" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c13_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: have *)
  match Jit.match_atomic a1 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c13_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c13_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c13_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c13_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "has" : plTerm) (fun alt -> Jit.unify a1 (`Atom "have" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c13_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  verb_form(having,have,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c14 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c14_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: having *)
  match Jit.match_atomic a0 (`Atom "having" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c14_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: have *)
  match Jit.match_atomic a1 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c14_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c14_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c14_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c14_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "having" : plTerm) (fun alt -> Jit.unify a1 (`Atom "have" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c14_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c14_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  verb_form(does,do,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c15 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c15_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: does *)
  match Jit.match_atomic a0 (`Atom "does" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c15_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: do *)
  match Jit.match_atomic a1 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c15_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c15_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c15_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c15_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "does" : plTerm) (fun alt -> Jit.unify a1 (`Atom "do" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c15_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c15_body (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  verb_form(did,do,past+fin,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c16 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c16_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: did *)
  match Jit.match_atomic a0 (`Atom "did" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c16_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: do *)
  match Jit.match_atomic a1 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c16_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+fin *)
  match Jit.match_ground a2 k10 with
  | Fail -> plFail alt | Slow -> p4_c16_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c16_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c16_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "did" : plTerm) (fun alt -> Jit.unify a1 (`Atom "do" : plTerm) (fun alt -> Jit.unify a2 k10 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c16_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c16_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  verb_form(doing,do,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c17 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c17_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: doing *)
  match Jit.match_atomic a0 (`Atom "doing" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c17_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: do *)
  match Jit.match_atomic a1 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c17_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c17_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c17_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c17_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "doing" : plTerm) (fun alt -> Jit.unify a1 (`Atom "do" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c17_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c17_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 18:  verb_form(done,do,past+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c18 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c18_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: done *)
  match Jit.match_atomic a0 (`Atom "done" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c18_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: do *)
  match Jit.match_atomic a1 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c18_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+part *)
  match Jit.match_ground a2 k12 with
  | Fail -> plFail alt | Slow -> p4_c18_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c18_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c18_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "done" : plTerm) (fun alt -> Jit.unify a1 (`Atom "do" : plTerm) (fun alt -> Jit.unify a2 k12 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c18_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c18_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  verb_form(flows,flow,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c19 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c19_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: flows *)
  match Jit.match_atomic a0 (`Atom "flows" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c19_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: flow *)
  match Jit.match_atomic a1 (`Atom "flow" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c19_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c19_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c19_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c19_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c19_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "flows" : plTerm) (fun alt -> Jit.unify a1 (`Atom "flow" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c19_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c19_body (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  verb_form(flowing,flow,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c20 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c20_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: flowing *)
  match Jit.match_atomic a0 (`Atom "flowing" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c20_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: flow *)
  match Jit.match_atomic a1 (`Atom "flow" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c20_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c20_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c20_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c20_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "flowing" : plTerm) (fun alt -> Jit.unify a1 (`Atom "flow" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c20_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c20_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  verb_form(rises,rise,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c21 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c21_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: rises *)
  match Jit.match_atomic a0 (`Atom "rises" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c21_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: rise *)
  match Jit.match_atomic a1 (`Atom "rise" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c21_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c21_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c21_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c21_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c21_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "rises" : plTerm) (fun alt -> Jit.unify a1 (`Atom "rise" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c21_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c21_body (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  verb_form(rose,rise,past+fin,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c22 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c22_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: rose *)
  match Jit.match_atomic a0 (`Atom "rose" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c22_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: rise *)
  match Jit.match_atomic a1 (`Atom "rise" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c22_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+fin *)
  match Jit.match_ground a2 k10 with
  | Fail -> plFail alt | Slow -> p4_c22_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c22_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c22_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "rose" : plTerm) (fun alt -> Jit.unify a1 (`Atom "rise" : plTerm) (fun alt -> Jit.unify a2 k10 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c22_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c22_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 23:  verb_form(risen,rise,past+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c23 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c23_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: risen *)
  match Jit.match_atomic a0 (`Atom "risen" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c23_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: rise *)
  match Jit.match_atomic a1 (`Atom "rise" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c23_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: past+part *)
  match Jit.match_ground a2 k12 with
  | Fail -> plFail alt | Slow -> p4_c23_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c23_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c23_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "risen" : plTerm) (fun alt -> Jit.unify a1 (`Atom "rise" : plTerm) (fun alt -> Jit.unify a2 k12 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c23_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c23_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  verb_form(borders,border,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c24 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c24_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: borders *)
  match Jit.match_atomic a0 (`Atom "borders" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c24_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: border *)
  match Jit.match_atomic a1 (`Atom "border" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c24_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c24_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c24_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c24_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c24_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "borders" : plTerm) (fun alt -> Jit.unify a1 (`Atom "border" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c24_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c24_body (ctx:pl_context) cc alt =
  cc alt

(* clause 25:  verb_form(bordering,border,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c25 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c25_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: bordering *)
  match Jit.match_atomic a0 (`Atom "bordering" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c25_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: border *)
  match Jit.match_atomic a1 (`Atom "border" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c25_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c25_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c25_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c25_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "bordering" : plTerm) (fun alt -> Jit.unify a1 (`Atom "border" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c25_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c25_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 26:  verb_form(contains,contain,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c26 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c26_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: contains *)
  match Jit.match_atomic a0 (`Atom "contains" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c26_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: contain *)
  match Jit.match_atomic a1 (`Atom "contain" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c26_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c26_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c26_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c26_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c26_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "contains" : plTerm) (fun alt -> Jit.unify a1 (`Atom "contain" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c26_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c26_body (ctx:pl_context) cc alt =
  cc alt

(* clause 27:  verb_form(containing,contain,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c27 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c27_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: containing *)
  match Jit.match_atomic a0 (`Atom "containing" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c27_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: contain *)
  match Jit.match_atomic a1 (`Atom "contain" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c27_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c27_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c27_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c27_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "containing" : plTerm) (fun alt -> Jit.unify a1 (`Atom "contain" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c27_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c27_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 28:  verb_form(drains,drain,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c28 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c28_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: drains *)
  match Jit.match_atomic a0 (`Atom "drains" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c28_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: drain *)
  match Jit.match_atomic a1 (`Atom "drain" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c28_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c28_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c28_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c28_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c28_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "drains" : plTerm) (fun alt -> Jit.unify a1 (`Atom "drain" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c28_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c28_body (ctx:pl_context) cc alt =
  cc alt

(* clause 29:  verb_form(draining,drain,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c29 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c29_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: draining *)
  match Jit.match_atomic a0 (`Atom "draining" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c29_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: drain *)
  match Jit.match_atomic a1 (`Atom "drain" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c29_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c29_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c29_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c29_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "draining" : plTerm) (fun alt -> Jit.unify a1 (`Atom "drain" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c29_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c29_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 30:  verb_form(exceeds,exceed,pres+fin,3+sin). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c30 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c30_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: exceeds *)
  match Jit.match_atomic a0 (`Atom "exceeds" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c30_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: exceed *)
  match Jit.match_atomic a1 (`Atom "exceed" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c30_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+fin *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> p4_c30_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: 3+sin *)
  match Jit.match_ground a3 k8 with
  | Fail -> plFail alt | Slow -> p4_c30_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p4_c30_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c30_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "exceeds" : plTerm) (fun alt -> Jit.unify a1 (`Atom "exceed" : plTerm) (fun alt -> Jit.unify a2 k4 (fun alt -> Jit.unify a3 k8 (fun alt -> flush_wakeups (fun alt -> p4_c30_body ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c30_body (ctx:pl_context) cc alt =
  cc alt

(* clause 31:  verb_form(exceeding,exceed,pres+part,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c31 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c31_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: exceeding *)
  match Jit.match_atomic a0 (`Atom "exceeding" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c31_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: exceed *)
  match Jit.match_atomic a1 (`Atom "exceed" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c31_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: pres+part *)
  match Jit.match_ground a2 k13 with
  | Fail -> plFail alt | Slow -> p4_c31_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  p4_c31_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c31_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "exceeding" : plTerm) (fun alt -> Jit.unify a1 (`Atom "exceed" : plTerm) (fun alt -> Jit.unify a2 k13 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p4_c31_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c31_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:verb_form/8

   %% clause 0:  verb_form(V0,V1,V2,V3,V4,V4,V5,V6):-virtual(verb_form(V0,V1,V2,V3),V5,V6).
   %% clause 1:  verb_form(V0,V1,V2,V3,V4,V5,V6,V7):-terminal(V8,V4,V5,V6,V7),verb_form(V8,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p22_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)

(* clause 0:  verb_form(V0,V1,V2,V3,V4,V4,V5,V6):-virtual(verb_form(V0,V1,V2,V3),V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p22_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: virtual(verb_form(V0,V1,V2,V3),V5,V6) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "verb_form" [| v0; v1; v2; v3 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  verb_form(V0,V1,V2,V3,V4,V5,V6,V7):-terminal(V8,V4,V5,V6,V7),verb_form(V8,V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p22_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: terminal(V8,V4,V5,V6,V7) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v8) (v4) (v5) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_form(V8,V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v8) (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:passive/1

   %% clause 0:  passive(V0+trans).
   %% clause 1:  passive(V0+ditrans).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p29_c0 a0 ctx cc (plPushAlt (fun alt -> p29_c1 a0 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("+", 2) -> p29_c0 a0 ctx cc (plPushAlt (fun alt -> p29_c1 a0 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  passive(V0+trans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0+trans *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("+", v0, x65) ->
        (match Jit.match_atomic x65 (`Atom "trans" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0; (`Atom "trans" : plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p29_c0_slow a0 ctx cc alt | Ok ->
  p29_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| v0; (`Atom "trans" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p29_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  passive(V0+ditrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: V0+ditrans *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("+", v0, x66) ->
        (match Jit.match_atomic x66 (`Atom "ditrans" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0; (`Atom "ditrans" : plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p29_c1_slow a0 ctx cc alt | Ok ->
  p29_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| v0; (`Atom "ditrans" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p29_c1_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c1_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:verb_type/2

   %% clause 0:  verb_type(have,aux+have).
   %% clause 1:  verb_type(be,aux+be).
   %% clause 2:  verb_type(do,aux+ditrans).
   %% clause 3:  verb_type(rise,main+intrans).
   %% clause 4:  verb_type(border,main+trans).
   %% clause 5:  verb_type(contain,main+trans).
   %% clause 6:  verb_type(drain,main+intrans).
   %% clause 7:  verb_type(exceed,main+trans).
   %% clause 8:  verb_type(flow,main+intrans).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p80 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p80_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p80_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "be" -> p80_c1 a0 a1 ctx cc alt | "border" -> p80_c4 a0 a1 ctx cc alt | "contain" -> p80_c5 a0 a1 ctx cc alt | "do" -> p80_c2 a0 a1 ctx cc alt | "drain" -> p80_c6 a0 a1 ctx cc alt | "exceed" -> p80_c7 a0 a1 ctx cc alt | "flow" -> p80_c8 a0 a1 ctx cc alt | "have" -> p80_c0 a0 a1 ctx cc alt | "rise" -> p80_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  verb_type(have,aux+have). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: have *)
  match Jit.match_atomic a0 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: aux+have *)
  match Jit.match_ground a1 k102 with
  | Fail -> plFail alt | Slow -> p80_c0_slow a0 a1 ctx cc alt | Ok ->
  p80_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "have" : plTerm) (fun alt -> Jit.unify a1 k102 (fun alt -> flush_wakeups (fun alt -> p80_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  verb_type(be,aux+be). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: aux+be *)
  match Jit.match_ground a1 k103 with
  | Fail -> plFail alt | Slow -> p80_c1_slow a0 a1 ctx cc alt | Ok ->
  p80_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> Jit.unify a1 k103 (fun alt -> flush_wakeups (fun alt -> p80_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  verb_type(do,aux+ditrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: do *)
  match Jit.match_atomic a0 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: aux+ditrans *)
  match Jit.match_ground a1 k104 with
  | Fail -> plFail alt | Slow -> p80_c2_slow a0 a1 ctx cc alt | Ok ->
  p80_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "do" : plTerm) (fun alt -> Jit.unify a1 k104 (fun alt -> flush_wakeups (fun alt -> p80_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  verb_type(rise,main+intrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: rise *)
  match Jit.match_atomic a0 (`Atom "rise" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: main+intrans *)
  match Jit.match_ground a1 k105 with
  | Fail -> plFail alt | Slow -> p80_c3_slow a0 a1 ctx cc alt | Ok ->
  p80_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "rise" : plTerm) (fun alt -> Jit.unify a1 k105 (fun alt -> flush_wakeups (fun alt -> p80_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  verb_type(border,main+trans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: border *)
  match Jit.match_atomic a0 (`Atom "border" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: main+trans *)
  match Jit.match_ground a1 k106 with
  | Fail -> plFail alt | Slow -> p80_c4_slow a0 a1 ctx cc alt | Ok ->
  p80_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "border" : plTerm) (fun alt -> Jit.unify a1 k106 (fun alt -> flush_wakeups (fun alt -> p80_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  verb_type(contain,main+trans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: contain *)
  match Jit.match_atomic a0 (`Atom "contain" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: main+trans *)
  match Jit.match_ground a1 k106 with
  | Fail -> plFail alt | Slow -> p80_c5_slow a0 a1 ctx cc alt | Ok ->
  p80_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "contain" : plTerm) (fun alt -> Jit.unify a1 k106 (fun alt -> flush_wakeups (fun alt -> p80_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  verb_type(drain,main+intrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: drain *)
  match Jit.match_atomic a0 (`Atom "drain" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: main+intrans *)
  match Jit.match_ground a1 k105 with
  | Fail -> plFail alt | Slow -> p80_c6_slow a0 a1 ctx cc alt | Ok ->
  p80_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "drain" : plTerm) (fun alt -> Jit.unify a1 k105 (fun alt -> flush_wakeups (fun alt -> p80_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  verb_type(exceed,main+trans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exceed *)
  match Jit.match_atomic a0 (`Atom "exceed" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: main+trans *)
  match Jit.match_ground a1 k106 with
  | Fail -> plFail alt | Slow -> p80_c7_slow a0 a1 ctx cc alt | Ok ->
  p80_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "exceed" : plTerm) (fun alt -> Jit.unify a1 k106 (fun alt -> flush_wakeups (fun alt -> p80_c7_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  verb_type(flow,main+intrans). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p80_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p80_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: flow *)
  match Jit.match_atomic a0 (`Atom "flow" : plTerm) with
  | Fail -> plFail alt | Slow -> p80_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: main+intrans *)
  match Jit.match_ground a1 k105 with
  | Fail -> plFail alt | Slow -> p80_c8_slow a0 a1 ctx cc alt | Ok ->
  p80_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p80_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "flow" : plTerm) (fun alt -> Jit.unify a1 k105 (fun alt -> flush_wakeups (fun alt -> p80_c8_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p80_c8_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:passive/7

   %% clause 0:  passive(be,V0,passive,V1,V2,V3,V4):-verb_form(V0,past+part,V6,V7,V1,V2,V3,V4),verb_type(V0,V5),passive(V5).
   %% clause 1:  passive(V0,V0,active,V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p123 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p123_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p123_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Atom s -> (match s with "be" -> p123_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p123_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | _ -> p123_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt)
  | _ -> p123_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  passive(be,V0,passive,V1,V2,V3,V4):-verb_form(V0,past+part,V6,V7,V1,V2,V3,V4),verb_type(V0,V5),passive(V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p123_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p123_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p123_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: passive *)
  match Jit.match_atomic a2 (`Atom "passive" : plTerm) with
  | Fail -> plFail alt | Slow -> p123_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  p123_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p123_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "passive" : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> flush_wakeups (fun alt -> p123_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p123_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (* jit: verb_form(V0,past+part,V6,V7,V1,V2,V3,V4) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (k12) (v6) (v7) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_type(V0,V5) => direct_call(p80) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p80 (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: passive(V5) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  passive(V0,V0,active,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p123_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p123_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p123_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: active *)
  match Jit.match_atomic a2 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p123_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p123_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p123_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  p123_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p123_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "active" : plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v2 (fun alt -> flush_wakeups (fun alt -> p123_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p123_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:be/9

   %% clause 0:  be(past+part,V0,V0,passive,[],V1,V1,V2,V2).
   %% clause 1:  be(pres+part,V0,V1,V2,[prog],V3,V4,V5,V6):-passive(V0,V1,V2,V3,V4,V5,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p108 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p108_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p108_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("+", 2) -> p108_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p108_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  be(past+part,V0,V0,passive,[],V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p108_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: past+part *)
  match Jit.match_ground a0 k12 with
  | Fail -> plFail alt | Slow -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: passive *)
  match Jit.match_atomic a3 (`Atom "passive" : plTerm) with
  | Fail -> plFail alt | Slow -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 5: [] *)
  match Jit.match_atomic a4 Jit.nil with
  | Fail -> plFail alt | Slow -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V1 *)
  let v1 = a5 in
  (* arg 7: V1 *)
  match Jit.unify_sync v1 a6 with
  | Fail -> plFail alt | Slow -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V2 *)
  let v2 = a7 in
  (* arg 9: V2 *)
  match Jit.unify_sync v2 a8 with
  | Fail -> plFail alt | Slow -> p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p108_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p108_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k12 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 (`Atom "passive" : plTerm) (fun alt -> Jit.unify a4 Jit.nil (fun alt -> Jit.unify a5 v1 (fun alt -> Jit.unify a6 v1 (fun alt -> Jit.unify a7 v2 (fun alt -> Jit.unify a8 v2 (fun alt -> flush_wakeups (fun alt -> p108_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p108_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  be(pres+part,V0,V1,V2,[prog],V3,V4,V5,V6):-passive(V0,V1,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p108_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p108_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: pres+part *)
  match Jit.match_ground a0 k13 with
  | Fail -> plFail alt | Slow -> p108_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [prog] *)
  match Jit.match_ground a4 k110 with
  | Fail -> plFail alt | Slow -> p108_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p108_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p108_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 k13 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 k110 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p108_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p108_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: passive(V0,V1,V2,V3,V4,V5,V6) => direct_call(p123) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p123 (v0) (v1) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:have/8

   %% clause 0:  have(be,V0,V1,V2,V3,V4,V5,V6):-verb_form(V8,V7,V11,V12,V3,V9,V5,V10),be(V7,V8,V0,V1,V2,V9,V4,V10,V6).
   %% clause 1:  have(V0,V0,active,[],V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p83 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p83_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p83_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Atom s -> (match s with "be" -> p83_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p83_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt) | _ -> p83_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt)
  | _ -> p83_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  have(be,V0,V1,V2,V3,V4,V5,V6):-verb_form(V8,V7,V11,V12,V3,V9,V5,V10),be(V7,V8,V0,V1,V2,V9,V4,V10,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p83_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p83_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p83_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p83_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p83_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p83_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p83_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: verb_form(V8,V7,V11,V12,V3,V9,V5,V10) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v8) (v7) (v11) (v12) (v3) (v9) (v5) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: be(V7,V8,V0,V1,V2,V9,V4,V10,V6) => direct_call(p108) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p108 (v7) (v8) (v0) (v1) (v2) (v9) (v4) (v10) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  have(V0,V0,active,[],V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p83_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 3: active *)
  match Jit.match_atomic a2 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: V1 *)
  match Jit.unify_sync v1 a5 with
  | Fail -> plFail alt | Slow -> p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V2 *)
  let v2 = a6 in
  (* arg 8: V2 *)
  match Jit.unify_sync v2 a7 with
  | Fail -> plFail alt | Slow -> p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p83_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p83_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "active" : plTerm) (fun alt -> Jit.unify a3 Jit.nil (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v1 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v2 (fun alt -> flush_wakeups (fun alt -> p83_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p83_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:rest_verb/9

   %% clause 0:  rest_verb(aux,have,V0,V1,[perf|V2],V3,V4,V5,V6):-verb_form(V7,past+part,V10,V11,V3,V8,V5,V9),have(V7,V0,V1,V2,V8,V4,V9,V6).
   %% clause 1:  rest_verb(aux,be,V0,V1,V2,V3,V4,V5,V6):-verb_form(V8,V7,V11,V12,V3,V9,V5,V10),be(V7,V8,V0,V1,V2,V9,V4,V10,V6).
   %% clause 2:  rest_verb(aux,do,V0,active,[],V1,V2,V3,V4):-verb_form(V0,inf,V5,V6,V1,V2,V3,V4).
   %% clause 3:  rest_verb(main,V0,V0,active,[],V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p77 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p77_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p77_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p77_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p77_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "aux" -> p77_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p77_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p77_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt) | "main" -> p77_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  rest_verb(aux,have,V0,V1,[perf|V2],V3,V4,V5,V6):-verb_form(V7,past+part,V10,V11,V3,V8,V5,V9),have(V7,V0,V1,V2,V8,V4,V9,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p77_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p77_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: aux *)
  match Jit.match_atomic a0 (`Atom "aux" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: have *)
  match Jit.match_atomic a1 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: [perf|V2] *)
  let st, v2 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h97 = head_of_CONS c and v2 = tail_of_CONS c in
        match Jit.match_atomic h97 (`Atom "perf" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "perf" : plTerm) v2); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p77_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p77_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p77_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (`Atom "aux" : plTerm) (fun alt -> Jit.unify a1 (`Atom "have" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 (Jit.cons (`Atom "perf" : plTerm) v2) (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p77_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p77_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: verb_form(V7,past+part,V10,V11,V3,V8,V5,V9) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v7) (k12) (v10) (v11) (v3) (v8) (v5) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: have(V7,V0,V1,V2,V8,V4,V9,V6) => direct_call(p83) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p83 (v7) (v0) (v1) (v2) (v8) (v4) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  rest_verb(aux,be,V0,V1,V2,V3,V4,V5,V6):-verb_form(V8,V7,V11,V12,V3,V9,V5,V10),be(V7,V8,V0,V1,V2,V9,V4,V10,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p77_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p77_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: aux *)
  match Jit.match_atomic a0 (`Atom "aux" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: be *)
  match Jit.match_atomic a1 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p77_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p77_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (`Atom "aux" : plTerm) (fun alt -> Jit.unify a1 (`Atom "be" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p77_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p77_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: verb_form(V8,V7,V11,V12,V3,V9,V5,V10) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v8) (v7) (v11) (v12) (v3) (v9) (v5) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: be(V7,V8,V0,V1,V2,V9,V4,V10,V6) => direct_call(p108) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p108 (v7) (v8) (v0) (v1) (v2) (v9) (v4) (v10) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  rest_verb(aux,do,V0,active,[],V1,V2,V3,V4):-verb_form(V0,inf,V5,V6,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p77_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p77_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: aux *)
  match Jit.match_atomic a0 (`Atom "aux" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: do *)
  match Jit.match_atomic a1 (`Atom "do" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: active *)
  match Jit.match_atomic a3 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 5: [] *)
  match Jit.match_atomic a4 Jit.nil with
  | Fail -> plFail alt | Slow -> p77_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V1 *)
  let v1 = a5 in
  (* arg 7: V2 *)
  let v2 = a6 in
  (* arg 8: V3 *)
  let v3 = a7 in
  (* arg 9: V4 *)
  let v4 = a8 in
  p77_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p77_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "aux" : plTerm) (fun alt -> Jit.unify a1 (`Atom "do" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 (`Atom "active" : plTerm) (fun alt -> Jit.unify a4 Jit.nil (fun alt -> Jit.unify a5 v1 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p77_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p77_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: verb_form(V0,inf,V5,V6,V1,V2,V3,V4) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) ((`Atom "inf" : plTerm)) (v5) (v6) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  rest_verb(main,V0,V0,active,[],V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p77_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: main *)
  match Jit.match_atomic a0 (`Atom "main" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: active *)
  match Jit.match_atomic a3 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 5: [] *)
  match Jit.match_atomic a4 Jit.nil with
  | Fail -> plFail alt | Slow -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V1 *)
  let v1 = a5 in
  (* arg 7: V1 *)
  match Jit.unify_sync v1 a6 with
  | Fail -> plFail alt | Slow -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V2 *)
  let v2 = a7 in
  (* arg 9: V2 *)
  match Jit.unify_sync v2 a8 with
  | Fail -> plFail alt | Slow -> p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p77_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p77_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "main" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 (`Atom "active" : plTerm) (fun alt -> Jit.unify a4 Jit.nil (fun alt -> Jit.unify a5 v1 (fun alt -> Jit.unify a6 v1 (fun alt -> Jit.unify a7 v2 (fun alt -> Jit.unify a8 v2 (fun alt -> flush_wakeups (fun alt -> p77_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p77_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:verb/8

   %% clause 0:  verb(V0,V1,V2,V3,V4,V4,V5,V6):-virtual(verb(V0,V1,V2,V3),V5,V6).
   %% clause 1:  verb(verb(V0,V1,V2+fin,V3,V4),V5,V6,V1,V7,V8,V9,V10):-verb_form(V12,V2+fin,V5,V11,V7,V16,V9,V17),verb_type(V12,V15),neg(V15,V4,V16,V13,V17,V14),rest_verb(V11,V12,V0,V1,V3,V13,V8,V14,V10),verb_type(V0,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p39 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p39_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("verb", 5) -> p39_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt) | _ -> p39_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt)
  | _ -> p39_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  verb(V0,V1,V2,V3,V4,V4,V5,V6):-virtual(verb(V0,V1,V2,V3),V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> p39_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p39_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p39_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: virtual(verb(V0,V1,V2,V3),V5,V6) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "verb" [| v0; v1; v2; v3 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  verb(verb(V0,V1,V2+fin,V3,V4),V5,V6,V1,V7,V8,V9,V10):-verb_form(V12,V2+fin,V5,V11,V7,V16,V9,V17),verb_type(V12,V15),neg(V15,V4,V16,V13,V17,V14),rest_verb(V11,V12,V0,V1,V3,V13,V8,V14,V10),verb_type(V0,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: verb(V0,V1,V2+fin,V3,V4) *)
  let st, v0, v1, v2, v3, v4 = match pl_deref a0 with
    | `CompoundN ("verb", xs) when Array.length xs = 5 ->
        (let v0 = xs.(0) in let v1 = xs.(1) in let x74 = xs.(2) in let v3 = xs.(3) in let v4 = xs.(4) in
        let st, v2 = match pl_deref x74 with
          | `Compound2 ("+", v2, x75) ->
              (match Jit.match_atomic x75 (`Atom "fin" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v2; (`Atom "fin" : plTerm) |]) :> plTerm); (Ok, v2)
          | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2, v3, v4))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "verb" [| v0; v1; ((pl_callable "+" [| v2; (`Atom "fin" : plTerm) |]) :> plTerm); v3; v4 |]) :> plTerm); (Ok, v0, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "verb" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p39_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p39_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 5: V7 *)
  let v7 = a4 in
  (* arg 6: V8 *)
  let v8 = a5 in
  (* arg 7: V9 *)
  let v9 = a6 in
  (* arg 8: V10 *)
  let v10 = a7 in
  p39_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "verb" [| v0; v1; ((pl_callable "+" [| v2; (`Atom "fin" : plTerm) |]) :> plTerm); v3; v4 |]) :> plTerm) (fun alt -> Jit.unify a1 v5 (fun alt -> Jit.unify a2 v6 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v7 (fun alt -> Jit.unify a5 v8 (fun alt -> Jit.unify a6 v9 (fun alt -> Jit.unify a7 v10 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  let v14 = plFreshVar () in let v13 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: verb_form(V12,V2+fin,V5,V11,V7,V16,V9,V17) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v12) (((pl_callable "+" [| v2; (`Atom "fin" : plTerm) |]) :> plTerm)) (v5) (v11) (v7) (v16) (v9) (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_type(V12,V15) => direct_call(p80) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p80 (v12) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: neg(V15,V4,V16,V13,V17,V14) => direct_call(p106) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p106 (v15) (v4) (v16) (v13) (v17) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rest_verb(V11,V12,V0,V1,V3,V13,V8,V14,V10) => direct_call(p77) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p77 (v11) (v12) (v0) (v1) (v3) (v13) (v8) (v14) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_type(V0,V6) => direct_call(p80) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p80 (v0) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:subj_case/1

   %% clause 0:  subj_case(#(1,0,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p151 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p151_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 3) -> p151_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subj_case(#(1,0,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p151_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p151_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(1,0,0) *)
  match Jit.match_ground a0 k98 with
  | Fail -> plFail alt | Slow -> p151_c0_slow a0 ctx cc alt | Ok ->
  p151_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p151_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k98 (fun alt -> flush_wakeups (fun alt -> p151_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p151_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:close/4

   %% clause 0:  close(V0,V0,V1,V2):-virtual(close,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p57 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p57_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  close(V0,V0,V1,V2):-virtual(close,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p57_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p57_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p57_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p57_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: virtual(close,V1,V2) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 ((`Atom "close" : plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:myopen/4

   %% clause 0:  myopen(V0,V0,V1,x(gap,nonterminal,close,V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p58 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p58_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  myopen(V0,V0,V1,x(gap,nonterminal,close,V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: x(gap,nonterminal,close,V1) *)
  let st = match pl_deref a3 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x88 = xs.(0) in let x89 = xs.(1) in let x90 = xs.(2) in let x91 = xs.(3) in
        match Jit.match_atomic x88 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x89 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x90 (`Atom "close" : plTerm) with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x91 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "close" : plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "x" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p58_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "close" : plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p58_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:whose/6

   %% clause 0:  whose(V0,V1,V2,V3,V4,x(nogap,nonterminal,np_head0(wh(V0),V1,proper),x(nogap,nonterminal,gen_marker,V5))):- @(whose,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p13_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  whose(V0,V1,V2,V3,V4,x(nogap,nonterminal,np_head0(wh(V0),V1,proper),x(nogap,nonterminal,gen_marker,V5))):- @(whose,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(nogap,nonterminal,np_head0(wh(V0),V1,proper),x(nogap,nonterminal,gen_marker,V5)) *)
  let st, v5 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x20 = xs.(0) in let x21 = xs.(1) in let x22 = xs.(2) in let x27 = xs.(3) in
        match Jit.match_atomic x20 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x21 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st = match pl_deref x22 with
          | `CompoundN ("np_head0", xs) when Array.length xs = 3 ->
              (let x23 = xs.(0) in let x25 = xs.(1) in let x26 = xs.(2) in
              let st = match pl_deref x23 with
                | `Compound1 ("wh", x24) ->
                    (match Jit.unify_sync v0 x24 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "wh" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x25 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x26 (`Atom "proper" : plTerm) with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "np_head0" [| ((pl_callable "wh" [| v0 |]) :> plTerm); v1; (`Atom "proper" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "np_head0" 3 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v5 = match pl_deref x27 with
          | `CompoundN ("x", xs) when Array.length xs = 4 ->
              (let x28 = xs.(0) in let x29 = xs.(1) in let x30 = xs.(2) in let v5 = xs.(3) in
              match Jit.match_atomic x28 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              match Jit.match_atomic x29 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              match Jit.match_atomic x30 (`Atom "gen_marker" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v5))
          | `V _ as v ->
              let v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "gen_marker" : plTerm); v5 |]) :> plTerm); (Ok, v5)
          | t -> (Jit.compound_mismatch t "x" 4, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v5))
    | `V _ as v ->
        let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np_head0" [| ((pl_callable "wh" [| v0 |]) :> plTerm); v1; (`Atom "proper" : plTerm) |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "gen_marker" : plTerm); v5 |]) :> plTerm) |]) :> plTerm), v5)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p13_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np_head0" [| ((pl_callable "wh" [| v0 |]) :> plTerm); v1; (`Atom "proper" : plTerm) |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); (`Atom "gen_marker" : plTerm); v5 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: @(whose,V2,V3,V4,V5) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "whose" : plTerm)) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rel_pron/2

   %% clause 0:  rel_pron(who,subj).
   %% clause 1:  rel_pron(whom,compl).
   %% clause 2:  rel_pron(which,undef).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p113 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p113_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p113_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p113_c2 a0 a1 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "which" -> p113_c2 a0 a1 ctx cc alt | "who" -> p113_c0 a0 a1 ctx cc alt | "whom" -> p113_c1 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  rel_pron(who,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p113_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p113_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: who *)
  match Jit.match_atomic a0 (`Atom "who" : plTerm) with
  | Fail -> plFail alt | Slow -> p113_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: subj *)
  match Jit.match_atomic a1 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p113_c0_slow a0 a1 ctx cc alt | Ok ->
  p113_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p113_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "who" : plTerm) (fun alt -> Jit.unify a1 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p113_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p113_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  rel_pron(whom,compl). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p113_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p113_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: whom *)
  match Jit.match_atomic a0 (`Atom "whom" : plTerm) with
  | Fail -> plFail alt | Slow -> p113_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: compl *)
  match Jit.match_atomic a1 (`Atom "compl" : plTerm) with
  | Fail -> plFail alt | Slow -> p113_c1_slow a0 a1 ctx cc alt | Ok ->
  p113_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p113_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "whom" : plTerm) (fun alt -> Jit.unify a1 (`Atom "compl" : plTerm) (fun alt -> flush_wakeups (fun alt -> p113_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p113_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  rel_pron(which,undef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p113_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p113_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: which *)
  match Jit.match_atomic a0 (`Atom "which" : plTerm) with
  | Fail -> plFail alt | Slow -> p113_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: undef *)
  match Jit.match_atomic a1 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p113_c2_slow a0 a1 ctx cc alt | Ok ->
  p113_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p113_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "which" : plTerm) (fun alt -> Jit.unify a1 (`Atom "undef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p113_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p113_c2_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:rel_pron/5

   %% clause 0:  rel_pron(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),rel_pron(V5,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p45 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p45_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  rel_pron(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),rel_pron(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p45_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p45_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p45_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: terminal(V5,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rel_pron(V5,V0) => direct_call(p113) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p113 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:role/3

   %% clause 0:  role(subj,V0,#(1,0,0)).
   %% clause 1:  role(compl,V0,#(0,V1,V2)).
   %% clause 2:  role(undef,main,#(V0,0,V1)).
   %% clause 3:  role(undef,aux,#(0,V0,V1)).
   %% clause 4:  role(undef,decl,V0).
   %% clause 5:  role(nil,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p78 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p78_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c5 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "compl" -> p78_c1 a0 a1 a2 ctx cc alt | "nil" -> p78_c5 a0 a1 a2 ctx cc alt | "subj" -> p78_c0 a0 a1 a2 ctx cc alt | "undef" -> p78_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p78_c4 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  role(subj,V0,#(1,0,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p78_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p78_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: subj *)
  match Jit.match_atomic a0 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: #(1,0,0) *)
  match Jit.match_ground a2 k98 with
  | Fail -> plFail alt | Slow -> p78_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p78_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p78_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "subj" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k98 (fun alt -> flush_wakeups (fun alt -> p78_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p78_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  role(compl,V0,#(0,V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p78_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p78_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: compl *)
  match Jit.match_atomic a0 (`Atom "compl" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: #(0,V1,V2) *)
  let st, v1, v2 = match pl_deref a2 with
    | `CompoundN ("#", xs) when Array.length xs = 3 ->
        (let x99 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        match Jit.match_atomic x99 (`Int (Z.of_int (0)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| (`Int (Z.of_int (0)) : plTerm); v1; v2 |]) :> plTerm); (Ok, v1, v2)
    | t -> (Jit.compound_mismatch t "#" 3, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p78_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p78_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p78_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "compl" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "#" [| (`Int (Z.of_int (0)) : plTerm); v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p78_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p78_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  role(undef,main,#(V0,0,V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p78_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p78_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: undef *)
  match Jit.match_atomic a0 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: main *)
  match Jit.match_atomic a1 (`Atom "main" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: #(V0,0,V1) *)
  let st, v0, v1 = match pl_deref a2 with
    | `CompoundN ("#", xs) when Array.length xs = 3 ->
        (let v0 = xs.(0) in let x100 = xs.(1) in let v1 = xs.(2) in
        match Jit.match_atomic x100 (`Int (Z.of_int (0)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "#" 3, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p78_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p78_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p78_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "undef" : plTerm) (fun alt -> Jit.unify a1 (`Atom "main" : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "#" [| v0; (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p78_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p78_c2_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  role(undef,aux,#(0,V0,V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p78_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p78_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: undef *)
  match Jit.match_atomic a0 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: aux *)
  match Jit.match_atomic a1 (`Atom "aux" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: #(0,V0,V1) *)
  let st, v0, v1 = match pl_deref a2 with
    | `CompoundN ("#", xs) when Array.length xs = 3 ->
        (let x101 = xs.(0) in let v0 = xs.(1) in let v1 = xs.(2) in
        match Jit.match_atomic x101 (`Int (Z.of_int (0)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| (`Int (Z.of_int (0)) : plTerm); v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "#" 3, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p78_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p78_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p78_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "undef" : plTerm) (fun alt -> Jit.unify a1 (`Atom "aux" : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "#" [| (`Int (Z.of_int (0)) : plTerm); v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p78_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p78_c3_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  role(undef,decl,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p78_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p78_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: undef *)
  match Jit.match_atomic a0 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: decl *)
  match Jit.match_atomic a1 (`Atom "decl" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  p78_c4_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p78_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "undef" : plTerm) (fun alt -> Jit.unify a1 (`Atom "decl" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p78_c4_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p78_c4_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  role(nil,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p78_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p78_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: nil *)
  match Jit.match_atomic a0 (`Atom "nil" : plTerm) with
  | Fail -> plFail alt | Slow -> p78_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p78_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p78_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "nil" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p78_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p78_c5_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:prep/1

   %% clause 0:  prep(as).
   %% clause 1:  prep(at).
   %% clause 2:  prep(of).
   %% clause 3:  prep(to).
   %% clause 4:  prep(by).
   %% clause 5:  prep(with).
   %% clause 6:  prep(in).
   %% clause 7:  prep(on).
   %% clause 8:  prep(from).
   %% clause 9:  prep(into).
   %% clause 10:  prep(through).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p119 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p119_c0 a0 ctx cc (plPushAlt (fun alt -> p119_c1 a0 ctx cc (plPushAlt (fun alt -> p119_c2 a0 ctx cc (plPushAlt (fun alt -> p119_c3 a0 ctx cc (plPushAlt (fun alt -> p119_c4 a0 ctx cc (plPushAlt (fun alt -> p119_c5 a0 ctx cc (plPushAlt (fun alt -> p119_c6 a0 ctx cc (plPushAlt (fun alt -> p119_c7 a0 ctx cc (plPushAlt (fun alt -> p119_c8 a0 ctx cc (plPushAlt (fun alt -> p119_c9 a0 ctx cc (plPushAlt (fun alt -> p119_c10 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "as" -> p119_c0 a0 ctx cc alt | "at" -> p119_c1 a0 ctx cc alt | "by" -> p119_c4 a0 ctx cc alt | "from" -> p119_c8 a0 ctx cc alt | "in" -> p119_c6 a0 ctx cc alt | "into" -> p119_c9 a0 ctx cc alt | "of" -> p119_c2 a0 ctx cc alt | "on" -> p119_c7 a0 ctx cc alt | "through" -> p119_c10 a0 ctx cc alt | "to" -> p119_c3 a0 ctx cc alt | "with" -> p119_c5 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  prep(as). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: as *)
  match Jit.match_atomic a0 (`Atom "as" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c0_slow a0 ctx cc alt | Ok ->
  p119_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "as" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  prep(at). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: at *)
  match Jit.match_atomic a0 (`Atom "at" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c1_slow a0 ctx cc alt | Ok ->
  p119_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "at" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  prep(of). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: of *)
  match Jit.match_atomic a0 (`Atom "of" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c2_slow a0 ctx cc alt | Ok ->
  p119_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "of" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  prep(to). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: to *)
  match Jit.match_atomic a0 (`Atom "to" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c3_slow a0 ctx cc alt | Ok ->
  p119_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "to" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  prep(by). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: by *)
  match Jit.match_atomic a0 (`Atom "by" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c4_slow a0 ctx cc alt | Ok ->
  p119_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "by" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  prep(with). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: with *)
  match Jit.match_atomic a0 (`Atom "with" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c5_slow a0 ctx cc alt | Ok ->
  p119_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "with" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  prep(in). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: in *)
  match Jit.match_atomic a0 (`Atom "in" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c6_slow a0 ctx cc alt | Ok ->
  p119_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "in" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  prep(on). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: on *)
  match Jit.match_atomic a0 (`Atom "on" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c7_slow a0 ctx cc alt | Ok ->
  p119_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "on" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  prep(from). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: from *)
  match Jit.match_atomic a0 (`Atom "from" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c8_slow a0 ctx cc alt | Ok ->
  p119_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "from" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  prep(into). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: into *)
  match Jit.match_atomic a0 (`Atom "into" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c9_slow a0 ctx cc alt | Ok ->
  p119_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "into" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c9_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  prep(through). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p119_c10 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p119_c10_slow a0 ctx cc alt | [] ->
  (* arg 1: through *)
  match Jit.match_atomic a0 (`Atom "through" : plTerm) with
  | Fail -> plFail alt | Slow -> p119_c10_slow a0 ctx cc alt | Ok ->
  p119_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p119_c10_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "through" : plTerm) (fun alt -> flush_wakeups (fun alt -> p119_c10_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p119_c10_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:prep/5

   %% clause 0:  prep(prep(V0),V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),prep(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p94 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p94_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("prep", 1) -> p94_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  prep(prep(V0),V1,V2,V3,V4):-terminal(V0,V1,V2,V3,V4),prep(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p94_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p94_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: prep(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("prep", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prep" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "prep" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p94_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p94_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p94_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prep" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p94_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p94_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: terminal(V0,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: prep(V0) => direct_call(p119) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p119 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:trace1/2

   %% clause 0:  trace1(#(V0,V1,1,V2),#(0,0,0,0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p104 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p104_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p104_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  trace1(#(V0,V1,1,V2),#(0,0,0,0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p104_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p104_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: #(V0,V1,1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        (let v0 = xs.(0) in let v1 = xs.(1) in let x143 = xs.(2) in let v2 = xs.(3) in
        match Jit.match_atomic x143 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; v1; (`Int (Z.of_int (1)) : plTerm); v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p104_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: #(0,0,0,0) *)
  match Jit.match_ground a1 k144 with
  | Fail -> plFail alt | Slow -> p104_c0_slow a0 a1 ctx cc alt | Ok ->
  p104_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p104_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v0; v1; (`Int (Z.of_int (1)) : plTerm); v2 |]) :> plTerm) (fun alt -> Jit.unify a1 k144 (fun alt -> flush_wakeups (fun alt -> p104_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p104_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:compl_case/1

   %% clause 0:  compl_case(#(0,V0,V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p18_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 3) -> p18_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  compl_case(#(0,V0,V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(0,V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 3 ->
        (let x34 = xs.(0) in let v0 = xs.(1) in let v1 = xs.(2) in
        match Jit.match_atomic x34 (`Int (Z.of_int (0)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| (`Int (Z.of_int (0)) : plTerm); v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "#" 3, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 ctx cc alt | Ok ->
  p18_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| (`Int (Z.of_int (0)) : plTerm); v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 v1 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:is_pred/1

   %% clause 0:  is_pred(#(V0,1,V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p32 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p32_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p32_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_pred(#(V0,1,V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(V0,1,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        (let v0 = xs.(0) in let x67 = xs.(1) in let v1 = xs.(2) in let v2 = xs.(3) in
        match Jit.match_atomic x67 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; (`Int (Z.of_int (1)) : plTerm); v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 ctx cc alt | Ok ->
  p32_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v0; (`Int (Z.of_int (1)) : plTerm); v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p32_c0_body v0 v1 v2 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:participle/3

   %% clause 0:  participle(pres+part,active,[prog]).
   %% clause 1:  participle(past+part,passive,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p91 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p91_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p91_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("+", 2) -> p91_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p91_c1 a0 a1 a2 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  participle(pres+part,active,[prog]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p91_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p91_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: pres+part *)
  match Jit.match_ground a0 k13 with
  | Fail -> plFail alt | Slow -> p91_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: active *)
  match Jit.match_atomic a1 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p91_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [prog] *)
  match Jit.match_ground a2 k110 with
  | Fail -> plFail alt | Slow -> p91_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p91_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p91_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k13 (fun alt -> Jit.unify a1 (`Atom "active" : plTerm) (fun alt -> Jit.unify a2 k110 (fun alt -> flush_wakeups (fun alt -> p91_c0_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p91_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  participle(past+part,passive,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p91_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p91_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: past+part *)
  match Jit.match_ground a0 k12 with
  | Fail -> plFail alt | Slow -> p91_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: passive *)
  match Jit.match_atomic a1 (`Atom "passive" : plTerm) with
  | Fail -> plFail alt | Slow -> p91_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p91_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p91_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p91_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k12 (fun alt -> Jit.unify a1 (`Atom "passive" : plTerm) (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p91_c1_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p91_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:participle/7

   %% clause 0:  participle(verb(V0,V1,inf,V2,V3),V4,V1,V5,V6,V7,V8):-neg(V14,V3,V5,V12,V7,V13),verb_form(V0,V9,V10,V11,V12,V6,V13,V8),participle(V9,V1,V2),verb_type(V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p121 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p121_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("verb", 5) -> p121_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  participle(verb(V0,V1,inf,V2,V3),V4,V1,V5,V6,V7,V8):-neg(V14,V3,V5,V12,V7,V13),verb_form(V0,V9,V10,V11,V12,V6,V13,V8),participle(V9,V1,V2),verb_type(V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p121_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p121_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: verb(V0,V1,inf,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("verb", xs) when Array.length xs = 5 ->
        (let v0 = xs.(0) in let v1 = xs.(1) in let x208 = xs.(2) in let v2 = xs.(3) in let v3 = xs.(4) in
        match Jit.match_atomic x208 (`Atom "inf" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2, v3))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "verb" [| v0; v1; (`Atom "inf" : plTerm); v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "verb" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p121_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p121_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V5 *)
  let v5 = a3 in
  (* arg 5: V6 *)
  let v6 = a4 in
  (* arg 6: V7 *)
  let v7 = a5 in
  (* arg 7: V8 *)
  let v8 = a6 in
  p121_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p121_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "verb" [| v0; v1; (`Atom "inf" : plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v5 (fun alt -> Jit.unify a4 v6 (fun alt -> Jit.unify a5 v7 (fun alt -> Jit.unify a6 v8 (fun alt -> flush_wakeups (fun alt -> p121_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p121_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in 
  (* jit: neg(V14,V3,V5,V12,V7,V13) => direct_call(p106) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p106 (v14) (v3) (v5) (v12) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_form(V0,V9,V10,V11,V12,V6,V13,V8) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v9) (v10) (v11) (v12) (v6) (v13) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: participle(V9,V1,V2) => direct_call(p91) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p91 (v9) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_type(V0,V4) => direct_call(p80) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p80 (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:np_mods/12

   %% clause 0:  np_mods(V0,V1,V2,[V4|V3],V5,V6,V7,V8,V9,V10,V11,V12):-np_mod(V0,V1,V4,V5,V17,V9,V15,V11,V16),trace1(V19),myplus(V19,V17,V18),minus(V5,V18,V13),myplus(V17,V5,V14),np_mods(V0,V1,V2,V3,V13,V6,V14,V8,V15,V10,V16,V12).
   %% clause 1:  np_mods(V0,V1,V2,V2,V3,V3,V4,V4,V5,V5,V6,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)

(* clause 0:  np_mods(V0,V1,V2,[V4|V3],V5,V6,V7,V8,V9,V10,V11,V12):-np_mod(V0,V1,V4,V5,V17,V9,V15,V11,V16),trace1(V19),myplus(V19,V17,V18),minus(V5,V18,V13),myplus(V17,V5,V14),np_mods(V0,V1,V2,V3,V13,V6,V14,V8,V15,V10,V16,V12). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  (* arg 11: V11 *)
  let v11 = a10 in
  (* arg 12: V12 *)
  let v12 = a11 in
  p1_c0_body v0 v1 v2 v4 v3 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v4 v3) (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 v11 (fun alt -> Jit.unify a11 v12 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 v2 v4 v3 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v2 v4 v3 v5 v6 v7 v8 v9 v10 v11 v12 (ctx:pl_context) cc alt =
  let v14 = plFreshVar () in let v13 = plFreshVar () in let v18 = plFreshVar () in let v19 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in 
  (* jit: np_mod(V0,V1,V4,V5,V17,V9,V15,V11,V16) => direct_call(p50) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p50 (v0) (v1) (v4) (v5) (v17) (v9) (v15) (v11) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V19) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v19) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: myplus(V19,V17,V18) => direct_call(p118) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p118 (v19) (v17) (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: minus(V5,V18,V13) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v5) (v18) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: myplus(V17,V5,V14) => direct_call(p118) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p118 (v17) (v5) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_mods(V0,V1,V2,V3,V13,V6,V14,V8,V15,V10,V16,V12) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (v13) (v6) (v14) (v8) (v15) (v10) (v16) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  np_mods(V0,V1,V2,V2,V3,V3,V4,V4,V5,V5,V6,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V5 *)
  match Jit.unify_sync v5 a9 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 11: V6 *)
  let v6 = a10 in
  (* arg 12: V6 *)
  match Jit.unify_sync v6 a11 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p1_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v5 (fun alt -> Jit.unify a10 v6 (fun alt -> Jit.unify a11 v6 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  cc alt

(* ==========================================================================
   user:np_mod/9

   %% clause 0:  np_mod(V0,V1,V2,V3,V4,V5,V6,V7,V8):-pp(V2,V1,V3,V4,V5,V6,V7,V8).
   %% clause 1:  np_mod(V0,V1,V2,V3,V4,V5,V6,V7,V8):-reduced_relative(V0,V2,V3,V4,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p50 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p50_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  np_mod(V0,V1,V2,V3,V4,V5,V6,V7,V8):-pp(V2,V1,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p50_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p50_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p50_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p50_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: pp(V2,V1,V3,V4,V5,V6,V7,V8) => direct_call(p153) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p153 (v2) (v1) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  np_mod(V0,V1,V2,V3,V4,V5,V6,V7,V8):-reduced_relative(V0,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p50_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p50_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p50_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p50_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: reduced_relative(V0,V2,V3,V4,V5,V6,V7,V8) => direct_call(p93) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p93 (v0) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:pp/8

   %% clause 0:  pp(V0,V1,V2,V3,V4,V4,V5,V6):-virtual(pp(V0,V1,V2,V3),V5,V6).
   %% clause 1:  pp(pp(V1,V0),V2,V3,V4,V5,V6,V7,V8):-prep(V1,V5,V12,V7,V13),prep_case(V10),np(V0,V9,V10,V11,V2,V3,V4,V12,V6,V13,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p153 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p153_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p153_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("pp", 2) -> p153_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p153_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt) | _ -> p153_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt)
  | _ -> p153_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  pp(V0,V1,V2,V3,V4,V4,V5,V6):-virtual(pp(V0,V1,V2,V3),V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p153_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p153_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> p153_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p153_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p153_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p153_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p153_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: virtual(pp(V0,V1,V2,V3),V5,V6) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "pp" [| v0; v1; v2; v3 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  pp(pp(V1,V0),V2,V3,V4,V5,V6,V7,V8):-prep(V1,V5,V12,V7,V13),prep_case(V10),np(V0,V9,V10,V11,V2,V3,V4,V12,V6,V13,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p153_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p153_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: pp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("pp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "pp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p153_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  p153_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p153_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "pp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> flush_wakeups (fun alt -> p153_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p153_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: prep(V1,V5,V12,V7,V13) => direct_call(p94) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p94 (v1) (v5) (v12) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: prep_case(V10) => direct_call(p76) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p76 (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V0,V9,V10,V11,V2,V3,V4,V12,V6,V13,V8) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v0) (v9) (v10) (v11) (v2) (v3) (v4) (v12) (v6) (v13) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:np/11

   %% clause 0:  np(V0,V1,V2,V3,V4,V5,V6,V7,V7,V8,V9):-virtual(np(V0,V1,V2,V3,V4,V5,V6),V8,V9).
   %% clause 1:  np(np(V0,V1,[]),V0,V2,def,V3,V4,V5,V6,V7,V8,V9):-is_pp(V4),pers_pron(V1,V0,V10,V6,V7,V8,V9),empty(V5),role(V10,decl,V2).
   %% clause 2:  np(np(V0,V1,V2),V0,V3,V4,V5,V6,V7,V8,V9,V10,V11):-is_pp(V6),np_head(V1,V0,V4+V12,V13,V2,V8,V15,V10,V16),np_all(V14),np_compls(V12,V0,V5,V13,V14,V7,V15,V9,V16,V11).
   %% clause 3:  np(part(V1,V0),3+V2,V3,indef,V4,V5,V6,V7,V8,V9,V10):-is_pp(V5),determiner(V1,V2,indef,V7,V15,V9,V16),@(of,V15,V13,V16,V14),s_all(V12),prep_case(V11),np(V0,3+plu,V11,def,V4,V12,V6,V13,V8,V14,V10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p14 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p14_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p14_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("np", 3) -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p14_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt) | ("part", 2) -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p14_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt) | _ -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)
  | _ -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt

(* clause 0:  np(V0,V1,V2,V3,V4,V5,V6,V7,V7,V8,V9):-virtual(np(V0,V1,V2,V3,V4,V5,V6),V8,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V7 *)
  match Jit.unify_sync v7 a8 with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V8 *)
  let v8 = a9 in
  (* arg 11: V9 *)
  let v9 = a10 in
  p14_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> Jit.unify a10 v9 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  (* jit: virtual(np(V0,V1,V2,V3,V4,V5,V6),V8,V9) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "np" [| v0; v1; v2; v3; v4; v5; v6 |]) :> plTerm)) (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  np(np(V0,V1,[]),V0,V2,def,V3,V4,V5,V6,V7,V8,V9):-is_pp(V4),pers_pron(V1,V0,V10,V6,V7,V8,V9),empty(V5),role(V10,decl,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: np(V0,V1,[]) *)
  let st, v0, v1 = match pl_deref a0 with
    | `CompoundN ("np", xs) when Array.length xs = 3 ->
        (let v0 = xs.(0) in let v1 = xs.(1) in let x31 = xs.(2) in
        match Jit.match_atomic x31 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np" [| v0; v1; Jit.nil |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "np" 3, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: def *)
  match Jit.match_atomic a3 (`Atom "def" : plTerm) with
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  (* arg 11: V9 *)
  let v9 = a10 in
  p14_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "np" [| v0; v1; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (`Atom "def" : plTerm) (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> Jit.unify a10 v9 (fun alt -> flush_wakeups (fun alt -> p14_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in 
  (* jit: is_pp(V4) => direct_call(p117) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p117 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: pers_pron(V1,V0,V10,V6,V7,V8,V9) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) (v10) (v6) (v7) (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: empty(V5) => direct_call(p105) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p105 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: role(V10,decl,V2) => direct_call(p78) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p78 (v10) ((`Atom "decl" : plTerm)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  np(np(V0,V1,V2),V0,V3,V4,V5,V6,V7,V8,V9,V10,V11):-is_pp(V6),np_head(V1,V0,V4+V12,V13,V2,V8,V15,V10,V16),np_all(V14),np_compls(V12,V0,V5,V13,V14,V7,V15,V9,V16,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: np(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("np", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "np" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p14_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  (* arg 11: V11 *)
  let v11 = a10 in
  p14_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "np" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 v11 (fun alt -> flush_wakeups (fun alt -> p14_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  let v14 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: is_pp(V6) => direct_call(p117) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p117 (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_head(V1,V0,V4+V12,V13,V2,V8,V15,V10,V16) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v1) (v0) (((pl_callable "+" [| v4; v12 |]) :> plTerm)) (v13) (v2) (v8) (v15) (v10) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_all(V14) => direct_call(p130) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p130 (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_compls(V12,V0,V5,V13,V14,V7,V15,V9,V16,V11) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v12) (v0) (v5) (v13) (v14) (v7) (v15) (v9) (v16) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  np(part(V1,V0),3+V2,V3,indef,V4,V5,V6,V7,V8,V9,V10):-is_pp(V5),determiner(V1,V2,indef,V7,V15,V9,V16),@(of,V15,V13,V16,V14),s_all(V12),prep_case(V11),np(V0,3+plu,V11,def,V4,V12,V6,V13,V8,V14,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: part(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("part", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "part" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "part" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: 3+V2 *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("+", x33, v2) ->
        (match Jit.match_atomic x33 (`Int (Z.of_int (3)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v2 |]) :> plTerm); (Ok, v2)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: indef *)
  match Jit.match_atomic a3 (`Atom "indef" : plTerm) with
  | Fail -> plFail alt | Slow -> p14_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p14_c3_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "part" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v2 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (`Atom "indef" : plTerm) (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> Jit.unify a10 v10 (fun alt -> flush_wakeups (fun alt -> p14_c3_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c3_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in 
  (* jit: is_pp(V5) => direct_call(p117) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p117 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: determiner(V1,V2,indef,V7,V15,V9,V16) => direct_call(p122) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p122 (v1) (v2) ((`Atom "indef" : plTerm)) (v7) (v15) (v9) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(of,V15,V13,V16,V14) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "of" : plTerm)) (v15) (v13) (v16) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s_all(V12) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: prep_case(V11) => direct_call(p76) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p76 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V0,3+plu,V11,def,V4,V12,V6,V13,V8,V14,V10) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v0) (k32) (v11) ((`Atom "def" : plTerm)) (v4) (v12) (v6) (v13) (v8) (v14) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:np_compls/10

   %% clause 0:  np_compls(proper,V0,V1,[],V2,V3,V4,V4,V5,V5):-empty(V3).
   %% clause 1:  np_compls(common,V0,V1,V2,V3,V4,V5,V6,V7,V8):-np_all(V14),np_mods(V0,V1,V9,V2,V3,V10,V14,V11,V5,V12,V7,V13),relative(V0,V9,V10,V11,V4,V12,V6,V13,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p60 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p60_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)
  | `Atom s -> (match s with "common" -> p60_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | "proper" -> p60_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  np_compls(proper,V0,V1,[],V2,V3,V4,V4,V5,V5):-empty(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: proper *)
  match Jit.match_atomic a0 (`Atom "proper" : plTerm) with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V5 *)
  match Jit.unify_sync v5 a9 with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  p60_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom "proper" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v5 (fun alt -> flush_wakeups (fun alt -> p60_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p60_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: empty(V3) => direct_call(p105) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p105 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  np_compls(common,V0,V1,V2,V3,V4,V5,V6,V7,V8):-np_all(V14),np_mods(V0,V1,V9,V2,V3,V10,V14,V11,V5,V12,V7,V13),relative(V0,V9,V10,V11,V4,V12,V6,V13,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: common *)
  match Jit.match_atomic a0 (`Atom "common" : plTerm) with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  p60_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 (`Atom "common" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> flush_wakeups (fun alt -> p60_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p60_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v14 = plFreshVar () in 
  (* jit: np_all(V14) => direct_call(p130) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p130 (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_mods(V0,V1,V9,V2,V3,V10,V14,V11,V5,V12,V7,V13) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v9) (v2) (v3) (v10) (v14) (v11) (v5) (v12) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: relative(V0,V9,V10,V11,V4,V12,V6,V13,V8) => direct_call(p95) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p95 (v0) (v9) (v10) (v11) (v4) (v12) (v6) (v13) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:relative/9

   %% clause 0:  relative(V0,[V1],V2,V3,V4,V5,V6,V7,V8):-is_pred(V2),rel_conj(V0,V9,V1,V4,V5,V6,V7,V8).
   %% clause 1:  relative(V0,[],V1,V2,V2,V3,V3,V4,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p95 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p95_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p95_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  relative(V0,[V1],V2,V3,V4,V5,V6,V7,V8):-is_pred(V2),rel_conj(V0,V9,V1,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p95_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p95_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t128 = tail_of_CONS c in
        match Jit.match_atomic t128 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 Jit.nil); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p95_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p95_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p95_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v1 Jit.nil) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p95_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p95_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (* jit: is_pred(V2) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rel_conj(V0,V9,V1,V4,V5,V6,V7,V8) => direct_call(p148) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p148 (v0) (v9) (v1) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  relative(V0,[],V1,V2,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p95_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p95_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p95_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p95_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V3 *)
  match Jit.unify_sync v3 a6 with
  | Fail -> plFail alt | Slow -> p95_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V4 *)
  let v4 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p95_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p95_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p95_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p95_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p95_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  cc alt

(* ==========================================================================
   user:rel_conj/8

   %% clause 0:  rel_conj(V0,V1,V2,V3,V4,V5,V6,V7):-rel(V0,V8,V9,V4,V10,V6,V11),rel_rest(V0,V1,V8,V2,V9,V3,V10,V5,V11,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p148 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p148_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  rel_conj(V0,V1,V2,V3,V4,V5,V6,V7):-rel(V0,V8,V9,V4,V10,V6,V11),rel_rest(V0,V1,V8,V2,V9,V3,V10,V5,V11,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p148_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p148_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p148_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p148_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p148_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p148_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: rel(V0,V8,V9,V4,V10,V6,V11) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v0) (v8) (v9) (v4) (v10) (v6) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rel_rest(V0,V1,V8,V2,V9,V3,V10,V5,V11,V7) => direct_call(p74) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p74 (v0) (v1) (v8) (v2) (v9) (v3) (v10) (v5) (v11) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:rel/7

   %% clause 0:  rel(V0,rel(V2,V1),V3,V4,V5,V6,V7):-myopen(V4,V14,V6,V15),variable(V0,V2,V14,V12,V15,V13),s(V1,V10,V12,V8,V13,V9),trace1(V11),minus(V10,V11,V3),close(V8,V5,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p54 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p54_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  rel(V0,rel(V2,V1),V3,V4,V5,V6,V7):-myopen(V4,V14,V6,V15),variable(V0,V2,V14,V12,V15,V13),s(V1,V10,V12,V8,V13,V9),trace1(V11),minus(V10,V11,V3),close(V8,V5,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: rel(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("rel", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "rel" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "rel" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p54_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  p54_c0_body v0 v2 v1 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "rel" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> flush_wakeups (fun alt -> p54_c0_body v0 v2 v1 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c0_body v0 v2 v1 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in 
  (* jit: myopen(V4,V14,V6,V15) => direct_call(p58) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v4) (v14) (v6) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: variable(V0,V2,V14,V12,V15,V13) => direct_call(p92) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p92 (v0) (v2) (v14) (v12) (v15) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s(V1,V10,V12,V8,V13,V9) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v1) (v10) (v12) (v8) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V11) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: minus(V10,V11,V3) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v10) (v11) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: close(V8,V5,V9,V7) => direct_call(p57) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v8) (v5) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:s/6

   %% clause 0:  s(s(V0,V1,V2,V3),V4,V5,V6,V7,V8):-subj(V0,V20,V15,V5,V21,V7,V22),verb(V1,V20,V15,V16,V21,V18,V22,V19),empty(V17),s_all(V13),verb_args(V15,V16,V2,V17,V14,V18,V11,V19,V12),minus(V13,V14,V9),myplus(V13,V14,V10),verb_mods(V3,V9,V10,V4,V11,V6,V12,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p112 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p112_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("s", 4) -> p112_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  s(s(V0,V1,V2,V3),V4,V5,V6,V7,V8):-subj(V0,V20,V15,V5,V21,V7,V22),verb(V1,V20,V15,V16,V21,V18,V22,V19),empty(V17),s_all(V13),verb_args(V15,V16,V2,V17,V14,V18,V11,V19,V12),minus(V13,V14,V9),myplus(V13,V14,V10),verb_mods(V3,V9,V10,V4,V11,V6,V12,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p112_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p112_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: s(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("s", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "s" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "s" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p112_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  (* arg 4: V6 *)
  let v6 = a3 in
  (* arg 5: V7 *)
  let v7 = a4 in
  (* arg 6: V8 *)
  let v8 = a5 in
  p112_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p112_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "s" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> Jit.unify a3 v6 (fun alt -> Jit.unify a4 v7 (fun alt -> Jit.unify a5 v8 (fun alt -> flush_wakeups (fun alt -> p112_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p112_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v17 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v16 = plFreshVar () in let v22 = plFreshVar () in let v21 = plFreshVar () in let v15 = plFreshVar () in let v20 = plFreshVar () in 
  (* jit: subj(V0,V20,V15,V5,V21,V7,V22) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v20) (v15) (v5) (v21) (v7) (v22) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb(V1,V20,V15,V16,V21,V18,V22,V19) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v1) (v20) (v15) (v16) (v21) (v18) (v22) (v19) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: empty(V17) => direct_call(p105) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p105 (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s_all(V13) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_args(V15,V16,V2,V17,V14,V18,V11,V19,V12) => direct_call(p140) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p140 (v15) (v16) (v2) (v17) (v14) (v18) (v11) (v19) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: minus(V13,V14,V9) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v13) (v14) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: myplus(V13,V14,V10) => direct_call(p118) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p118 (v13) (v14) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_mods(V3,V9,V10,V4,V11,V6,V12,V8) => direct_call(p89) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p89 (v3) (v9) (v10) (v4) (v11) (v6) (v12) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:verb_args/9

   %% clause 0:  verb_args(V1+V0,V2,V3,V4,V5,V6,V7,V8,V9):-advs(V3,V10,V13,V6,V11,V8,V12),verb_args(V0,V2,V10,V4,V5,V11,V7,V12,V9).
   %% clause 1:  verb_args(trans,active,[arg(dir,V0)],V1,V2,V3,V4,V5,V6):-verb_arg(np,V0,V2,V3,V4,V5,V6).
   %% clause 2:  verb_args(ditrans,V0,[arg(V3,V2)|V1],V4,V5,V6,V7,V8,V9):-verb_arg(np,V2,V10,V6,V11,V8,V12),object(V3,V1,V10,V5,V11,V7,V12,V9).
   %% clause 3:  verb_args(be,V0,[void],V1,V1,V2,V3,V4,V5):-terminal(there,V2,V3,V4,V5).
   %% clause 4:  verb_args(be,V0,[arg(predicate,V1)],V2,V3,V4,V5,V6,V7):-pred_conj(V8,V1,V3,V4,V5,V6,V7).
   %% clause 5:  verb_args(be,V0,[arg(dir,V1)],V2,V3,V4,V5,V6,V7):-verb_arg(np,V1,V3,V4,V5,V6,V7).
   %% clause 6:  verb_args(have,active,[arg(dir,V0)],V1,V2,V3,V4,V5,V6):-verb_arg(np,V0,V2,V3,V4,V5,V6).
   %% clause 7:  verb_args(V0,V1,[],V2,V2,V3,V3,V4,V4):-no_args(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p140 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p140_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c6 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "be" -> p140_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt) | "ditrans" -> p140_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | "have" -> p140_c6 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | "trans" -> p140_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | _ -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("+", 2) -> p140_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | _ -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt)
  | _ -> p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt

(* clause 0:  verb_args(V1+V0,V2,V3,V4,V5,V6,V7,V8,V9):-advs(V3,V10,V13,V6,V11,V8,V12),verb_args(V0,V2,V10,V4,V5,V11,V7,V12,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V1+V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("+", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p140_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  p140_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> flush_wakeups (fun alt -> p140_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v10 = plFreshVar () in 
  (* jit: advs(V3,V10,V13,V6,V11,V8,V12) => direct_call(p146) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p146 (v3) (v10) (v13) (v6) (v11) (v8) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_args(V0,V2,V10,V4,V5,V11,V7,V12,V9) => direct_call(p140) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p140 (v0) (v2) (v10) (v4) (v5) (v11) (v7) (v12) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  verb_args(trans,active,[arg(dir,V0)],V1,V2,V3,V4,V5,V6):-verb_arg(np,V0,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: trans *)
  match Jit.match_atomic a0 (`Atom "trans" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: active *)
  match Jit.match_atomic a1 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: [arg(dir,V0)] *)
  let st, v0 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h244 = head_of_CONS c and t246 = tail_of_CONS c in
        let st, v0 = match pl_deref h244 with
          | `Compound2 ("arg", x245, v0) ->
              (match Jit.match_atomic x245 (`Atom "dir" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "arg" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic t246 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm) Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p140_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p140_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (`Atom "trans" : plTerm) (fun alt -> Jit.unify a1 (`Atom "active" : plTerm) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm) Jit.nil) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p140_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: verb_arg(np,V0,V2,V3,V4,V5,V6) => direct_call(p79) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p79 ((`Atom "np" : plTerm)) (v0) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  verb_args(ditrans,V0,[arg(V3,V2)|V1],V4,V5,V6,V7,V8,V9):-verb_arg(np,V2,V10,V6,V11,V8,V12),object(V3,V1,V10,V5,V11,V7,V12,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: ditrans *)
  match Jit.match_atomic a0 (`Atom "ditrans" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [arg(V3,V2)|V1] *)
  let st, v3, v2, v1 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h247 = head_of_CONS c and v1 = tail_of_CONS c in
        let st, v3, v2 = match pl_deref h247 with
          | `Compound2 ("arg", v3, v2) ->
              (Ok, v3, v2)
          | `V _ as v ->
              let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "arg" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
          | t -> (Jit.compound_mismatch t "arg" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "arg" [| v3; v2 |]) :> plTerm) v1); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p140_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  p140_c2_body v0 v3 v2 v1 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 (`Atom "ditrans" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "arg" [| v3; v2 |]) :> plTerm) v1) (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> flush_wakeups (fun alt -> p140_c2_body v0 v3 v2 v1 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c2_body v0 v3 v2 v1 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (* jit: verb_arg(np,V2,V10,V6,V11,V8,V12) => direct_call(p79) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p79 ((`Atom "np" : plTerm)) (v2) (v10) (v6) (v11) (v8) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: object(V3,V1,V10,V5,V11,V7,V12,V9) => direct_call(p149) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p149 (v3) (v1) (v10) (v5) (v11) (v7) (v12) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  verb_args(be,V0,[void],V1,V1,V2,V3,V4,V5):-terminal(there,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [void] *)
  match Jit.match_ground a2 k248 with
  | Fail -> plFail alt | Slow -> p140_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p140_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V3 *)
  let v3 = a6 in
  (* arg 8: V4 *)
  let v4 = a7 in
  (* arg 9: V5 *)
  let v5 = a8 in
  p140_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k248 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> flush_wakeups (fun alt -> p140_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c3_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: terminal(there,V2,V3,V4,V5) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 ((`Atom "there" : plTerm)) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 4:  verb_args(be,V0,[arg(predicate,V1)],V2,V3,V4,V5,V6,V7):-pred_conj(V8,V1,V3,V4,V5,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [arg(predicate,V1)] *)
  let st, v1 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h249 = head_of_CONS c and t251 = tail_of_CONS c in
        let st, v1 = match pl_deref h249 with
          | `Compound2 ("arg", x250, v1) ->
              (match Jit.match_atomic x250 (`Atom "predicate" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "arg" [| (`Atom "predicate" : plTerm); v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "arg" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic t251 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "arg" [| (`Atom "predicate" : plTerm); v1 |]) :> plTerm) Jit.nil); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p140_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  p140_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "arg" [| (`Atom "predicate" : plTerm); v1 |]) :> plTerm) Jit.nil) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> flush_wakeups (fun alt -> p140_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c4_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: pred_conj(V8,V1,V3,V4,V5,V6,V7) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v8) (v1) (v3) (v4) (v5) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 5:  verb_args(be,V0,[arg(dir,V1)],V2,V3,V4,V5,V6,V7):-verb_arg(np,V1,V3,V4,V5,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: be *)
  match Jit.match_atomic a0 (`Atom "be" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [arg(dir,V1)] *)
  let st, v1 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h252 = head_of_CONS c and t254 = tail_of_CONS c in
        let st, v1 = match pl_deref h252 with
          | `Compound2 ("arg", x253, v1) ->
              (match Jit.match_atomic x253 (`Atom "dir" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "arg" [| (`Atom "dir" : plTerm); v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "arg" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic t254 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v1 |]) :> plTerm) Jit.nil); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p140_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  p140_c5_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (`Atom "be" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v1 |]) :> plTerm) Jit.nil) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> flush_wakeups (fun alt -> p140_c5_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c5_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: verb_arg(np,V1,V3,V4,V5,V6,V7) => direct_call(p79) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p79 ((`Atom "np" : plTerm)) (v1) (v3) (v4) (v5) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 6:  verb_args(have,active,[arg(dir,V0)],V1,V2,V3,V4,V5,V6):-verb_arg(np,V0,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c6 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c6_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: have *)
  match Jit.match_atomic a0 (`Atom "have" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c6_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: active *)
  match Jit.match_atomic a1 (`Atom "active" : plTerm) with
  | Fail -> plFail alt | Slow -> p140_c6_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 3: [arg(dir,V0)] *)
  let st, v0 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h255 = head_of_CONS c and t257 = tail_of_CONS c in
        let st, v0 = match pl_deref h255 with
          | `Compound2 ("arg", x256, v0) ->
              (match Jit.match_atomic x256 (`Atom "dir" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "arg" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic t257 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm) Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p140_c6_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p140_c6_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c6_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (`Atom "have" : plTerm) (fun alt -> Jit.unify a1 (`Atom "active" : plTerm) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm) Jit.nil) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p140_c6_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c6_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: verb_arg(np,V0,V2,V3,V4,V5,V6) => direct_call(p79) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p79 ((`Atom "np" : plTerm)) (v0) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 7:  verb_args(V0,V1,[],V2,V2,V3,V3,V4,V4):-no_args(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p140_c7 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p140_c7_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p140_c7_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p140_c7_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V3 *)
  match Jit.unify_sync v3 a6 with
  | Fail -> plFail alt | Slow -> p140_c7_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V4 *)
  let v4 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p140_c7_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p140_c7_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p140_c7_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p140_c7_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p140_c7_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: no_args(V0) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:object/8

   %% clause 0:  object(V0,V1,V2,V3,V4,V5,V6,V7):-adv(V12),minus(V12,V2,V11),advs(V1,V8,V11,V4,V9,V6,V10),obj(V0,V8,V2,V3,V9,V5,V10,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p149 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p149_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  object(V0,V1,V2,V3,V4,V5,V6,V7):-adv(V12),minus(V12,V2,V11),advs(V1,V8,V11,V4,V9,V6,V10),obj(V0,V8,V2,V3,V9,V5,V10,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p149_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p149_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p149_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p149_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p149_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p149_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: adv(V12) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: minus(V12,V2,V11) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v12) (v2) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: advs(V1,V8,V11,V4,V9,V6,V10) => direct_call(p146) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p146 (v1) (v8) (v11) (v4) (v9) (v6) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: obj(V0,V8,V2,V3,V9,V5,V10,V7) => direct_call(p90) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p90 (v0) (v8) (v2) (v3) (v9) (v5) (v10) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:obj/8

   %% clause 0:  obj(ind,[arg(dir,V0)],V1,V2,V3,V4,V5,V6):-verb_arg(np,V0,V2,V3,V4,V5,V6).
   %% clause 1:  obj(dir,[],V0,V0,V1,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p90 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p90_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p90_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Atom s -> (match s with "dir" -> p90_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | "ind" -> p90_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  obj(ind,[arg(dir,V0)],V1,V2,V3,V4,V5,V6):-verb_arg(np,V0,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p90_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p90_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: ind *)
  match Jit.match_atomic a0 (`Atom "ind" : plTerm) with
  | Fail -> plFail alt | Slow -> p90_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: [arg(dir,V0)] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h107 = head_of_CONS c and t109 = tail_of_CONS c in
        let st, v0 = match pl_deref h107 with
          | `Compound2 ("arg", x108, v0) ->
              (match Jit.match_atomic x108 (`Atom "dir" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "arg" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic t109 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm) Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p90_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p90_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p90_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (`Atom "ind" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "arg" [| (`Atom "dir" : plTerm); v0 |]) :> plTerm) Jit.nil) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p90_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p90_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: verb_arg(np,V0,V2,V3,V4,V5,V6) => direct_call(p79) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p79 ((`Atom "np" : plTerm)) (v0) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  obj(dir,[],V0,V0,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p90_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: dir *)
  match Jit.match_atomic a0 (`Atom "dir" : plTerm) with
  | Fail -> plFail alt | Slow -> p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: V1 *)
  match Jit.unify_sync v1 a5 with
  | Fail -> plFail alt | Slow -> p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V2 *)
  let v2 = a6 in
  (* arg 8: V2 *)
  match Jit.unify_sync v2 a7 with
  | Fail -> plFail alt | Slow -> p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p90_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p90_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "dir" : plTerm) (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v1 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v2 (fun alt -> flush_wakeups (fun alt -> p90_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p90_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* ==========================================================================
   user:verb_arg/7

   %% clause 0:  verb_arg(np,V0,V1,V2,V3,V4,V5):-s_all(V9),verb_case(V7),np(V0,V6,V7,V8,compl,V9,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p79 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p79_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | `Atom s -> (match s with "np" -> p79_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  verb_arg(np,V0,V1,V2,V3,V4,V5):-s_all(V9),verb_case(V7),np(V0,V6,V7,V8,compl,V9,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p79_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p79_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: np *)
  match Jit.match_atomic a0 (`Atom "np" : plTerm) with
  | Fail -> plFail alt | Slow -> p79_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p79_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p79_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom "np" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p79_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p79_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: s_all(V9) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_case(V7) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V0,V6,V7,V8,compl,V9,V1,V2,V3,V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v0) (v6) (v7) (v8) ((`Atom "compl" : plTerm)) (v9) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:pred_conj/7

   %% clause 0:  pred_conj(V0,V1,V2,V3,V4,V5,V6):-predicate(V11,V7,V8,V3,V9,V5,V10),pred_rest(V0,V7,V1,V8,V2,V9,V4,V10,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p40 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p40_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  pred_conj(V0,V1,V2,V3,V4,V5,V6):-predicate(V11,V7,V8,V3,V9,V5,V10),pred_rest(V0,V7,V1,V8,V2,V9,V4,V10,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p40_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p40_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v11 = plFreshVar () in 
  (* jit: predicate(V11,V7,V8,V3,V9,V5,V10) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v11) (v7) (v8) (v3) (v9) (v5) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: pred_rest(V0,V7,V1,V8,V2,V9,V4,V10,V6) => direct_call(p134) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p134 (v0) (v7) (v1) (v8) (v2) (v9) (v4) (v10) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:pred_rest/9

   %% clause 0:  pred_rest(V0,V1,V2,V3,V4,V5,V6,V7,V8):-conj(V0,V9,V1,V10,V2,V5,V11,V7,V12),pred_conj(V9,V10,V4,V11,V6,V12,V8).
   %% clause 1:  pred_rest(V0,V1,V1,V2,V2,V3,V3,V4,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p134 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p134_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p134_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  pred_rest(V0,V1,V2,V3,V4,V5,V6,V7,V8):-conj(V0,V9,V1,V10,V2,V5,V11,V7,V12),pred_conj(V9,V10,V4,V11,V6,V12,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p134_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p134_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p134_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p134_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p134_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p134_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: conj(V0,V9,V1,V10,V2,V5,V11,V7,V12) => direct_call(p147) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p147 (v0) (v9) (v1) (v10) (v2) (v5) (v11) (v7) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: pred_conj(V9,V10,V4,V11,V6,V12,V8) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v9) (v10) (v4) (v11) (v6) (v12) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  pred_rest(V0,V1,V1,V2,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p134_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p134_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p134_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p134_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V3 *)
  match Jit.unify_sync v3 a6 with
  | Fail -> plFail alt | Slow -> p134_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V4 *)
  let v4 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p134_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p134_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p134_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p134_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p134_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  cc alt

(* ==========================================================================
   user:predicate/7

   %% clause 0:  predicate(V0,V1,V2,V3,V3,V4,V5):-virtual(predicate(V0,V1,V2),V4,V5).
   %% clause 1:  predicate(V0,V1,V2,V3,V4,V5,V6):-adj_phrase(V1,V2,V3,V4,V5,V6).
   %% clause 2:  predicate(neg,V0,V1,V2,V3,V4,V5):-s_all(V6),pp(V0,compl,V6,V1,V2,V3,V4,V5).
   %% clause 3:  predicate(V0,V1,V2,V3,V4,V5,V6):-s_all(V7),adv_phrase(V1,V7,V2,V3,V4,V5,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p31 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "neg" -> p31_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)) alt) | _ -> p31_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt))
  | _ -> p31_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p31_c3 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)

(* clause 0:  predicate(V0,V1,V2,V3,V3,V4,V5):-virtual(predicate(V0,V1,V2),V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p31_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: virtual(predicate(V0,V1,V2),V4,V5) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "predicate" [| v0; v1; v2 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  predicate(V0,V1,V2,V3,V4,V5,V6):-adj_phrase(V1,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p31_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p31_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: adj_phrase(V1,V2,V3,V4,V5,V6) => direct_call(p102) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p102 (v1) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  predicate(neg,V0,V1,V2,V3,V4,V5):-s_all(V6),pp(V0,compl,V6,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: neg *)
  match Jit.match_atomic a0 (`Atom "neg" : plTerm) with
  | Fail -> plFail alt | Slow -> p31_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p31_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom "neg" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p31_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: s_all(V6) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: pp(V0,compl,V6,V1,V2,V3,V4,V5) => direct_call(p153) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p153 (v0) ((`Atom "compl" : plTerm)) (v6) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  predicate(V0,V1,V2,V3,V4,V5,V6):-s_all(V7),adv_phrase(V1,V7,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c3 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c3_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p31_c3_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c3_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p31_c3_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c3_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: s_all(V7) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adv_phrase(V1,V7,V2,V3,V4,V5,V6) => direct_call(p152) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p152 (v1) (v7) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:adj_phrase/6

   %% clause 0:  adj_phrase(V0,V1,V2,V3,V4,V5):-adj(V6,V0,V2,V3,V4,V5),empty(V1).
   %% clause 1:  adj_phrase(V0,V1,V2,V3,V4,V5):-comp_phrase(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p102 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p102_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p102_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  adj_phrase(V0,V1,V2,V3,V4,V5):-adj(V6,V0,V2,V3,V4,V5),empty(V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p102_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p102_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p102_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p102_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p102_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p102_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: adj(V6,V0,V2,V3,V4,V5) => direct_call(p156) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p156 (v6) (v0) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: empty(V1) => direct_call(p105) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p105 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  adj_phrase(V0,V1,V2,V3,V4,V5):-comp_phrase(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p102_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p102_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p102_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p102_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p102_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p102_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: comp_phrase(V0,V1,V2,V3,V4,V5) => direct_call(p82) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p82 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:comp_phrase/6

   %% clause 0:  comp_phrase(comp(V0,V1,V2),V3,V4,V5,V6,V7):-comp(V0,V1,V4,V12,V6,V13),np_no_trace(V11),prep_case(V9),np(V2,V8,V9,V10,compl,V11,V3,V12,V5,V13,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p82 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p82_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("comp", 3) -> p82_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  comp_phrase(comp(V0,V1,V2),V3,V4,V5,V6,V7):-comp(V0,V1,V4,V12,V6,V13),np_no_trace(V11),prep_case(V9),np(V2,V8,V9,V10,compl,V11,V3,V12,V5,V13,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p82_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p82_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: comp(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("comp", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "comp" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "comp" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p82_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: V4 *)
  let v4 = a2 in
  (* arg 4: V5 *)
  let v5 = a3 in
  (* arg 5: V6 *)
  let v6 = a4 in
  (* arg 6: V7 *)
  let v7 = a5 in
  p82_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p82_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "comp" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 v4 (fun alt -> Jit.unify a3 v5 (fun alt -> Jit.unify a4 v6 (fun alt -> Jit.unify a5 v7 (fun alt -> flush_wakeups (fun alt -> p82_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p82_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: comp(V0,V1,V4,V12,V6,V13) => direct_call(p110) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p110 (v0) (v1) (v4) (v12) (v6) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np_no_trace(V11) => direct_call(p46) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p46 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: prep_case(V9) => direct_call(p76) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p76 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V2,V8,V9,V10,compl,V11,V3,V12,V5,V13,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v8) (v9) (v10) ((`Atom "compl" : plTerm)) (v11) (v3) (v12) (v5) (v13) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:adv_phrase/7

   %% clause 0:  adv_phrase(V0,V1,V2,V3,V3,V4,V5):-virtual(adv_phrase(V0,V1,V2),V4,V5).
   %% clause 1:  adv_phrase(pp(V1,V0),V2,V3,V4,V5,V6,V7):-loc_pred(V1,V4,V8,V6,V9),pp(pp(prep(of),V0),compl,V2,V3,V8,V5,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p152 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p152_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p152_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("pp", 2) -> p152_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p152_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | _ -> p152_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt)
  | _ -> p152_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  adv_phrase(V0,V1,V2,V3,V3,V4,V5):-virtual(adv_phrase(V0,V1,V2),V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p152_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p152_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p152_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p152_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p152_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p152_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p152_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: virtual(adv_phrase(V0,V1,V2),V4,V5) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (((pl_callable "adv_phrase" [| v0; v1; v2 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  adv_phrase(pp(V1,V0),V2,V3,V4,V5,V6,V7):-loc_pred(V1,V4,V8,V6,V9),pp(pp(prep(of),V0),compl,V2,V3,V8,V5,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p152_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p152_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: pp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("pp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "pp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p152_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  p152_c1_body v1 v0 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p152_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "pp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> flush_wakeups (fun alt -> p152_c1_body v1 v0 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p152_c1_body v1 v0 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: loc_pred(V1,V4,V8,V6,V9) => direct_call(p124) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p124 (v1) (v4) (v8) (v6) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: pp(pp(prep(of),V0),compl,V2,V3,V8,V5,V9,V7) => direct_call(p153) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p153 (((pl_callable "pp" [| k269; v0 |]) :> plTerm)) ((`Atom "compl" : plTerm)) (v2) (v3) (v8) (v5) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:subj/7

   %% clause 0:  subj(there,V0,V1+be,V2,V3,V4,V5):- @(there,V2,V3,V4,V5).
   %% clause 1:  subj(V0,V1,V2,V3,V4,V5,V6):-s_all(V9),subj_case(V7),np(V0,V1,V7,V8,subj,V9,V10,V3,V4,V5,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Atom s -> (match s with "there" -> p6_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | _ -> p6_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt)
  | _ -> p6_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  subj(there,V0,V1+be,V2,V3,V4,V5):- @(there,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: there *)
  match Jit.match_atomic a0 (`Atom "there" : plTerm) with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1+be *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 ("+", v1, x18) ->
        (match Jit.match_atomic x18 (`Atom "be" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v1; (`Atom "be" : plTerm) |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p6_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom "there" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "+" [| v1; (`Atom "be" : plTerm) |]) :> plTerm) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: @(there,V2,V3,V4,V5) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "there" : plTerm)) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subj(V0,V1,V2,V3,V4,V5,V6):-s_all(V9),subj_case(V7),np(V0,V1,V7,V8,subj,V9,V10,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p6_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: s_all(V9) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subj_case(V7) => direct_call(p151) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p151 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V0,V1,V7,V8,subj,V9,V10,V3,V4,V5,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v0) (v1) (v7) (v8) ((`Atom "subj" : plTerm)) (v9) (v10) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:verb_mods/8

   %% clause 0:  verb_mods([V1|V0],V2,V3,V4,V5,V6,V7,V8):-verb_mod(V1,V2,V13,V5,V11,V7,V12),trace1(V15),myplus(V15,V13,V14),minus(V2,V14,V9),myplus(V13,V2,V10),verb_mods(V0,V9,V10,V4,V11,V6,V12,V8).
   %% clause 1:  verb_mods([],V0,V1,V1,V2,V2,V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p89 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p89_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p89_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Nil _ -> p89_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
  | #is_CONS -> p89_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
  | _ -> plFail alt

(* clause 0:  verb_mods([V1|V0],V2,V3,V4,V5,V6,V7,V8):-verb_mod(V1,V2,V13,V5,V11,V7,V12),trace1(V15),myplus(V15,V13,V14),minus(V2,V14,V9),myplus(V13,V2,V10),verb_mods(V0,V9,V10,V4,V11,V6,V12,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p89_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p89_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p89_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  p89_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p89_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> flush_wakeups (fun alt -> p89_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p89_c0_body v1 v0 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in 
  (* jit: verb_mod(V1,V2,V13,V5,V11,V7,V12) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v1) (v2) (v13) (v5) (v11) (v7) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V15) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: myplus(V15,V13,V14) => direct_call(p118) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p118 (v15) (v13) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: minus(V2,V14,V9) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v14) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: myplus(V13,V2,V10) => direct_call(p118) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p118 (v13) (v2) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_mods(V0,V9,V10,V4,V11,V6,V12,V8) => direct_call(p89) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p89 (v0) (v9) (v10) (v4) (v11) (v6) (v12) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  verb_mods([],V0,V1,V1,V2,V2,V3,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p89_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p89_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p89_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p89_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> p89_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V3 *)
  let v3 = a6 in
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p89_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p89_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p89_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v3 (fun alt -> flush_wakeups (fun alt -> p89_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p89_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* ==========================================================================
   user:verb_mod/7

   %% clause 0:  verb_mod(V0,V1,V2,V3,V4,V5,V6):-adv_phrase(V0,V1,V2,V3,V4,V5,V6).
   %% clause 1:  verb_mod(V0,V1,V2,V3,V4,V5,V6):-is_adv(V1),adverb(V0,V3,V4,V5,V6),empty(V2).
   %% clause 2:  verb_mod(V0,V1,V2,V3,V4,V5,V6):-pp(V0,compl,V1,V2,V3,V4,V5,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p48 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p48_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p48_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p48_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)

(* clause 0:  verb_mod(V0,V1,V2,V3,V4,V5,V6):-adv_phrase(V0,V1,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p48_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p48_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: adv_phrase(V0,V1,V2,V3,V4,V5,V6) => direct_call(p152) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p152 (v0) (v1) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  verb_mod(V0,V1,V2,V3,V4,V5,V6):-is_adv(V1),adverb(V0,V3,V4,V5,V6),empty(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p48_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p48_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: is_adv(V1) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adverb(V0,V3,V4,V5,V6) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: empty(V2) => direct_call(p105) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p105 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  verb_mod(V0,V1,V2,V3,V4,V5,V6):-pp(V0,compl,V1,V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p48_c2_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p48_c2_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c2_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: pp(V0,compl,V1,V2,V3,V4,V5,V6) => direct_call(p153) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p153 (v0) ((`Atom "compl" : plTerm)) (v1) (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:variable/6

   %% clause 0:  variable(V0,V1,V2,V3,V4,x(gap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),V10)):- @(that,V2,V3,V4,V10),trace1(V8,V9).
   %% clause 1:  variable(V0,V1,V2,V3,V4,x(gap,nonterminal,np(V5,V6,V7,V8,V9,V10,V11),V12)):-wh(V1,V0,V5,V6,V7,V2,V3,V4,V12),trace1(V10,V11).
   %% clause 2:  variable(V0,V1,V2,V3,V4,x(gap,nonterminal,pp(pp(V6,V5),compl,V7,V8),V9)):-prep(V6,V2,V12,V4,V13),wh(V1,V0,V5,V11,V10,V12,V3,V13,V9),trace1(V7,V8),compl_case(V10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p92 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p92_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p92_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p92_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  variable(V0,V1,V2,V3,V4,x(gap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),V10)):- @(that,V2,V3,V4,V10),trace1(V8,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p92_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p92_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(gap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),V10) *)
  let st, v5, v6, v7, v8, v9, v10 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x111 = xs.(0) in let x112 = xs.(1) in let x113 = xs.(2) in let v10 = xs.(3) in
        match Jit.match_atomic x111 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x112 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8, v9 = match pl_deref x113 with
          | `CompoundN ("np", xs) when Array.length xs = 7 ->
              (let x114 = xs.(0) in let x119 = xs.(1) in let v5 = xs.(2) in let v6 = xs.(3) in let v7 = xs.(4) in let v8 = xs.(5) in let v9 = xs.(6) in
              let st = match pl_deref x114 with
                | `CompoundN ("np", xs) when Array.length xs = 3 ->
                    (let x115 = xs.(0) in let x116 = xs.(1) in let x118 = xs.(2) in
                    match Jit.unify_sync v0 x115 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x116 with
                      | `Compound1 ("wh", x117) ->
                          (match Jit.unify_sync v1 x117 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "wh" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x118 Jit.nil with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "np" 3 in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.unify_sync v0 x119 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v6, v7, v8, v9))
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm), v5, v6, v7, v8, v9)
          | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6, v7, v8, v9, v10))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm); v10 |]) :> plTerm), v5, v6, v7, v8, v9, v10)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p92_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p92_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p92_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm); v10 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p92_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p92_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  (* jit: @(that,V2,V3,V4,V10) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "that" : plTerm)) (v2) (v3) (v4) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V8,V9) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  variable(V0,V1,V2,V3,V4,x(gap,nonterminal,np(V5,V6,V7,V8,V9,V10,V11),V12)):-wh(V1,V0,V5,V6,V7,V2,V3,V4,V12),trace1(V10,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p92_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p92_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(gap,nonterminal,np(V5,V6,V7,V8,V9,V10,V11),V12) *)
  let st, v5, v6, v7, v8, v9, v10, v11, v12 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x120 = xs.(0) in let x121 = xs.(1) in let x122 = xs.(2) in let v12 = xs.(3) in
        match Jit.match_atomic x120 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x121 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8, v9, v10, v11 = match pl_deref x122 with
          | `CompoundN ("np", xs) when Array.length xs = 7 ->
              let v5 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in let v9 = xs.(4) in let v10 = xs.(5) in let v11 = xs.(6) in
              (Ok, v5, v6, v7, v8, v9, v10, v11)
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np" [| v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); (Ok, v5, v6, v7, v8, v9, v10, v11)
          | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6, v7, v8, v9, v10, v11, v12))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); v12 |]) :> plTerm); (Ok, v5, v6, v7, v8, v9, v10, v11, v12)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p92_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p92_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p92_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); v12 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p92_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p92_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 (ctx:pl_context) cc alt =
  (* jit: wh(V1,V0,V5,V6,V7,V2,V3,V4,V12) => direct_call(p101) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p101 (v1) (v0) (v5) (v6) (v7) (v2) (v3) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V10,V11) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v10) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  variable(V0,V1,V2,V3,V4,x(gap,nonterminal,pp(pp(V6,V5),compl,V7,V8),V9)):-prep(V6,V2,V12,V4,V13),wh(V1,V0,V5,V11,V10,V12,V3,V13,V9),trace1(V7,V8),compl_case(V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p92_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p92_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(gap,nonterminal,pp(pp(V6,V5),compl,V7,V8),V9) *)
  let st, v6, v5, v7, v8, v9 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x123 = xs.(0) in let x124 = xs.(1) in let x125 = xs.(2) in let v9 = xs.(3) in
        match Jit.match_atomic x123 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x124 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v6, v5, v7, v8 = match pl_deref x125 with
          | `CompoundN ("pp", xs) when Array.length xs = 4 ->
              (let x126 = xs.(0) in let x127 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in
              let st, v6, v5 = match pl_deref x126 with
                | `Compound2 ("pp", v6, v5) ->
                    (Ok, v6, v5)
                | `V _ as v ->
                    let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| v6; v5 |]) :> plTerm); (Ok, v6, v5)
                | t -> (Jit.compound_mismatch t "pp" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x127 (`Atom "compl" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v6, v5, v7, v8))
          | `V _ as v ->
              let v6 = plFreshVar () and v5 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| ((pl_callable "pp" [| v6; v5 |]) :> plTerm); (`Atom "compl" : plTerm); v7; v8 |]) :> plTerm); (Ok, v6, v5, v7, v8)
          | t -> (Jit.compound_mismatch t "pp" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v5, v7, v8, v9))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "pp" [| ((pl_callable "pp" [| v6; v5 |]) :> plTerm); (`Atom "compl" : plTerm); v7; v8 |]) :> plTerm); v9 |]) :> plTerm); (Ok, v6, v5, v7, v8, v9)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p92_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p92_c2_body v0 v1 v2 v3 v4 v6 v5 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p92_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "pp" [| ((pl_callable "pp" [| v6; v5 |]) :> plTerm); (`Atom "compl" : plTerm); v7; v8 |]) :> plTerm); v9 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p92_c2_body v0 v1 v2 v3 v4 v6 v5 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p92_c2_body v0 v1 v2 v3 v4 v6 v5 v7 v8 v9 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: prep(V6,V2,V12,V4,V13) => direct_call(p94) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p94 (v6) (v2) (v12) (v4) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: wh(V1,V0,V5,V11,V10,V12,V3,V13,V9) => direct_call(p101) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p101 (v1) (v0) (v5) (v11) (v10) (v12) (v3) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V7,V8) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: compl_case(V10) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:wh/9

   %% clause 0:  wh(V0,V1,np(V1,wh(V0),[]),V1,V2,V3,V4,V5,V6):-rel_pron(V7,V3,V4,V5,V6),role(V7,decl,V2).
   %% clause 1:  wh(V0,V1,np(V2,V3,[pp(V5,V4)]),V2,V6,V7,V8,V9,V10):-np_head0(V3,V2,V17+common,V7,V15,V9,V16),prep(V5,V15,V13,V16,V14),wh(V0,V1,V4,V11,V12,V13,V8,V14,V10).
   %% clause 2:  wh(V0,V1,V2,V3,V4,V5,V6,V7,V8):-whose(V0,V1,V5,V11,V7,V12),s_all(V9),np(V2,V3,V4,def,subj,V9,V10,V11,V6,V12,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p101 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p101_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p101_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p101_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)

(* clause 0:  wh(V0,V1,np(V1,wh(V0),[]),V1,V2,V3,V4,V5,V6):-rel_pron(V7,V3,V4,V5,V6),role(V7,decl,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p101_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p101_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: np(V1,wh(V0),[]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("np", xs) when Array.length xs = 3 ->
        (let x136 = xs.(0) in let x137 = xs.(1) in let x139 = xs.(2) in
        match Jit.unify_sync v1 x136 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x137 with
          | `Compound1 ("wh", x138) ->
              (match Jit.unify_sync v0 x138 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "wh" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x139 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v1; ((pl_callable "wh" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "np" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p101_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p101_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p101_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p101_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "np" [| v1; ((pl_callable "wh" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p101_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p101_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: rel_pron(V7,V3,V4,V5,V6) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v7) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: role(V7,decl,V2) => direct_call(p78) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p78 (v7) ((`Atom "decl" : plTerm)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  wh(V0,V1,np(V2,V3,[pp(V5,V4)]),V2,V6,V7,V8,V9,V10):-np_head0(V3,V2,V17+common,V7,V15,V9,V16),prep(V5,V15,V13,V16,V14),wh(V0,V1,V4,V11,V12,V13,V8,V14,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p101_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p101_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: np(V2,V3,[pp(V5,V4)]) *)
  let st, v2, v3, v5, v4 = match pl_deref a2 with
    | `CompoundN ("np", xs) when Array.length xs = 3 ->
        (let v2 = xs.(0) in let v3 = xs.(1) in let x140 = xs.(2) in
        let st, v5, v4 = match pl_deref x140 with
          | #is_CONS as c ->
              (let h141 = head_of_CONS c and t142 = tail_of_CONS c in
              let st, v5, v4 = match pl_deref h141 with
                | `Compound2 ("pp", v5, v4) ->
                    (Ok, v5, v4)
                | `V _ as v ->
                    let v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| v5; v4 |]) :> plTerm); (Ok, v5, v4)
                | t -> (Jit.compound_mismatch t "pp" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic t142 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v4))
          | `V _ as v ->
              let v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "pp" [| v5; v4 |]) :> plTerm) Jit.nil); (Ok, v5, v4)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v3, v5, v4))
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np" [| v2; v3; (Jit.cons ((pl_callable "pp" [| v5; v4 |]) :> plTerm) Jit.nil) |]) :> plTerm); (Ok, v2, v3, v5, v4)
    | t -> (Jit.compound_mismatch t "np" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p101_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p101_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 5: V6 *)
  let v6 = a4 in
  (* arg 6: V7 *)
  let v7 = a5 in
  (* arg 7: V8 *)
  let v8 = a6 in
  (* arg 8: V9 *)
  let v9 = a7 in
  (* arg 9: V10 *)
  let v10 = a8 in
  p101_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p101_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "np" [| v2; v3; (Jit.cons ((pl_callable "pp" [| v5; v4 |]) :> plTerm) Jit.nil) |]) :> plTerm) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v6 (fun alt -> Jit.unify a5 v7 (fun alt -> Jit.unify a6 v8 (fun alt -> Jit.unify a7 v9 (fun alt -> Jit.unify a8 v10 (fun alt -> flush_wakeups (fun alt -> p101_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p101_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v11 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in 
  (* jit: np_head0(V3,V2,V17+common,V7,V15,V9,V16) => direct_call(p155) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p155 (v3) (v2) (((pl_callable "+" [| v17; (`Atom "common" : plTerm) |]) :> plTerm)) (v7) (v15) (v9) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: prep(V5,V15,V13,V16,V14) => direct_call(p94) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p94 (v5) (v15) (v13) (v16) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: wh(V0,V1,V4,V11,V12,V13,V8,V14,V10) => direct_call(p101) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p101 (v0) (v1) (v4) (v11) (v12) (v13) (v8) (v14) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  wh(V0,V1,V2,V3,V4,V5,V6,V7,V8):-whose(V0,V1,V5,V11,V7,V12),s_all(V9),np(V2,V3,V4,def,subj,V9,V10,V11,V6,V12,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p101_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p101_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p101_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p101_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p101_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p101_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
  (* jit: whose(V0,V1,V5,V11,V7,V12) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v1) (v5) (v11) (v7) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s_all(V9) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V2,V3,V4,def,subj,V9,V10,V11,V6,V12,V8) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v3) (v4) ((`Atom "def" : plTerm)) ((`Atom "subj" : plTerm)) (v9) (v10) (v11) (v6) (v12) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:rel_rest/10

   %% clause 0:  rel_rest(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-conj(V1,V10,V2,V11,V3,V6,V12,V8,V13),rel_conj(V0,V10,V11,V5,V12,V7,V13,V9).
   %% clause 1:  rel_rest(V0,V1,V2,V2,V3,V3,V4,V4,V5,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p74 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p74_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p74_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)

(* clause 0:  rel_rest(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-conj(V1,V10,V2,V11,V3,V6,V12,V8,V13),rel_conj(V0,V10,V11,V5,V12,V7,V13,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p74_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p74_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p74_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p74_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> flush_wakeups (fun alt -> p74_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p74_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (* jit: conj(V1,V10,V2,V11,V3,V6,V12,V8,V13) => direct_call(p147) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p147 (v1) (v10) (v2) (v11) (v3) (v6) (v12) (v8) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rel_conj(V0,V10,V11,V5,V12,V7,V13,V9) => direct_call(p148) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p148 (v0) (v10) (v11) (v5) (v12) (v7) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  rel_rest(V0,V1,V2,V2,V3,V3,V4,V4,V5,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p74_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p74_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p74_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p74_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p74_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V5 *)
  match Jit.unify_sync v5 a9 with
  | Fail -> plFail alt | Slow -> p74_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  p74_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p74_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v5 (fun alt -> flush_wakeups (fun alt -> p74_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p74_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  cc alt

(* ==========================================================================
   user:reduced_relative/8

   %% clause 0:  reduced_relative(V0,V1,V2,V3,V4,V5,V6,V7):-is_pred(V2),reduced_rel_conj(V0,V8,V1,V3,V4,V5,V6,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p93 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p93_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  reduced_relative(V0,V1,V2,V3,V4,V5,V6,V7):-is_pred(V2),reduced_rel_conj(V0,V8,V1,V3,V4,V5,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p93_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p93_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p93_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p93_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p93_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p93_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: is_pred(V2) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: reduced_rel_conj(V0,V8,V1,V3,V4,V5,V6,V7) => direct_call(p73) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p73 (v0) (v8) (v1) (v3) (v4) (v5) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:reduced_rel_conj/8

   %% clause 0:  reduced_rel_conj(V0,V1,V2,V3,V4,V5,V6,V7):-reduced_rel(V0,V8,V9,V4,V10,V6,V11),reduced_rel_rest(V0,V1,V8,V2,V9,V3,V10,V5,V11,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p73 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p73_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  reduced_rel_conj(V0,V1,V2,V3,V4,V5,V6,V7):-reduced_rel(V0,V8,V9,V4,V10,V6,V11),reduced_rel_rest(V0,V1,V8,V2,V9,V3,V10,V5,V11,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p73_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p73_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p73_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p73_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p73_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p73_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: reduced_rel(V0,V8,V9,V4,V10,V6,V11) => direct_call(p67) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v0) (v8) (v9) (v4) (v10) (v6) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: reduced_rel_rest(V0,V1,V8,V2,V9,V3,V10,V5,V11,V7) => direct_call(p88) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p88 (v0) (v1) (v8) (v2) (v9) (v3) (v10) (v5) (v11) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:reduced_rel/7

   %% clause 0:  reduced_rel(V0,reduced_rel(V2,V1),V3,V4,V5,V6,V7):-myopen(V4,V14,V6,V15),reduced_wh(V0,V2,V14,V12,V15,V13),s(V1,V10,V12,V8,V13,V9),trace1(V11),minus(V10,V11,V3),close(V8,V5,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p67 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p67_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt

(* clause 0:  reduced_rel(V0,reduced_rel(V2,V1),V3,V4,V5,V6,V7):-myopen(V4,V14,V6,V15),reduced_wh(V0,V2,V14,V12,V15,V13),s(V1,V10,V12,V8,V13,V9),trace1(V11),minus(V10,V11,V3),close(V8,V5,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: reduced_rel(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("reduced_rel", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reduced_rel" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "reduced_rel" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p67_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  p67_c0_body v0 v2 v1 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "reduced_rel" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> flush_wakeups (fun alt -> p67_c0_body v0 v2 v1 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p67_c0_body v0 v2 v1 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in 
  (* jit: myopen(V4,V14,V6,V15) => direct_call(p58) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v4) (v14) (v6) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: reduced_wh(V0,V2,V14,V12,V15,V13) => direct_call(p111) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p111 (v0) (v2) (v14) (v12) (v15) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s(V1,V10,V12,V8,V13,V9) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v1) (v10) (v12) (v8) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V11) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: minus(V10,V11,V3) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v10) (v11) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: close(V8,V5,V9,V7) => direct_call(p57) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v8) (v5) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:reduced_wh/6

   %% clause 0:  reduced_wh(V0,V1,V2,V3,V4,x(nogap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),x(nogap,nonterminal,verb_form(be,pres+fin,V0,main),x(nogap,nonterminal,neg(V11,V10),x(nogap,nonterminal,predicate(V10,V12,V13),V14))))):-neg(V17,V10,V2,V15,V4,V16),predicate(V10,V12,V13,V15,V3,V16,V14),trace1(V8,V9),subj_case(V5).
   %% clause 1:  reduced_wh(V0,V1,V2,V3,V4,x(nogap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),x(nogap,nonterminal,verb(V10,V11,V12,V13),V14))):-participle(V10,V12,V13,V2,V3,V4,V14),trace1(V8,V9),subj_case(V5).
   %% clause 2:  reduced_wh(V0,V1,V2,V3,V4,x(nogap,nonterminal,np(V5,V6,V7,V8,V9,V10,V11),x(gap,nonterminal,np(np(V0,wh(V1),[]),V0,V12,V13,V14,V15,V16),V17))):-s_all(V19),subj_case(V7),verb_case(V12),np(V5,V6,V18,V8,subj,V19,V20,V2,V3,V4,V17),trace1(V10,V11),trace1(V15,V16).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p111 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p111_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p111_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p111_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  reduced_wh(V0,V1,V2,V3,V4,x(nogap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),x(nogap,nonterminal,verb_form(be,pres+fin,V0,main),x(nogap,nonterminal,neg(V11,V10),x(nogap,nonterminal,predicate(V10,V12,V13),V14))))):-neg(V17,V10,V2,V15,V4,V16),predicate(V10,V12,V13,V15,V3,V16,V14),trace1(V8,V9),subj_case(V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p111_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p111_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(nogap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),x(nogap,nonterminal,verb_form(be,pres+fin,V0,main),x(nogap,nonterminal,neg(V11,V10),x(nogap,nonterminal,predicate(V10,V12,V13),V14)))) *)
  let st, v5, v6, v7, v8, v9, v11, v10, v12, v13, v14 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x153 = xs.(0) in let x154 = xs.(1) in let x155 = xs.(2) in let x162 = xs.(3) in
        match Jit.match_atomic x153 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x154 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8, v9 = match pl_deref x155 with
          | `CompoundN ("np", xs) when Array.length xs = 7 ->
              (let x156 = xs.(0) in let x161 = xs.(1) in let v5 = xs.(2) in let v6 = xs.(3) in let v7 = xs.(4) in let v8 = xs.(5) in let v9 = xs.(6) in
              let st = match pl_deref x156 with
                | `CompoundN ("np", xs) when Array.length xs = 3 ->
                    (let x157 = xs.(0) in let x158 = xs.(1) in let x160 = xs.(2) in
                    match Jit.unify_sync v0 x157 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x158 with
                      | `Compound1 ("wh", x159) ->
                          (match Jit.unify_sync v1 x159 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "wh" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x160 Jit.nil with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "np" 3 in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.unify_sync v0 x161 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v6, v7, v8, v9))
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm), v5, v6, v7, v8, v9)
          | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v11, v10, v12, v13, v14 = match pl_deref x162 with
          | `CompoundN ("x", xs) when Array.length xs = 4 ->
              (let x163 = xs.(0) in let x164 = xs.(1) in let x165 = xs.(2) in let x170 = xs.(3) in
              match Jit.match_atomic x163 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x164 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st = match pl_deref x165 with
                | `CompoundN ("verb_form", xs) when Array.length xs = 4 ->
                    (let x166 = xs.(0) in let x167 = xs.(1) in let x168 = xs.(2) in let x169 = xs.(3) in
                    match Jit.match_atomic x166 (`Atom "be" : plTerm) with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_ground x167 k4 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x168 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x169 (`Atom "main" : plTerm) with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "verb_form" [| (`Atom "be" : plTerm); k4; v0; (`Atom "main" : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "verb_form" 4 in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v11, v10, v12, v13, v14 = match pl_deref x170 with
                | `CompoundN ("x", xs) when Array.length xs = 4 ->
                    (let x171 = xs.(0) in let x172 = xs.(1) in let x173 = xs.(2) in let x174 = xs.(3) in
                    match Jit.match_atomic x171 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    match Jit.match_atomic x172 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v11, v10 = match pl_deref x173 with
                      | `Compound2 ("neg", v11, v10) ->
                          (Ok, v11, v10)
                      | `V _ as v ->
                          let v11 = plFreshVar () and v10 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "neg" [| v11; v10 |]) :> plTerm); (Ok, v11, v10)
                      | t -> (Jit.compound_mismatch t "neg" 2, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v12, v13, v14 = match pl_deref x174 with
                      | `CompoundN ("x", xs) when Array.length xs = 4 ->
                          (let x175 = xs.(0) in let x176 = xs.(1) in let x177 = xs.(2) in let v14 = xs.(3) in
                          match Jit.match_atomic x175 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          match Jit.match_atomic x176 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          let st, v12, v13 = match pl_deref x177 with
                            | `CompoundN ("predicate", xs) when Array.length xs = 3 ->
                                (let x178 = xs.(0) in let v12 = xs.(1) in let v13 = xs.(2) in
                                match Jit.unify_sync v10 x178 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                                (Ok, v12, v13))
                            | `V _ as v ->
                                let v12 = plFreshVar () and v13 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "predicate" [| v10; v12; v13 |]) :> plTerm), v12, v13)
                            | t -> (Jit.compound_mismatch t "predicate" 3, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v12, v13, v14))
                      | `V _ as v ->
                          let v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| v10; v12; v13 |]) :> plTerm); v14 |]) :> plTerm), v12, v13, v14)
                      | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v11, v10, v12, v13, v14))
                | `V _ as v ->
                    let v11 = plFreshVar () and v10 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v11; v10 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| v10; v12; v13 |]) :> plTerm); v14 |]) :> plTerm) |]) :> plTerm); (Ok, v11, v10, v12, v13, v14)
                | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v11, v10, v12, v13, v14))
          | `V _ as v ->
              let v11 = plFreshVar () and v10 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| (`Atom "be" : plTerm); k4; v0; (`Atom "main" : plTerm) |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v11; v10 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| v10; v12; v13 |]) :> plTerm); v14 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v11, v10, v12, v13, v14)
          | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6, v7, v8, v9, v11, v10, v12, v13, v14))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v11 = plFreshVar () and v10 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| (`Atom "be" : plTerm); k4; v0; (`Atom "main" : plTerm) |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v11; v10 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| v10; v12; v13 |]) :> plTerm); v14 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v5, v6, v7, v8, v9, v11, v10, v12, v13, v14)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p111_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p111_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v11 v10 v12 v13 v14 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p111_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| (`Atom "be" : plTerm); k4; v0; (`Atom "main" : plTerm) |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v11; v10 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| v10; v12; v13 |]) :> plTerm); v14 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p111_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v11 v10 v12 v13 v14 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p111_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v11 v10 v12 v13 v14 (ctx:pl_context) cc alt =
  let v16 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in 
  (* jit: neg(V17,V10,V2,V15,V4,V16) => direct_call(p106) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p106 (v17) (v10) (v2) (v15) (v4) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: predicate(V10,V12,V13,V15,V3,V16,V14) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v10) (v12) (v13) (v15) (v3) (v16) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V8,V9) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subj_case(V5) => direct_call(p151) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p151 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  reduced_wh(V0,V1,V2,V3,V4,x(nogap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),x(nogap,nonterminal,verb(V10,V11,V12,V13),V14))):-participle(V10,V12,V13,V2,V3,V4,V14),trace1(V8,V9),subj_case(V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p111_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p111_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(nogap,nonterminal,np(np(V0,wh(V1),[]),V0,V5,V6,V7,V8,V9),x(nogap,nonterminal,verb(V10,V11,V12,V13),V14)) *)
  let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x179 = xs.(0) in let x180 = xs.(1) in let x181 = xs.(2) in let x188 = xs.(3) in
        match Jit.match_atomic x179 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x180 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8, v9 = match pl_deref x181 with
          | `CompoundN ("np", xs) when Array.length xs = 7 ->
              (let x182 = xs.(0) in let x187 = xs.(1) in let v5 = xs.(2) in let v6 = xs.(3) in let v7 = xs.(4) in let v8 = xs.(5) in let v9 = xs.(6) in
              let st = match pl_deref x182 with
                | `CompoundN ("np", xs) when Array.length xs = 3 ->
                    (let x183 = xs.(0) in let x184 = xs.(1) in let x186 = xs.(2) in
                    match Jit.unify_sync v0 x183 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x184 with
                      | `Compound1 ("wh", x185) ->
                          (match Jit.unify_sync v1 x185 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "wh" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x186 Jit.nil with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "np" 3 in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.unify_sync v0 x187 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v6, v7, v8, v9))
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm), v5, v6, v7, v8, v9)
          | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v10, v11, v12, v13, v14 = match pl_deref x188 with
          | `CompoundN ("x", xs) when Array.length xs = 4 ->
              (let x189 = xs.(0) in let x190 = xs.(1) in let x191 = xs.(2) in let v14 = xs.(3) in
              match Jit.match_atomic x189 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x190 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v10, v11, v12, v13 = match pl_deref x191 with
                | `CompoundN ("verb", xs) when Array.length xs = 4 ->
                    let v10 = xs.(0) in let v11 = xs.(1) in let v12 = xs.(2) in let v13 = xs.(3) in
                    (Ok, v10, v11, v12, v13)
                | `V _ as v ->
                    let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "verb" [| v10; v11; v12; v13 |]) :> plTerm); (Ok, v10, v11, v12, v13)
                | t -> (Jit.compound_mismatch t "verb" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v10, v11, v12, v13, v14))
          | `V _ as v ->
              let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb" [| v10; v11; v12; v13 |]) :> plTerm); v14 |]) :> plTerm); (Ok, v10, v11, v12, v13, v14)
          | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb" [| v10; v11; v12; v13 |]) :> plTerm); v14 |]) :> plTerm) |]) :> plTerm), v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p111_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p111_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p111_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v5; v6; v7; v8; v9 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb" [| v10; v11; v12; v13 |]) :> plTerm); v14 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p111_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p111_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 (ctx:pl_context) cc alt =
  (* jit: participle(V10,V12,V13,V2,V3,V4,V14) => direct_call(p121) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p121 (v10) (v12) (v13) (v2) (v3) (v4) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V8,V9) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subj_case(V5) => direct_call(p151) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p151 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  reduced_wh(V0,V1,V2,V3,V4,x(nogap,nonterminal,np(V5,V6,V7,V8,V9,V10,V11),x(gap,nonterminal,np(np(V0,wh(V1),[]),V0,V12,V13,V14,V15,V16),V17))):-s_all(V19),subj_case(V7),verb_case(V12),np(V5,V6,V18,V8,subj,V19,V20,V2,V3,V4,V17),trace1(V10,V11),trace1(V15,V16). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p111_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p111_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(nogap,nonterminal,np(V5,V6,V7,V8,V9,V10,V11),x(gap,nonterminal,np(np(V0,wh(V1),[]),V0,V12,V13,V14,V15,V16),V17)) *)
  let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x192 = xs.(0) in let x193 = xs.(1) in let x194 = xs.(2) in let x195 = xs.(3) in
        match Jit.match_atomic x192 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x193 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8, v9, v10, v11 = match pl_deref x194 with
          | `CompoundN ("np", xs) when Array.length xs = 7 ->
              let v5 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in let v9 = xs.(4) in let v10 = xs.(5) in let v11 = xs.(6) in
              (Ok, v5, v6, v7, v8, v9, v10, v11)
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "np" [| v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); (Ok, v5, v6, v7, v8, v9, v10, v11)
          | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v12, v13, v14, v15, v16, v17 = match pl_deref x195 with
          | `CompoundN ("x", xs) when Array.length xs = 4 ->
              (let x196 = xs.(0) in let x197 = xs.(1) in let x198 = xs.(2) in let v17 = xs.(3) in
              match Jit.match_atomic x196 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x197 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v12, v13, v14, v15, v16 = match pl_deref x198 with
                | `CompoundN ("np", xs) when Array.length xs = 7 ->
                    (let x199 = xs.(0) in let x204 = xs.(1) in let v12 = xs.(2) in let v13 = xs.(3) in let v14 = xs.(4) in let v15 = xs.(5) in let v16 = xs.(6) in
                    let st = match pl_deref x199 with
                      | `CompoundN ("np", xs) when Array.length xs = 3 ->
                          (let x200 = xs.(0) in let x201 = xs.(1) in let x203 = xs.(2) in
                          match Jit.unify_sync v0 x200 with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x201 with
                            | `Compound1 ("wh", x202) ->
                                (match Jit.unify_sync v1 x202 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v1 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "wh" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x203 Jit.nil with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "np" 3 in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    match Jit.unify_sync v0 x204 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v12, v13, v14, v15, v16))
                | `V _ as v ->
                    let v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v12; v13; v14; v15; v16 |]) :> plTerm), v12, v13, v14, v15, v16)
                | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v12, v13, v14, v15, v16, v17))
          | `V _ as v ->
              let v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v12; v13; v14; v15; v16 |]) :> plTerm); v17 |]) :> plTerm), v12, v13, v14, v15, v16, v17)
          | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v12; v13; v14; v15; v16 |]) :> plTerm); v17 |]) :> plTerm) |]) :> plTerm), v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p111_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p111_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p111_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| ((pl_callable "np" [| v0; ((pl_callable "wh" [| v1 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; v12; v13; v14; v15; v16 |]) :> plTerm); v17 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p111_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p111_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 (ctx:pl_context) cc alt =
  let v20 = plFreshVar () in let v18 = plFreshVar () in let v19 = plFreshVar () in 
  (* jit: s_all(V19) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v19) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subj_case(V7) => direct_call(p151) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p151 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_case(V12) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V5,V6,V18,V8,subj,V19,V20,V2,V3,V4,V17) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v5) (v6) (v18) (v8) ((`Atom "subj" : plTerm)) (v19) (v20) (v2) (v3) (v4) (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V10,V11) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v10) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V15,V16) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v15) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:reduced_rel_rest/10

   %% clause 0:  reduced_rel_rest(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-conj(V1,V10,V2,V11,V3,V6,V12,V8,V13),reduced_rel_conj(V0,V10,V11,V5,V12,V7,V13,V9).
   %% clause 1:  reduced_rel_rest(V0,V1,V2,V2,V3,V3,V4,V4,V5,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p88 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p88_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p88_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)

(* clause 0:  reduced_rel_rest(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-conj(V1,V10,V2,V11,V3,V6,V12,V8,V13),reduced_rel_conj(V0,V10,V11,V5,V12,V7,V13,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p88_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p88_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p88_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p88_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> flush_wakeups (fun alt -> p88_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p88_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (* jit: conj(V1,V10,V2,V11,V3,V6,V12,V8,V13) => direct_call(p147) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p147 (v1) (v10) (v2) (v11) (v3) (v6) (v12) (v8) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: reduced_rel_conj(V0,V10,V11,V5,V12,V7,V13,V9) => direct_call(p73) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p73 (v0) (v10) (v11) (v5) (v12) (v7) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  reduced_rel_rest(V0,V1,V2,V2,V3,V3,V4,V4,V5,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p88_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p88_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p88_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p88_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p88_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V5 *)
  match Jit.unify_sync v5 a9 with
  | Fail -> plFail alt | Slow -> p88_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  p88_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p88_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v5 (fun alt -> flush_wakeups (fun alt -> p88_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p88_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:subj_question/1

   %% clause 0:  subj_question(subj).
   %% clause 1:  subj_question(undef).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p8_c0 a0 ctx cc (plPushAlt (fun alt -> p8_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "subj" -> p8_c0 a0 ctx cc alt | "undef" -> p8_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subj_question(subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: subj *)
  match Jit.match_atomic a0 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 ctx cc alt | Ok ->
  p8_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  subj_question(undef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: undef *)
  match Jit.match_atomic a0 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 ctx cc alt | Ok ->
  p8_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "undef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:input_string/1

   %% clause 0:  input_string([what,rivers,are,there,?]).
   %% clause 1:  input_string([does,afghanistan,border,china,?]).
   %% clause 2:  input_string([what,is,the,capital,of,upper_volta,?]).
   %% clause 3:  input_string([where,is,the,largest,country,?]).
   %% clause 4:  input_string([which,country,@,s,capital,is,london,?]).
   %% clause 5:  input_string([which,countries,are,european,?]).
   %% clause 6:  input_string([how,large,is,the,smallest,american,country,?]).
   %% clause 7:  input_string([what,is,the,ocean,that,borders,african,countries,and,that,borders,asian,countries,?]).
   %% clause 8:  input_string([what,are,the,capitals,of,the,countries,bordering,the,baltic,?]).
   %% clause 9:  input_string([which,countries,are,bordered,by,two,seas,?]).
   %% clause 10:  input_string([how,many,countries,does,the,danube,flow,through,?]).
   %% clause 11:  input_string([what,is,the,total,area,of,countries,south,of,the,equator,and,not,in,australasia,?]).
   %% clause 12:  input_string([what,is,the,average,area,of,the,countries,in,each,continent,?]).
   %% clause 13:  input_string([is,there,more,than,one,country,in,each,continent,?]).
   %% clause 14:  input_string([is,there,some,ocean,that,does,not,border,any,country,?]).
   %% clause 15:  input_string([what,are,the,countries,from,which,a,river,flows,into,the,black_sea,?]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p21_c0 a0 ctx cc (plPushAlt (fun alt -> p21_c1 a0 ctx cc (plPushAlt (fun alt -> p21_c2 a0 ctx cc (plPushAlt (fun alt -> p21_c3 a0 ctx cc (plPushAlt (fun alt -> p21_c4 a0 ctx cc (plPushAlt (fun alt -> p21_c5 a0 ctx cc (plPushAlt (fun alt -> p21_c6 a0 ctx cc (plPushAlt (fun alt -> p21_c7 a0 ctx cc (plPushAlt (fun alt -> p21_c8 a0 ctx cc (plPushAlt (fun alt -> p21_c9 a0 ctx cc (plPushAlt (fun alt -> p21_c10 a0 ctx cc (plPushAlt (fun alt -> p21_c11 a0 ctx cc (plPushAlt (fun alt -> p21_c12 a0 ctx cc (plPushAlt (fun alt -> p21_c13 a0 ctx cc (plPushAlt (fun alt -> p21_c14 a0 ctx cc (plPushAlt (fun alt -> p21_c15 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_CONS -> p21_c0 a0 ctx cc (plPushAlt (fun alt -> p21_c1 a0 ctx cc (plPushAlt (fun alt -> p21_c2 a0 ctx cc (plPushAlt (fun alt -> p21_c3 a0 ctx cc (plPushAlt (fun alt -> p21_c4 a0 ctx cc (plPushAlt (fun alt -> p21_c5 a0 ctx cc (plPushAlt (fun alt -> p21_c6 a0 ctx cc (plPushAlt (fun alt -> p21_c7 a0 ctx cc (plPushAlt (fun alt -> p21_c8 a0 ctx cc (plPushAlt (fun alt -> p21_c9 a0 ctx cc (plPushAlt (fun alt -> p21_c10 a0 ctx cc (plPushAlt (fun alt -> p21_c11 a0 ctx cc (plPushAlt (fun alt -> p21_c12 a0 ctx cc (plPushAlt (fun alt -> p21_c13 a0 ctx cc (plPushAlt (fun alt -> p21_c14 a0 ctx cc (plPushAlt (fun alt -> p21_c15 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | _ -> plFail alt

(* clause 0:  input_string([what,rivers,are,there,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,rivers,are,there,?] *)
  match Jit.match_ground a0 k36 with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 ctx cc alt | Ok ->
  p21_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k36 (fun alt -> flush_wakeups (fun alt -> p21_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  input_string([does,afghanistan,border,china,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: [does,afghanistan,border,china,?] *)
  match Jit.match_ground a0 k37 with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 ctx cc alt | Ok ->
  p21_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k37 (fun alt -> flush_wakeups (fun alt -> p21_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  input_string([what,is,the,capital,of,upper_volta,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,is,the,capital,of,upper_volta,?] *)
  match Jit.match_ground a0 k38 with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 ctx cc alt | Ok ->
  p21_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k38 (fun alt -> flush_wakeups (fun alt -> p21_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  input_string([where,is,the,largest,country,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: [where,is,the,largest,country,?] *)
  match Jit.match_ground a0 k39 with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 ctx cc alt | Ok ->
  p21_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k39 (fun alt -> flush_wakeups (fun alt -> p21_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  input_string([which,country,@,s,capital,is,london,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: [which,country,@,s,capital,is,london,?] *)
  match Jit.match_ground a0 k40 with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 ctx cc alt | Ok ->
  p21_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k40 (fun alt -> flush_wakeups (fun alt -> p21_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  input_string([which,countries,are,european,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: [which,countries,are,european,?] *)
  match Jit.match_ground a0 k41 with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 ctx cc alt | Ok ->
  p21_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k41 (fun alt -> flush_wakeups (fun alt -> p21_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  input_string([how,large,is,the,smallest,american,country,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: [how,large,is,the,smallest,american,country,?] *)
  match Jit.match_ground a0 k42 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 ctx cc alt | Ok ->
  p21_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k42 (fun alt -> flush_wakeups (fun alt -> p21_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  input_string([what,is,the,ocean,that,borders,african,countries,and,that,borders,asian,countries,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,is,the,ocean,that,borders,african,countries,and,that,borders,asian,countries,?] *)
  match Jit.match_ground a0 k43 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 ctx cc alt | Ok ->
  p21_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k43 (fun alt -> flush_wakeups (fun alt -> p21_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  input_string([what,are,the,capitals,of,the,countries,bordering,the,baltic,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,are,the,capitals,of,the,countries,bordering,the,baltic,?] *)
  match Jit.match_ground a0 k44 with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 ctx cc alt | Ok ->
  p21_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k44 (fun alt -> flush_wakeups (fun alt -> p21_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  input_string([which,countries,are,bordered,by,two,seas,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: [which,countries,are,bordered,by,two,seas,?] *)
  match Jit.match_ground a0 k45 with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 ctx cc alt | Ok ->
  p21_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k45 (fun alt -> flush_wakeups (fun alt -> p21_c9_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  input_string([how,many,countries,does,the,danube,flow,through,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c10 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c10_slow a0 ctx cc alt | [] ->
  (* arg 1: [how,many,countries,does,the,danube,flow,through,?] *)
  match Jit.match_ground a0 k46 with
  | Fail -> plFail alt | Slow -> p21_c10_slow a0 ctx cc alt | Ok ->
  p21_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c10_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k46 (fun alt -> flush_wakeups (fun alt -> p21_c10_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  input_string([what,is,the,total,area,of,countries,south,of,the,equator,and,not,in,australasia,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c11 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c11_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,is,the,total,area,of,countries,south,of,the,equator,and,not,in,australasia,?] *)
  match Jit.match_ground a0 k47 with
  | Fail -> plFail alt | Slow -> p21_c11_slow a0 ctx cc alt | Ok ->
  p21_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c11_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k47 (fun alt -> flush_wakeups (fun alt -> p21_c11_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  input_string([what,is,the,average,area,of,the,countries,in,each,continent,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c12_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,is,the,average,area,of,the,countries,in,each,continent,?] *)
  match Jit.match_ground a0 k48 with
  | Fail -> plFail alt | Slow -> p21_c12_slow a0 ctx cc alt | Ok ->
  p21_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c12_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k48 (fun alt -> flush_wakeups (fun alt -> p21_c12_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  input_string([is,there,more,than,one,country,in,each,continent,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c13 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c13_slow a0 ctx cc alt | [] ->
  (* arg 1: [is,there,more,than,one,country,in,each,continent,?] *)
  match Jit.match_ground a0 k49 with
  | Fail -> plFail alt | Slow -> p21_c13_slow a0 ctx cc alt | Ok ->
  p21_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c13_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k49 (fun alt -> flush_wakeups (fun alt -> p21_c13_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  input_string([is,there,some,ocean,that,does,not,border,any,country,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c14 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c14_slow a0 ctx cc alt | [] ->
  (* arg 1: [is,there,some,ocean,that,does,not,border,any,country,?] *)
  match Jit.match_ground a0 k50 with
  | Fail -> plFail alt | Slow -> p21_c14_slow a0 ctx cc alt | Ok ->
  p21_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c14_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k50 (fun alt -> flush_wakeups (fun alt -> p21_c14_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c14_body (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  input_string([what,are,the,countries,from,which,a,river,flows,into,the,black_sea,?]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c15 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c15_slow a0 ctx cc alt | [] ->
  (* arg 1: [what,are,the,countries,from,which,a,river,flows,into,the,black_sea,?] *)
  match Jit.match_ground a0 k51 with
  | Fail -> plFail alt | Slow -> p21_c15_slow a0 ctx cc alt | Ok ->
  p21_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c15_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k51 (fun alt -> flush_wakeups (fun alt -> p21_c15_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c15_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-findall(V2,chat_parser(V3,V2),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p25_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-findall(V2,chat_parser(V3,V2),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p25_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in 
  (* jit: findall(V2,chat_parser(V3,V2),V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r52 [| v2; ((pl_callable "chat_parser" [| v3; v2 |]) :> plTerm); v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:imperative_verb/4

   %% clause 0:  imperative_verb(V0,V1,V2,x(nogap,terminal,you,x(nogap,nonterminal,verb_form(V3,imp+fin,2+sin,main),V4))):-verb_form(V3,inf,V5,V6,V0,V1,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p27_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  imperative_verb(V0,V1,V2,x(nogap,terminal,you,x(nogap,nonterminal,verb_form(V3,imp+fin,2+sin,main),V4))):-verb_form(V3,inf,V5,V6,V0,V1,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: x(nogap,terminal,you,x(nogap,nonterminal,verb_form(V3,imp+fin,2+sin,main),V4)) *)
  let st, v3, v4 = match pl_deref a3 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x54 = xs.(0) in let x55 = xs.(1) in let x56 = xs.(2) in let x57 = xs.(3) in
        match Jit.match_atomic x54 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x55 (`Atom "terminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x56 (`Atom "you" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v3, v4 = match pl_deref x57 with
          | `CompoundN ("x", xs) when Array.length xs = 4 ->
              (let x58 = xs.(0) in let x59 = xs.(1) in let x60 = xs.(2) in let v4 = xs.(3) in
              match Jit.match_atomic x58 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x59 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              let st, v3 = match pl_deref x60 with
                | `CompoundN ("verb_form", xs) when Array.length xs = 4 ->
                    (let v3 = xs.(0) in let x61 = xs.(1) in let x63 = xs.(2) in let x64 = xs.(3) in
                    match Jit.match_ground x61 k62 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    match Jit.match_ground x63 k7 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    match Jit.match_atomic x64 (`Atom "main" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v3))
                | `V _ as v ->
                    let v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "verb_form" [| v3; k62; k7; (`Atom "main" : plTerm) |]) :> plTerm); (Ok, v3)
                | t -> (Jit.compound_mismatch t "verb_form" 4, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v3, v4))
          | `V _ as v ->
              let v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| v3; k62; k7; (`Atom "main" : plTerm) |]) :> plTerm); v4 |]) :> plTerm); (Ok, v3, v4)
          | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v4))
    | `V _ as v ->
        let v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "terminal" : plTerm); (`Atom "you" : plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| v3; k62; k7; (`Atom "main" : plTerm) |]) :> plTerm); v4 |]) :> plTerm) |]) :> plTerm); (Ok, v3, v4)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "terminal" : plTerm); (`Atom "you" : plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| v3; k62; k7; (`Atom "main" : plTerm) |]) :> plTerm); v4 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: verb_form(V3,inf,V5,V6,V0,V1,V2,V4) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v3) ((`Atom "inf" : plTerm)) (v5) (v6) (v0) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:opt_comma/4

   %% clause 0:  opt_comma(V0,V1,V2,V3):- @(',',V0,V1,V2,V3).
   %% clause 1:  opt_comma(V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p30_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  opt_comma(V0,V1,V2,V3):- @(',',V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p30_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p30_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(',',V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "," : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  opt_comma(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p30_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p30_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p30_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p30_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:int_art/4

   %% clause 0:  int_art(what,V0,V1,int_det(V0)).
   %% clause 1:  int_art(which,V0,V1,int_det(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p35 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p35_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "what" -> p35_c0 a0 a1 a2 a3 ctx cc alt | "which" -> p35_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  int_art(what,V0,V1,int_det(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: what *)
  match Jit.match_atomic a0 (`Atom "what" : plTerm) with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: int_det(V0) *)
  let st = match pl_deref a3 with
    | `Compound1 ("int_det", x69) ->
        (match Jit.unify_sync v0 x69 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "int_det" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "int_det" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p35_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "what" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "int_det" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p35_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  int_art(which,V0,V1,int_det(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: which *)
  match Jit.match_atomic a0 (`Atom "which" : plTerm) with
  | Fail -> plFail alt | Slow -> p35_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: int_det(V0) *)
  let st = match pl_deref a3 with
    | `Compound1 ("int_det", x70) ->
        (match Jit.unify_sync v0 x70 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "int_det" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "int_det" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p35_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p35_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "which" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "int_det" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p35_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:int_pron/2

   %% clause 0:  int_pron(what,undef).
   %% clause 1:  int_pron(which,undef).
   %% clause 2:  int_pron(who,subj).
   %% clause 3:  int_pron(whom,compl).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p36_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p36_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p36_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "what" -> p36_c0 a0 a1 ctx cc alt | "which" -> p36_c1 a0 a1 ctx cc alt | "who" -> p36_c2 a0 a1 ctx cc alt | "whom" -> p36_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  int_pron(what,undef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: what *)
  match Jit.match_atomic a0 (`Atom "what" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: undef *)
  match Jit.match_atomic a1 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c0_slow a0 a1 ctx cc alt | Ok ->
  p36_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "what" : plTerm) (fun alt -> Jit.unify a1 (`Atom "undef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p36_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  int_pron(which,undef). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: which *)
  match Jit.match_atomic a0 (`Atom "which" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: undef *)
  match Jit.match_atomic a1 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c1_slow a0 a1 ctx cc alt | Ok ->
  p36_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "which" : plTerm) (fun alt -> Jit.unify a1 (`Atom "undef" : plTerm) (fun alt -> flush_wakeups (fun alt -> p36_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  int_pron(who,subj). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: who *)
  match Jit.match_atomic a0 (`Atom "who" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: subj *)
  match Jit.match_atomic a1 (`Atom "subj" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c2_slow a0 a1 ctx cc alt | Ok ->
  p36_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "who" : plTerm) (fun alt -> Jit.unify a1 (`Atom "subj" : plTerm) (fun alt -> flush_wakeups (fun alt -> p36_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  int_pron(whom,compl). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: whom *)
  match Jit.match_atomic a0 (`Atom "whom" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: compl *)
  match Jit.match_atomic a1 (`Atom "compl" : plTerm) with
  | Fail -> plFail alt | Slow -> p36_c3_slow a0 a1 ctx cc alt | Ok ->
  p36_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "whom" : plTerm) (fun alt -> Jit.unify a1 (`Atom "compl" : plTerm) (fun alt -> flush_wakeups (fun alt -> p36_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c3_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:declarative/5

   %% clause 0:  declarative(decl(V0),V1,V2,V3,V4):-s(V0,V5,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p43 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p43_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("decl", 1) -> p43_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  declarative(decl(V0),V1,V2,V3,V4):-s(V0,V5,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: decl(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("decl", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "decl" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "decl" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p43_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p43_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "decl" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p43_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p43_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: s(V0,V5,V1,V2,V3,V4) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v0) (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:fronted_verb/6

   %% clause 0:  fronted_verb(V0,V1,V2,V3,V4,x(gap,nonterminal,verb_form(V5,V6,V7,V8),x(nogap,nonterminal,neg(V10,V9),V11))):-verb_form(V5,V6,V7,V16,V2,V13,V4,V14),verb_type(V5,aux+V15),role(V0,V8,V1),neg(V12,V9,V13,V3,V14,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p109 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p109_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  fronted_verb(V0,V1,V2,V3,V4,x(gap,nonterminal,verb_form(V5,V6,V7,V8),x(nogap,nonterminal,neg(V10,V9),V11))):-verb_form(V5,V6,V7,V16,V2,V13,V4,V14),verb_type(V5,aux+V15),role(V0,V8,V1),neg(V12,V9,V13,V3,V14,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p109_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p109_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(gap,nonterminal,verb_form(V5,V6,V7,V8),x(nogap,nonterminal,neg(V10,V9),V11)) *)
  let st, v5, v6, v7, v8, v10, v9, v11 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x146 = xs.(0) in let x147 = xs.(1) in let x148 = xs.(2) in let x149 = xs.(3) in
        match Jit.match_atomic x146 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x147 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8 = match pl_deref x148 with
          | `CompoundN ("verb_form", xs) when Array.length xs = 4 ->
              let v5 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in
              (Ok, v5, v6, v7, v8)
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "verb_form" [| v5; v6; v7; v8 |]) :> plTerm); (Ok, v5, v6, v7, v8)
          | t -> (Jit.compound_mismatch t "verb_form" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v10, v9, v11 = match pl_deref x149 with
          | `CompoundN ("x", xs) when Array.length xs = 4 ->
              (let x150 = xs.(0) in let x151 = xs.(1) in let x152 = xs.(2) in let v11 = xs.(3) in
              match Jit.match_atomic x150 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x151 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v10, v9 = match pl_deref x152 with
                | `Compound2 ("neg", v10, v9) ->
                    (Ok, v10, v9)
                | `V _ as v ->
                    let v10 = plFreshVar () and v9 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "neg" [| v10; v9 |]) :> plTerm); (Ok, v10, v9)
                | t -> (Jit.compound_mismatch t "neg" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v10, v9, v11))
          | `V _ as v ->
              let v10 = plFreshVar () and v9 = plFreshVar () and v11 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v10; v9 |]) :> plTerm); v11 |]) :> plTerm); (Ok, v10, v9, v11)
          | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6, v7, v8, v10, v9, v11))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v10 = plFreshVar () and v9 = plFreshVar () and v11 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| v5; v6; v7; v8 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v10; v9 |]) :> plTerm); v11 |]) :> plTerm) |]) :> plTerm); (Ok, v5, v6, v7, v8, v10, v9, v11)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p109_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p109_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v10 v9 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p109_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "verb_form" [| v5; v6; v7; v8 |]) :> plTerm); ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "neg" [| v10; v9 |]) :> plTerm); v11 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p109_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v10 v9 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p109_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v10 v9 v11 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v16 = plFreshVar () in 
  (* jit: verb_form(V5,V6,V7,V16,V2,V13,V4,V14) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v5) (v6) (v7) (v16) (v2) (v13) (v4) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_type(V5,aux+V15) => direct_call(p80) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p80 (v5) (((pl_callable "+" [| (`Atom "aux" : plTerm); v15 |]) :> plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: role(V0,V8,V1) => direct_call(p78) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p78 (v0) (v8) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: neg(V12,V9,V13,V3,V14,V11) => direct_call(p106) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p106 (v12) (v9) (v13) (v3) (v14) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:yn_question/5

   %% clause 0:  yn_question(q(V0),V1,V2,V3,V4):-fronted_verb(nil,V8,V1,V6,V3,V7),s(V0,V5,V6,V2,V7,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p100 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p100_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("q", 1) -> p100_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  yn_question(q(V0),V1,V2,V3,V4):-fronted_verb(nil,V8,V1,V6,V3,V7),s(V0,V5,V6,V2,V7,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p100_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p100_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: q(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("q", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "q" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "q" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p100_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p100_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p100_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "q" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p100_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p100_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: fronted_verb(nil,V8,V1,V6,V3,V7) => direct_call(p109) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p109 ((`Atom "nil" : plTerm)) (v8) (v1) (v6) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s(V0,V5,V6,V2,V7,V4) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v0) (v5) (v6) (v2) (v7) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:context_pron/6

   %% clause 0:  context_pron(prep(in),place,V0,V1,V2,V3):- @(where,V0,V1,V2,V3).
   %% clause 1:  context_pron(prep(at),time,V0,V1,V2,V3):- @(when,V0,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p129 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p129_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p129_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("prep", 1) -> p129_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p129_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  context_pron(prep(in),place,V0,V1,V2,V3):- @(where,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p129_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p129_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: prep(in) *)
  match Jit.match_ground a0 k209 with
  | Fail -> plFail alt | Slow -> p129_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: place *)
  match Jit.match_atomic a1 (`Atom "place" : plTerm) with
  | Fail -> plFail alt | Slow -> p129_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  p129_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p129_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k209 (fun alt -> Jit.unify a1 (`Atom "place" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups (fun alt -> p129_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p129_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(where,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "where" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  context_pron(prep(at),time,V0,V1,V2,V3):- @(when,V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p129_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p129_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: prep(at) *)
  match Jit.match_ground a0 k210 with
  | Fail -> plFail alt | Slow -> p129_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: time *)
  match Jit.match_atomic a1 (`Atom "time" : plTerm) with
  | Fail -> plFail alt | Slow -> p129_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  p129_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p129_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k210 (fun alt -> Jit.unify a1 (`Atom "time" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups (fun alt -> p129_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p129_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: @(when,V0,V1,V2,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "when" : plTerm)) (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:int_art/7

   %% clause 0:  int_art(V0,plu,quant(same,wh(V0)),V1,V2,V3,V4):- @(how,V1,V5,V3,V6),@(many,V5,V2,V6,V4).
   %% clause 1:  int_art(V0,V1,V2,V3,V4,V5,V6):-terminal(V7,V3,V4,V5,V6),int_art(V7,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p55 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p55_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p55_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  int_art(V0,plu,quant(same,wh(V0)),V1,V2,V3,V4):- @(how,V1,V5,V3,V6),@(many,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plu *)
  match Jit.match_atomic a1 (`Atom "plu" : plTerm) with
  | Fail -> plFail alt | Slow -> p55_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: quant(same,wh(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("quant", x85, x86) ->
        (match Jit.match_atomic x85 (`Atom "same" : plTerm) with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x86 with
          | `Compound1 ("wh", x87) ->
              (match Jit.unify_sync v0 x87 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "wh" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "quant" [| (`Atom "same" : plTerm); ((pl_callable "wh" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "quant" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p55_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  p55_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "plu" : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "quant" [| (`Atom "same" : plTerm); ((pl_callable "wh" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> flush_wakeups (fun alt -> p55_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: @(how,V1,V5,V3,V6) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "how" : plTerm)) (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: @(many,V5,V2,V6,V4) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "many" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  int_art(V0,V1,V2,V3,V4,V5,V6):-terminal(V7,V3,V4,V5,V6),int_art(V7,V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p55_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p55_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: terminal(V7,V3,V4,V5,V6) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v7) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: int_art(V7,V0,V1,V2) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v7) (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:int_art/6

   %% clause 0:  int_art(V0,V1,V2,V3,V4,x(nogap,nonterminal,det(V5,V1,def),V6)):-int_art(V0,V1,V5,V2,V3,V4,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p49 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p49_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  int_art(V0,V1,V2,V3,V4,x(nogap,nonterminal,det(V5,V1,def),V6)):-int_art(V0,V1,V5,V2,V3,V4,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p49_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p49_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: x(nogap,nonterminal,det(V5,V1,def),V6) *)
  let st, v5, v6 = match pl_deref a5 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x77 = xs.(0) in let x78 = xs.(1) in let x79 = xs.(2) in let v6 = xs.(3) in
        match Jit.match_atomic x77 (`Atom "nogap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x78 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v5 = match pl_deref x79 with
          | `CompoundN ("det", xs) when Array.length xs = 3 ->
              (let v5 = xs.(0) in let x80 = xs.(1) in let x81 = xs.(2) in
              match Jit.unify_sync v1 x80 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              match Jit.match_atomic x81 (`Atom "def" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v5))
          | `V _ as v ->
              let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "det" [| v5; v1; (`Atom "def" : plTerm) |]) :> plTerm), v5)
          | t -> (Jit.compound_mismatch t "det" 3, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v6))
    | `V _ as v ->
        let v5 = plFreshVar () and v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "det" [| v5; v1; (`Atom "def" : plTerm) |]) :> plTerm); v6 |]) :> plTerm), v5, v6)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p49_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p49_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p49_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 ((pl_callable "x" [| (`Atom "nogap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "det" [| v5; v1; (`Atom "def" : plTerm) |]) :> plTerm); v6 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p49_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p49_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: int_art(V0,V1,V5,V2,V3,V4,V6) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v1) (v5) (v2) (v3) (v4) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:int_det/6

   %% clause 0:  int_det(V0,3+V1,V2,V3,V4,V5):-whose(V0,V1,V2,V3,V4,V5).
   %% clause 1:  int_det(V0,3+V1,V2,V3,V4,V5):-int_art(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p137 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p137_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p137_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  int_det(V0,3+V1,V2,V3,V4,V5):-whose(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p137_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p137_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 3+V1 *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("+", x242, v1) ->
        (match Jit.match_atomic x242 (`Int (Z.of_int (3)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p137_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p137_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p137_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p137_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p137_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: whose(V0,V1,V2,V3,V4,V5) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  int_det(V0,3+V1,V2,V3,V4,V5):-int_art(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p137_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p137_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 3+V1 *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("+", x243, v1) ->
        (match Jit.match_atomic x243 (`Int (Z.of_int (3)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p137_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p137_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p137_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p137_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p137_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: int_art(V0,V1,V2,V3,V4,V5) => direct_call(p49) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:int_pron/5

   %% clause 0:  int_pron(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),int_pron(V5,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p84 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p84_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  int_pron(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),int_pron(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p84_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p84_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p84_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p84_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p84_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p84_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: terminal(V5,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: int_pron(V5,V0) => direct_call(p36) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:whq/8

   %% clause 0:  whq(V0,V1,V2,undef,V3,V4,V5,V6):-int_det(V0,V1,V3,V11,V5,V12),s_all(V9),np(V2,V1,V7,V8,subj,V9,V10,V11,V4,V12,V6).
   %% clause 1:  whq(V0,3+V1,np(3+V1,wh(V0),[]),V2,V3,V4,V5,V6):-int_pron(V2,V3,V4,V5,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p145 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p145_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p145_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)

(* clause 0:  whq(V0,V1,V2,undef,V3,V4,V5,V6):-int_det(V0,V1,V3,V11,V5,V12),s_all(V9),np(V2,V1,V7,V8,subj,V9,V10,V11,V4,V12,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p145_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p145_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: undef *)
  match Jit.match_atomic a3 (`Atom "undef" : plTerm) with
  | Fail -> plFail alt | Slow -> p145_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p145_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p145_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (`Atom "undef" : plTerm) (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p145_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p145_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
  (* jit: int_det(V0,V1,V3,V11,V5,V12) => direct_call(p137) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p137 (v0) (v1) (v3) (v11) (v5) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s_all(V9) => direct_call(p136) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p136 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: np(V2,V1,V7,V8,subj,V9,V10,V11,V4,V12,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v1) (v7) (v8) ((`Atom "subj" : plTerm)) (v9) (v10) (v11) (v4) (v12) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  whq(V0,3+V1,np(3+V1,wh(V0),[]),V2,V3,V4,V5,V6):-int_pron(V2,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p145_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p145_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 3+V1 *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("+", x258, v1) ->
        (match Jit.match_atomic x258 (`Int (Z.of_int (3)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p145_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 3: np(3+V1,wh(V0),[]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("np", xs) when Array.length xs = 3 ->
        (let x259 = xs.(0) in let x262 = xs.(1) in let x264 = xs.(2) in
        let st = match pl_deref x259 with
          | `Compound2 ("+", x260, x261) ->
              (match Jit.match_atomic x260 (`Int (Z.of_int (3)) : plTerm) with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x261 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "+" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x262 with
          | `Compound1 ("wh", x263) ->
              (match Jit.unify_sync v0 x263 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "wh" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x264 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm); ((pl_callable "wh" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "np" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p145_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p145_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p145_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "np" [| ((pl_callable "+" [| (`Int (Z.of_int (3)) : plTerm); v1 |]) :> plTerm); ((pl_callable "wh" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p145_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p145_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: int_pron(V2,V3,V4,V5,V6) => direct_call(p84) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p84 (v2) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:variable_q/8

   %% clause 0:  variable_q(V0,V1,V2,V3,V4,V5,V6,x(gap,nonterminal,np(V7,V1,V3,V8,V9,V10,V11),V12)):-whq(V0,V1,V7,V2,V4,V5,V6,V12),trace1(V10,V11).
   %% clause 1:  variable_q(V0,V1,compl,V2,V3,V4,V5,x(gap,nonterminal,pp(pp(V7,V6),compl,V8,V9),V10)):-prep(V7,V3,V12,V5,V13),whq(V0,V1,V6,V11,V12,V4,V13,V10),trace1(V8,V9),compl_case(V2).
   %% clause 2:  variable_q(V0,V1,compl,V2,V3,V4,V5,x(gap,nonterminal,adv_phrase(pp(V7,np(V1,np_head(int_det(V0),[],V6),[])),V8,V9),V10)):-context_pron(V7,V6,V3,V4,V5,V10),trace1(V8,V9),verb_case(V2).
   %% clause 3:  variable_q(V0,V1,compl,V2,V3,V4,V5,x(gap,nonterminal,predicate(adj,value(V6,wh(V0)),V7),V8)):- @(how,V3,V9,V5,V10),adj(quant,V6,V9,V4,V10,V8),empty(V7),verb_case(V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p133 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p133_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p133_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p133_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p133_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  variable_q(V0,V1,V2,V3,V4,V5,V6,x(gap,nonterminal,np(V7,V1,V3,V8,V9,V10,V11),V12)):-whq(V0,V1,V7,V2,V4,V5,V6,V12),trace1(V10,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p133_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p133_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: x(gap,nonterminal,np(V7,V1,V3,V8,V9,V10,V11),V12) *)
  let st, v7, v8, v9, v10, v11, v12 = match pl_deref a7 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x212 = xs.(0) in let x213 = xs.(1) in let x214 = xs.(2) in let v12 = xs.(3) in
        match Jit.match_atomic x212 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x213 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v7, v8, v9, v10, v11 = match pl_deref x214 with
          | `CompoundN ("np", xs) when Array.length xs = 7 ->
              (let v7 = xs.(0) in let x215 = xs.(1) in let x216 = xs.(2) in let v8 = xs.(3) in let v9 = xs.(4) in let v10 = xs.(5) in let v11 = xs.(6) in
              match Jit.unify_sync v1 x215 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.unify_sync v3 x216 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v7, v8, v9, v10, v11))
          | `V _ as v ->
              let v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v7; v1; v3; v8; v9; v10; v11 |]) :> plTerm), v7, v8, v9, v10, v11)
          | t -> (Jit.compound_mismatch t "np" 7, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v7, v8, v9, v10, v11, v12))
    | `V _ as v ->
        let v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| v7; v1; v3; v8; v9; v10; v11 |]) :> plTerm); v12 |]) :> plTerm), v7, v8, v9, v10, v11, v12)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p133_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p133_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p133_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "np" [| v7; v1; v3; v8; v9; v10; v11 |]) :> plTerm); v12 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p133_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p133_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 (ctx:pl_context) cc alt =
  (* jit: whq(V0,V1,V7,V2,V4,V5,V6,V12) => direct_call(p145) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p145 (v0) (v1) (v7) (v2) (v4) (v5) (v6) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V10,V11) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v10) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  variable_q(V0,V1,compl,V2,V3,V4,V5,x(gap,nonterminal,pp(pp(V7,V6),compl,V8,V9),V10)):-prep(V7,V3,V12,V5,V13),whq(V0,V1,V6,V11,V12,V4,V13,V10),trace1(V8,V9),compl_case(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p133_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p133_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: compl *)
  match Jit.match_atomic a2 (`Atom "compl" : plTerm) with
  | Fail -> plFail alt | Slow -> p133_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: x(gap,nonterminal,pp(pp(V7,V6),compl,V8,V9),V10) *)
  let st, v7, v6, v8, v9, v10 = match pl_deref a7 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x217 = xs.(0) in let x218 = xs.(1) in let x219 = xs.(2) in let v10 = xs.(3) in
        match Jit.match_atomic x217 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x218 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v7, v6, v8, v9 = match pl_deref x219 with
          | `CompoundN ("pp", xs) when Array.length xs = 4 ->
              (let x220 = xs.(0) in let x221 = xs.(1) in let v8 = xs.(2) in let v9 = xs.(3) in
              let st, v7, v6 = match pl_deref x220 with
                | `Compound2 ("pp", v7, v6) ->
                    (Ok, v7, v6)
                | `V _ as v ->
                    let v7 = plFreshVar () and v6 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| v7; v6 |]) :> plTerm); (Ok, v7, v6)
                | t -> (Jit.compound_mismatch t "pp" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              match Jit.match_atomic x221 (`Atom "compl" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v7, v6, v8, v9))
          | `V _ as v ->
              let v7 = plFreshVar () and v6 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| ((pl_callable "pp" [| v7; v6 |]) :> plTerm); (`Atom "compl" : plTerm); v8; v9 |]) :> plTerm); (Ok, v7, v6, v8, v9)
          | t -> (Jit.compound_mismatch t "pp" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v7, v6, v8, v9, v10))
    | `V _ as v ->
        let v7 = plFreshVar () and v6 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "pp" [| ((pl_callable "pp" [| v7; v6 |]) :> plTerm); (`Atom "compl" : plTerm); v8; v9 |]) :> plTerm); v10 |]) :> plTerm); (Ok, v7, v6, v8, v9, v10)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p133_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p133_c1_body v0 v1 v2 v3 v4 v5 v7 v6 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p133_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "compl" : plTerm) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "pp" [| ((pl_callable "pp" [| v7; v6 |]) :> plTerm); (`Atom "compl" : plTerm); v8; v9 |]) :> plTerm); v10 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p133_c1_body v0 v1 v2 v3 v4 v5 v7 v6 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p133_c1_body v0 v1 v2 v3 v4 v5 v7 v6 v8 v9 v10 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: prep(V7,V3,V12,V5,V13) => direct_call(p94) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p94 (v7) (v3) (v12) (v5) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: whq(V0,V1,V6,V11,V12,V4,V13,V10) => direct_call(p145) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p145 (v0) (v1) (v6) (v11) (v12) (v4) (v13) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V8,V9) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: compl_case(V2) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  variable_q(V0,V1,compl,V2,V3,V4,V5,x(gap,nonterminal,adv_phrase(pp(V7,np(V1,np_head(int_det(V0),[],V6),[])),V8,V9),V10)):-context_pron(V7,V6,V3,V4,V5,V10),trace1(V8,V9),verb_case(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p133_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p133_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: compl *)
  match Jit.match_atomic a2 (`Atom "compl" : plTerm) with
  | Fail -> plFail alt | Slow -> p133_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: x(gap,nonterminal,adv_phrase(pp(V7,np(V1,np_head(int_det(V0),[],V6),[])),V8,V9),V10) *)
  let st, v7, v6, v8, v9, v10 = match pl_deref a7 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x222 = xs.(0) in let x223 = xs.(1) in let x224 = xs.(2) in let v10 = xs.(3) in
        match Jit.match_atomic x222 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x223 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v7, v6, v8, v9 = match pl_deref x224 with
          | `CompoundN ("adv_phrase", xs) when Array.length xs = 3 ->
              (let x225 = xs.(0) in let v8 = xs.(1) in let v9 = xs.(2) in
              let st, v7, v6 = match pl_deref x225 with
                | `Compound2 ("pp", v7, x226) ->
                    (let st, v6 = match pl_deref x226 with
                      | `CompoundN ("np", xs) when Array.length xs = 3 ->
                          (let x227 = xs.(0) in let x228 = xs.(1) in let x232 = xs.(2) in
                          match Jit.unify_sync v1 x227 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          let st, v6 = match pl_deref x228 with
                            | `CompoundN ("np_head", xs) when Array.length xs = 3 ->
                                (let x229 = xs.(0) in let x231 = xs.(1) in let v6 = xs.(2) in
                                let st = match pl_deref x229 with
                                  | `Compound1 ("int_det", x230) ->
                                      (match Jit.unify_sync v0 x230 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "int_det" [| v0 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "int_det" 1 in
                                match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                match Jit.match_atomic x231 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v6))
                            | `V _ as v ->
                                let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np_head" [| ((pl_callable "int_det" [| v0 |]) :> plTerm); Jit.nil; v6 |]) :> plTerm), v6)
                            | t -> (Jit.compound_mismatch t "np_head" 3, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          match Jit.match_atomic x232 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v6))
                      | `V _ as v ->
                          let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "np" [| v1; ((pl_callable "np_head" [| ((pl_callable "int_det" [| v0 |]) :> plTerm); Jit.nil; v6 |]) :> plTerm); Jit.nil |]) :> plTerm), v6)
                      | t -> (Jit.compound_mismatch t "np" 3, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v7, v6))
                | `V _ as v ->
                    let v7 = plFreshVar () and v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "pp" [| v7; ((pl_callable "np" [| v1; ((pl_callable "np_head" [| ((pl_callable "int_det" [| v0 |]) :> plTerm); Jit.nil; v6 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm), v7, v6)
                | t -> (Jit.compound_mismatch t "pp" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v7, v6, v8, v9))
          | `V _ as v ->
              let v7 = plFreshVar () and v6 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "adv_phrase" [| ((pl_callable "pp" [| v7; ((pl_callable "np" [| v1; ((pl_callable "np_head" [| ((pl_callable "int_det" [| v0 |]) :> plTerm); Jit.nil; v6 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm); v8; v9 |]) :> plTerm), v7, v6, v8, v9)
          | t -> (Jit.compound_mismatch t "adv_phrase" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v7, v6, v8, v9, v10))
    | `V _ as v ->
        let v7 = plFreshVar () and v6 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "adv_phrase" [| ((pl_callable "pp" [| v7; ((pl_callable "np" [| v1; ((pl_callable "np_head" [| ((pl_callable "int_det" [| v0 |]) :> plTerm); Jit.nil; v6 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm); v8; v9 |]) :> plTerm); v10 |]) :> plTerm), v7, v6, v8, v9, v10)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p133_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p133_c2_body v0 v1 v2 v3 v4 v5 v7 v6 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p133_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "compl" : plTerm) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "adv_phrase" [| ((pl_callable "pp" [| v7; ((pl_callable "np" [| v1; ((pl_callable "np_head" [| ((pl_callable "int_det" [| v0 |]) :> plTerm); Jit.nil; v6 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm); v8; v9 |]) :> plTerm); v10 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p133_c2_body v0 v1 v2 v3 v4 v5 v7 v6 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p133_c2_body v0 v1 v2 v3 v4 v5 v7 v6 v8 v9 v10 (ctx:pl_context) cc alt =
  (* jit: context_pron(V7,V6,V3,V4,V5,V10) => direct_call(p129) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p129 (v7) (v6) (v3) (v4) (v5) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace1(V8,V9) => direct_call(p104) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p104 (v8) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_case(V2) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  variable_q(V0,V1,compl,V2,V3,V4,V5,x(gap,nonterminal,predicate(adj,value(V6,wh(V0)),V7),V8)):- @(how,V3,V9,V5,V10),adj(quant,V6,V9,V4,V10,V8),empty(V7),verb_case(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p133_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p133_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: compl *)
  match Jit.match_atomic a2 (`Atom "compl" : plTerm) with
  | Fail -> plFail alt | Slow -> p133_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: x(gap,nonterminal,predicate(adj,value(V6,wh(V0)),V7),V8) *)
  let st, v6, v7, v8 = match pl_deref a7 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x233 = xs.(0) in let x234 = xs.(1) in let x235 = xs.(2) in let v8 = xs.(3) in
        match Jit.match_atomic x233 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x234 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v6, v7 = match pl_deref x235 with
          | `CompoundN ("predicate", xs) when Array.length xs = 3 ->
              (let x236 = xs.(0) in let x237 = xs.(1) in let v7 = xs.(2) in
              match Jit.match_atomic x236 (`Atom "adj" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              let st, v6 = match pl_deref x237 with
                | `Compound2 ("value", v6, x238) ->
                    (let st = match pl_deref x238 with
                      | `Compound1 ("wh", x239) ->
                          (match Jit.unify_sync v0 x239 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "wh" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "wh" 1 in
                    match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v6))
                | `V _ as v ->
                    let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "value" [| v6; ((pl_callable "wh" [| v0 |]) :> plTerm) |]) :> plTerm), v6)
                | t -> (Jit.compound_mismatch t "value" 2, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v6, v7))
          | `V _ as v ->
              let v6 = plFreshVar () and v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "predicate" [| (`Atom "adj" : plTerm); ((pl_callable "value" [| v6; ((pl_callable "wh" [| v0 |]) :> plTerm) |]) :> plTerm); v7 |]) :> plTerm), v6, v7)
          | t -> (Jit.compound_mismatch t "predicate" 3, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v7, v8))
    | `V _ as v ->
        let v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| (`Atom "adj" : plTerm); ((pl_callable "value" [| v6; ((pl_callable "wh" [| v0 |]) :> plTerm) |]) :> plTerm); v7 |]) :> plTerm); v8 |]) :> plTerm), v6, v7, v8)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p133_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p133_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p133_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "compl" : plTerm) (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "predicate" [| (`Atom "adj" : plTerm); ((pl_callable "value" [| v6; ((pl_callable "wh" [| v0 |]) :> plTerm) |]) :> plTerm); v7 |]) :> plTerm); v8 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p133_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p133_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: @(how,V3,V9,V5,V10) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 ((`Atom "how" : plTerm)) (v3) (v9) (v5) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: adj(quant,V6,V9,V4,V10,V8) => direct_call(p156) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p156 ((`Atom "quant" : plTerm)) (v6) (v9) (v4) (v10) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: empty(V7) => direct_call(p105) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p105 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: verb_case(V2) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:question/7

   %% clause 0:  question(V0,V1,V2,V3,V4,V5,V6):-subj_question(V0),role(subj,V8,V1),s(V2,V7,V3,V4,V5,V6).
   %% clause 1:  question(V0,V1,V2,V3,V4,V5,V6):-fronted_verb(V0,V1,V3,V8,V5,V9),s(V2,V7,V8,V4,V9,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p154 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p154_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p154_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  question(V0,V1,V2,V3,V4,V5,V6):-subj_question(V0),role(subj,V8,V1),s(V2,V7,V3,V4,V5,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p154_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p154_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p154_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p154_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p154_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p154_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: subj_question(V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: role(subj,V8,V1) => direct_call(p78) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p78 ((`Atom "subj" : plTerm)) (v8) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s(V2,V7,V3,V4,V5,V6) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v2) (v7) (v3) (v4) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  question(V0,V1,V2,V3,V4,V5,V6):-fronted_verb(V0,V1,V3,V8,V5,V9),s(V2,V7,V8,V4,V9,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p154_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p154_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p154_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p154_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p154_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p154_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: fronted_verb(V0,V1,V3,V8,V5,V9) => direct_call(p109) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p109 (v0) (v1) (v3) (v8) (v5) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s(V2,V7,V8,V4,V9,V6) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v2) (v7) (v8) (v4) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:wh_question/5

   %% clause 0:  wh_question(whq(V1,V0),V2,V3,V4,V5):-variable_q(V1,V10,V6,V7,V2,V8,V4,V9),question(V6,V7,V0,V8,V3,V9,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p128 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p128_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("whq", 2) -> p128_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  wh_question(whq(V1,V0),V2,V3,V4,V5):-variable_q(V1,V10,V6,V7,V2,V8,V4,V9),question(V6,V7,V0,V8,V3,V9,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p128_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p128_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: whq(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("whq", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "whq" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "whq" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p128_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  p128_c0_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p128_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "whq" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> flush_wakeups (fun alt -> p128_c0_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p128_c0_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v10 = plFreshVar () in 
  (* jit: variable_q(V1,V10,V6,V7,V2,V8,V4,V9) => direct_call(p133) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p133 (v1) (v10) (v6) (v7) (v2) (v8) (v4) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: question(V6,V7,V0,V8,V3,V9,V5) => direct_call(p154) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p154 (v6) (v7) (v0) (v8) (v3) (v9) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:terminator/2

   %% clause 0:  terminator('.',V0).
   %% clause 1:  terminator(?,?).
   %% clause 2:  terminator(!,!).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p65 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p65_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p65_c2 a0 a1 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "!" -> p65_c2 a0 a1 ctx cc alt | "." -> p65_c0 a0 a1 ctx cc alt | "?" -> p65_c1 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  terminator('.',V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: '.' *)
  match Jit.match_atomic a0 (`Atom "." : plTerm) with
  | Fail -> plFail alt | Slow -> p65_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p65_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "." : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p65_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  terminator(?,?). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ? *)
  match Jit.match_atomic a0 (`Atom "?" : plTerm) with
  | Fail -> plFail alt | Slow -> p65_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: ? *)
  match Jit.match_atomic a1 (`Atom "?" : plTerm) with
  | Fail -> plFail alt | Slow -> p65_c1_slow a0 a1 ctx cc alt | Ok ->
  p65_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "?" : plTerm) (fun alt -> Jit.unify a1 (`Atom "?" : plTerm) (fun alt -> flush_wakeups (fun alt -> p65_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  terminator(!,!). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ! *)
  match Jit.match_atomic a0 (`Atom "!" : plTerm) with
  | Fail -> plFail alt | Slow -> p65_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: ! *)
  match Jit.match_atomic a1 (`Atom "!" : plTerm) with
  | Fail -> plFail alt | Slow -> p65_c2_slow a0 a1 ctx cc alt | Ok ->
  p65_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "!" : plTerm) (fun alt -> Jit.unify a1 (`Atom "!" : plTerm) (fun alt -> flush_wakeups (fun alt -> p65_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c2_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:terminator/5

   %% clause 0:  terminator(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),terminator(V5,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p157 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p157_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  terminator(V0,V1,V2,V3,V4):-terminal(V5,V1,V2,V3,V4),terminator(V5,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p157_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p157_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p157_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p157_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p157_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p157_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: terminal(V5,V1,V2,V3,V4) => direct_call(p97) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p97 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminator(V5,V0) => direct_call(p65) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v5) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:imperative/5

   %% clause 0:  imperative(imp(V0),V1,V2,V3,V4):-imperative_verb(V1,V6,V3,V7),s(V0,V5,V6,V2,V7,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p70 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p70_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("imp", 1) -> p70_c0 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  imperative(imp(V0),V1,V2,V3,V4):-imperative_verb(V1,V6,V3,V7),s(V0,V5,V6,V2,V7,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: imp(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("imp", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "imp" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "imp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p70_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "imp" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p70_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (* jit: imperative_verb(V1,V6,V3,V7) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v1) (v6) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: s(V0,V5,V6,V2,V7,V4) => direct_call(p112) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p112 (v0) (v5) (v6) (v2) (v7) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:topic/4

   %% clause 0:  topic(V0,V1,V2,x(gap,nonterminal,pp(V3,compl,V4,V5),V6)):-pp(V3,compl,V4,V5,V0,V7,V2,V8),opt_comma(V7,V1,V8,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p98 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p98_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  topic(V0,V1,V2,x(gap,nonterminal,pp(V3,compl,V4,V5),V6)):-pp(V3,compl,V4,V5,V0,V7,V2,V8),opt_comma(V7,V1,V8,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p98_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p98_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: x(gap,nonterminal,pp(V3,compl,V4,V5),V6) *)
  let st, v3, v4, v5, v6 = match pl_deref a3 with
    | `CompoundN ("x", xs) when Array.length xs = 4 ->
        (let x132 = xs.(0) in let x133 = xs.(1) in let x134 = xs.(2) in let v6 = xs.(3) in
        match Jit.match_atomic x132 (`Atom "gap" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x133 (`Atom "nonterminal" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v3, v4, v5 = match pl_deref x134 with
          | `CompoundN ("pp", xs) when Array.length xs = 4 ->
              (let v3 = xs.(0) in let x135 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
              match Jit.match_atomic x135 (`Atom "compl" : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v3, v4, v5))
          | `V _ as v ->
              let v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "pp" [| v3; (`Atom "compl" : plTerm); v4; v5 |]) :> plTerm); (Ok, v3, v4, v5)
          | t -> (Jit.compound_mismatch t "pp" 4, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v4, v5, v6))
    | `V _ as v ->
        let v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "pp" [| v3; (`Atom "compl" : plTerm); v4; v5 |]) :> plTerm); v6 |]) :> plTerm); (Ok, v3, v4, v5, v6)
    | t -> (Jit.compound_mismatch t "x" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p98_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p98_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p98_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 ((pl_callable "x" [| (`Atom "gap" : plTerm); (`Atom "nonterminal" : plTerm); ((pl_callable "pp" [| v3; (`Atom "compl" : plTerm); v4; v5 |]) :> plTerm); v6 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p98_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p98_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: pp(V3,compl,V4,V5,V0,V7,V2,V8) => direct_call(p153) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p153 (v3) ((`Atom "compl" : plTerm)) (v4) (v5) (v0) (v7) (v2) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: opt_comma(V7,V1,V8,V6) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v7) (v1) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:sentence/5

   %% clause 0:  sentence(V0,V1,V2,V3,V4):-declarative(V0,V1,V5,V3,V6),terminator('.',V5,V2,V6,V4).
   %% clause 1:  sentence(V0,V1,V2,V3,V4):-wh_question(V0,V1,V5,V3,V6),terminator(?,V5,V2,V6,V4).
   %% clause 2:  sentence(V0,V1,V2,V3,V4):-topic(V1,V7,V3,V8),wh_question(V0,V7,V5,V8,V6),terminator(?,V5,V2,V6,V4).
   %% clause 3:  sentence(V0,V1,V2,V3,V4):-yn_question(V0,V1,V5,V3,V6),terminator(?,V5,V2,V6,V4).
   %% clause 4:  sentence(V0,V1,V2,V3,V4):-imperative(V0,V1,V5,V3,V6),terminator(!,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p81 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p81_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p81_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p81_c2 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p81_c3 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p81_c4 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  sentence(V0,V1,V2,V3,V4):-declarative(V0,V1,V5,V3,V6),terminator('.',V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p81_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p81_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p81_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p81_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p81_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p81_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: declarative(V0,V1,V5,V3,V6) => direct_call(p43) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v0) (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminator('.',V5,V2,V6,V4) => direct_call(p157) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p157 ((`Atom "." : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  sentence(V0,V1,V2,V3,V4):-wh_question(V0,V1,V5,V3,V6),terminator(?,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p81_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p81_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p81_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p81_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p81_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p81_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: wh_question(V0,V1,V5,V3,V6) => direct_call(p128) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p128 (v0) (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminator(?,V5,V2,V6,V4) => direct_call(p157) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p157 ((`Atom "?" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  sentence(V0,V1,V2,V3,V4):-topic(V1,V7,V3,V8),wh_question(V0,V7,V5,V8,V6),terminator(?,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p81_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p81_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p81_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p81_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p81_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p81_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: topic(V1,V7,V3,V8) => direct_call(p98) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p98 (v1) (v7) (v3) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: wh_question(V0,V7,V5,V8,V6) => direct_call(p128) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p128 (v0) (v7) (v5) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminator(?,V5,V2,V6,V4) => direct_call(p157) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p157 ((`Atom "?" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  sentence(V0,V1,V2,V3,V4):-yn_question(V0,V1,V5,V3,V6),terminator(?,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p81_c3 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p81_c3_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p81_c3_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p81_c3_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p81_c3_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p81_c3_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: yn_question(V0,V1,V5,V3,V6) => direct_call(p100) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p100 (v0) (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminator(?,V5,V2,V6,V4) => direct_call(p157) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p157 ((`Atom "?" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 4:  sentence(V0,V1,V2,V3,V4):-imperative(V0,V1,V5,V3,V6),terminator(!,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p81_c4 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p81_c4_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p81_c4_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p81_c4_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p81_c4_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p81_c4_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: imperative(V0,V1,V5,V3,V6) => direct_call(p70) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v0) (v1) (v5) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: terminator(!,V5,V2,V6,V4) => direct_call(p157) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p157 ((`Atom "!" : plTerm)) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:say/2

   %% clause 0:  say(V1,V0):-sentence(V0,V1,[],[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p47 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p47_c0 a0 a1 ctx cc alt

(* clause 0:  say(V1,V0):-sentence(V0,V1,[],[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p47_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p47_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p47_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: sentence(V0,V1,[],[],[]) => direct_call(p81) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p81 (v0) (v1) (Jit.nil) (Jit.nil) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:determinate_say/2

   %% clause 0:  determinate_say(V1,V0):-say(V1,V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p85 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p85_c0 a0 a1 ctx cc alt

(* clause 0:  determinate_say(V1,V0):-say(V1,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p85_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p85_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p85_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p85_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p85_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p85_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: say(V1,V0) => direct_call(p47) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:chat_parser/2

   %% clause 0:  chat_parser(V1,V0):-input_string(V1),determinate_say(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p69 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p69_c0 a0 a1 ctx cc alt

(* clause 0:  chat_parser(V1,V0):-input_string(V1),determinate_say(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p69_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p69_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p69_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: input_string(V1) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: determinate_say(V1,V0) => direct_call(p85) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p85 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p71 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p71_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p71_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p71_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p71_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p71_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p71_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p71_c0_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:word/1

   %% clause 0:  word(V0):- @(V0).
   %% clause 1:  word(V0):-conj(V0).
   %% clause 2:  word(V0):-adverb(V0).
   %% clause 3:  word(V0):-sup_adj(V0,V1).
   %% clause 4:  word(V0):-rel_adj(V0,V1).
   %% clause 5:  word(V0):-adj(V0,V1).
   %% clause 6:  word(V0):-name(V0).
   %% clause 7:  word(V0):-terminator(V0,V1).
   %% clause 8:  word(V0):-pers_pron(V0,V1,V2,V3,V4).
   %% clause 9:  word(V0):-poss_pron(V0,V1,V2,V3).
   %% clause 10:  word(V0):-rel_pron(V0,V1).
   %% clause 11:  word(V0):-verb_form(V0,V1,V2,V3).
   %% clause 12:  word(V0):-noun_form(V0,V1,V2).
   %% clause 13:  word(V0):-prep(V0).
   %% clause 14:  word(V0):-quantifier_pron(V0,V1,V2).
   %% clause 15:  word(V0):-number(V0,V1,V2).
   %% clause 16:  word(V0):-det(V0,V1,V2,V3).
   %% clause 17:  word(V0):-int_art(V0,V1,V2,V3).
   %% clause 18:  word(V0):-int_pron(V0,V1).
   %% clause 19:  word(V0):-loc_pred(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p75 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p75_c0 a0 ctx cc (plPushAlt (fun alt -> p75_c1 a0 ctx cc (plPushAlt (fun alt -> p75_c2 a0 ctx cc (plPushAlt (fun alt -> p75_c3 a0 ctx cc (plPushAlt (fun alt -> p75_c4 a0 ctx cc (plPushAlt (fun alt -> p75_c5 a0 ctx cc (plPushAlt (fun alt -> p75_c6 a0 ctx cc (plPushAlt (fun alt -> p75_c7 a0 ctx cc (plPushAlt (fun alt -> p75_c8 a0 ctx cc (plPushAlt (fun alt -> p75_c9 a0 ctx cc (plPushAlt (fun alt -> p75_c10 a0 ctx cc (plPushAlt (fun alt -> p75_c11 a0 ctx cc (plPushAlt (fun alt -> p75_c12 a0 ctx cc (plPushAlt (fun alt -> p75_c13 a0 ctx cc (plPushAlt (fun alt -> p75_c14 a0 ctx cc (plPushAlt (fun alt -> p75_c15 a0 ctx cc (plPushAlt (fun alt -> p75_c16 a0 ctx cc (plPushAlt (fun alt -> p75_c17 a0 ctx cc (plPushAlt (fun alt -> p75_c18 a0 ctx cc (plPushAlt (fun alt -> p75_c19 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)

(* clause 0:  word(V0):- @(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: @(V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  word(V0):-conj(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c1_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: conj(V0) => direct_call(p131) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p131 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  word(V0):-adverb(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c2_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c2_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c2_body v0 (ctx:pl_context) cc alt =
  (* jit: adverb(V0) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  word(V0):-sup_adj(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c3_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c3_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c3_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: sup_adj(V0,V1) => direct_call(p144) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p144 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 4:  word(V0):-rel_adj(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c4_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c4_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c4_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c4_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: rel_adj(V0,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 5:  word(V0):-adj(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c5_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c5_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c5_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: adj(V0,V1) => direct_call(p139) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p139 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 6:  word(V0):-name(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c6_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c6_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c6_body v0 (ctx:pl_context) cc alt =
  (* jit: name(V0) => direct_call(p141) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p141 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 7:  word(V0):-terminator(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c7_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c7_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c7_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c7_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: terminator(V0,V1) => direct_call(p65) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 8:  word(V0):-pers_pron(V0,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c8_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c8_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c8_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c8_body v0 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: pers_pron(V0,V1,V2,V3,V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 9:  word(V0):-poss_pron(V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c9_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c9_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c9_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c9_body v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: poss_pron(V0,V1,V2,V3) => direct_call(p87) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p87 (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 10:  word(V0):-rel_pron(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c10 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c10_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c10_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c10_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c10_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c10_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: rel_pron(V0,V1) => direct_call(p113) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p113 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  word(V0):-verb_form(V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c11 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c11_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c11_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c11_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c11_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c11_body v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: verb_form(V0,V1,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 12:  word(V0):-noun_form(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c12_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c12_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c12_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c12_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c12_body v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: noun_form(V0,V1,V2) => direct_call(p120) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p120 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 13:  word(V0):-prep(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c13 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c13_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c13_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c13_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c13_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c13_body v0 (ctx:pl_context) cc alt =
  (* jit: prep(V0) => direct_call(p119) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p119 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 14:  word(V0):-quantifier_pron(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c14 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c14_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c14_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c14_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c14_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c14_body v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: quantifier_pron(V0,V1,V2) => direct_call(p61) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 15:  word(V0):-number(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c15 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c15_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c15_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c15_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c15_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c15_body v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: number(V0,V1,V2) => direct_call(p103) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p103 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 16:  word(V0):-det(V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c16 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c16_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c16_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c16_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c16_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c16_body v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: det(V0,V1,V2,V3) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 17:  word(V0):-int_art(V0,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c17 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c17_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c17_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c17_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c17_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c17_body v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (* jit: int_art(V0,V1,V2,V3) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 18:  word(V0):-int_pron(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c18 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c18_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c18_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c18_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c18_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c18_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: int_pron(V0,V1) => direct_call(p36) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 19:  word(V0):-loc_pred(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p75_c19 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p75_c19_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p75_c19_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p75_c19_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p75_c19_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p75_c19_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: loc_pred(V0,V1) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:is_trace/1

   %% clause 0:  is_trace(#(V0,V1,1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p135 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p135_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 4) -> p135_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_trace(#(V0,V1,1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p135_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p135_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: #(V0,V1,1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("#", xs) when Array.length xs = 4 ->
        (let v0 = xs.(0) in let v1 = xs.(1) in let x240 = xs.(2) in let v2 = xs.(3) in
        match Jit.match_atomic x240 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v0; v1; (`Int (Z.of_int (1)) : plTerm); v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "#" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p135_c0_slow a0 ctx cc alt | Ok ->
  p135_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p135_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v0; v1; (`Int (Z.of_int (1)) : plTerm); v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p135_c0_body v0 v1 v2 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p135_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "92755ce76834ce51c41808f4c5a6dd68" (fun () ->
  let batch = "92755ce76834ce51c41808f4c5a6dd68" in
  Jit.install batch "user" "pers_pron" 7 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "np_mods" 12 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) args.(11) ctx cc alt);
  Jit.install batch "user" "sup_adj" 5 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "neg_adv" 6 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "verb_form" 4 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "loc_pred" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "subj" 7 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "@" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install batch "user" "subj_question" 1 (fun args ctx cc alt -> p8 args.(0) ctx cc alt);
  Jit.install batch "user" "rel_adj" 2 (fun args ctx cc alt -> p9 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "pers_pron" 5 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "adverb" 1 (fun args ctx cc alt -> p11 args.(0) ctx cc alt);
  Jit.install batch "user" "gap" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install batch "user" "whose" 6 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "np" 11 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "tr_number" 2 (fun args ctx cc alt -> p15 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "minus" 3 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "or" 3 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "compl_case" 1 (fun args ctx cc alt -> p18 args.(0) ctx cc alt);
  Jit.install batch "user" "adverb" 5 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "is_adv" 1 (fun args ctx cc alt -> p20 args.(0) ctx cc alt);
  Jit.install batch "user" "input_string" 1 (fun args ctx cc alt -> p21 args.(0) ctx cc alt);
  Jit.install batch "user" "verb_form" 8 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "det" 7 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "np_head" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p25 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "trace1" 1 (fun args ctx cc alt -> p26 args.(0) ctx cc alt);
  Jit.install batch "user" "imperative_verb" 4 (fun args ctx cc alt -> p27 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "adjs" 5 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "passive" 1 (fun args ctx cc alt -> p29 args.(0) ctx cc alt);
  Jit.install batch "user" "opt_comma" 4 (fun args ctx cc alt -> p30 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "predicate" 7 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "is_pred" 1 (fun args ctx cc alt -> p32 args.(0) ctx cc alt);
  Jit.install batch "user" "verb_case" 1 (fun args ctx cc alt -> p33 args.(0) ctx cc alt);
  Jit.install batch "user" "number" 6 (fun args ctx cc alt -> p34 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "int_art" 4 (fun args ctx cc alt -> p35 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "int_pron" 2 (fun args ctx cc alt -> p36 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "virtual" 3 (fun args ctx cc alt -> p37 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "sup_phrase" 5 (fun args ctx cc alt -> p38 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "verb" 8 (fun args ctx cc alt -> p39 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "pred_conj" 7 (fun args ctx cc alt -> p40 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "noun" 6 (fun args ctx cc alt -> p41 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "quant" 6 (fun args ctx cc alt -> p42 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "declarative" 5 (fun args ctx cc alt -> p43 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "opt_the" 4 (fun args ctx cc alt -> p44 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "rel_pron" 5 (fun args ctx cc alt -> p45 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "np_no_trace" 1 (fun args ctx cc alt -> p46 args.(0) ctx cc alt);
  Jit.install batch "user" "say" 2 (fun args ctx cc alt -> p47 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "verb_mod" 7 (fun args ctx cc alt -> p48 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "int_art" 6 (fun args ctx cc alt -> p49 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "np_mod" 9 (fun args ctx cc alt -> p50 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "gen_case" 4 (fun args ctx cc alt -> p51 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "regular_pres" 1 (fun args ctx cc alt -> p52 args.(0) ctx cc alt);
  Jit.install batch "user" "noun_plu" 2 (fun args ctx cc alt -> p53 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rel" 7 (fun args ctx cc alt -> p54 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "int_art" 7 (fun args ctx cc alt -> p55 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "poss_pron" 6 (fun args ctx cc alt -> p56 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "close" 4 (fun args ctx cc alt -> p57 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "myopen" 4 (fun args ctx cc alt -> p58 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "adv" 1 (fun args ctx cc alt -> p59 args.(0) ctx cc alt);
  Jit.install batch "user" "np_compls" 10 (fun args ctx cc alt -> p60 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "quantifier_pron" 3 (fun args ctx cc alt -> p61 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "sup_op" 2 (fun args ctx cc alt -> p62 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "no_args" 1 (fun args ctx cc alt -> p63 args.(0) ctx cc alt);
  Jit.install batch "user" "det" 4 (fun args ctx cc alt -> p64 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "terminator" 2 (fun args ctx cc alt -> p65 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "conj" 7 (fun args ctx cc alt -> p66 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "reduced_rel" 7 (fun args ctx cc alt -> p67 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "@" 5 (fun args ctx cc alt -> p68 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "chat_parser" 2 (fun args ctx cc alt -> p69 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "imperative" 5 (fun args ctx cc alt -> p70 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p71 args.(0) ctx cc alt);
  Jit.install batch "user" "name" 5 (fun args ctx cc alt -> p72 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "reduced_rel_conj" 8 (fun args ctx cc alt -> p73 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "rel_rest" 10 (fun args ctx cc alt -> p74 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "word" 1 (fun args ctx cc alt -> p75 args.(0) ctx cc alt);
  Jit.install batch "user" "prep_case" 1 (fun args ctx cc alt -> p76 args.(0) ctx cc alt);
  Jit.install batch "user" "rest_verb" 9 (fun args ctx cc alt -> p77 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "role" 3 (fun args ctx cc alt -> p78 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "verb_arg" 7 (fun args ctx cc alt -> p79 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "verb_type" 2 (fun args ctx cc alt -> p80 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "sentence" 5 (fun args ctx cc alt -> p81 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "comp_phrase" 6 (fun args ctx cc alt -> p82 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "have" 8 (fun args ctx cc alt -> p83 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "int_pron" 5 (fun args ctx cc alt -> p84 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "determinate_say" 2 (fun args ctx cc alt -> p85 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "anot" 3 (fun args ctx cc alt -> p86 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "poss_pron" 4 (fun args ctx cc alt -> p87 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "reduced_rel_rest" 10 (fun args ctx cc alt -> p88 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "verb_mods" 8 (fun args ctx cc alt -> p89 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "obj" 8 (fun args ctx cc alt -> p90 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "participle" 3 (fun args ctx cc alt -> p91 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "variable" 6 (fun args ctx cc alt -> p92 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "reduced_relative" 8 (fun args ctx cc alt -> p93 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "prep" 5 (fun args ctx cc alt -> p94 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "relative" 9 (fun args ctx cc alt -> p95 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "quantifier_pron" 6 (fun args ctx cc alt -> p96 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "terminal" 5 (fun args ctx cc alt -> p97 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "topic" 4 (fun args ctx cc alt -> p98 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "gen_marker" 4 (fun args ctx cc alt -> p99 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "yn_question" 5 (fun args ctx cc alt -> p100 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "wh" 9 (fun args ctx cc alt -> p101 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "adj_phrase" 6 (fun args ctx cc alt -> p102 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "number" 3 (fun args ctx cc alt -> p103 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "trace1" 2 (fun args ctx cc alt -> p104 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "empty" 1 (fun args ctx cc alt -> p105 args.(0) ctx cc alt);
  Jit.install batch "user" "neg" 6 (fun args ctx cc alt -> p106 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "quant_phrase" 7 (fun args ctx cc alt -> p107 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "be" 9 (fun args ctx cc alt -> p108 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "fronted_verb" 6 (fun args ctx cc alt -> p109 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "comp" 6 (fun args ctx cc alt -> p110 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "reduced_wh" 6 (fun args ctx cc alt -> p111 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "s" 6 (fun args ctx cc alt -> p112 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "rel_pron" 2 (fun args ctx cc alt -> p113 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "sup_adv" 5 (fun args ctx cc alt -> p114 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "ag_number" 2 (fun args ctx cc alt -> p115 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "root_form" 1 (fun args ctx cc alt -> p116 args.(0) ctx cc alt);
  Jit.install batch "user" "is_pp" 1 (fun args ctx cc alt -> p117 args.(0) ctx cc alt);
  Jit.install batch "user" "myplus" 3 (fun args ctx cc alt -> p118 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "prep" 1 (fun args ctx cc alt -> p119 args.(0) ctx cc alt);
  Jit.install batch "user" "noun_form" 3 (fun args ctx cc alt -> p120 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "participle" 7 (fun args ctx cc alt -> p121 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "determiner" 7 (fun args ctx cc alt -> p122 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "passive" 7 (fun args ctx cc alt -> p123 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "loc_pred" 5 (fun args ctx cc alt -> p124 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "an_s" 4 (fun args ctx cc alt -> p125 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "pre_adj" 5 (fun args ctx cc alt -> p126 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "possessive" 14 (fun args ctx cc alt -> p127 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) args.(11) args.(12) args.(13) ctx cc alt);
  Jit.install batch "user" "wh_question" 5 (fun args ctx cc alt -> p128 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "context_pron" 6 (fun args ctx cc alt -> p129 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "np_all" 1 (fun args ctx cc alt -> p130 args.(0) ctx cc alt);
  Jit.install batch "user" "conj" 1 (fun args ctx cc alt -> p131 args.(0) ctx cc alt);
  Jit.install batch "user" "noun_sin" 1 (fun args ctx cc alt -> p132 args.(0) ctx cc alt);
  Jit.install batch "user" "variable_q" 8 (fun args ctx cc alt -> p133 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "pred_rest" 9 (fun args ctx cc alt -> p134 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "is_trace" 1 (fun args ctx cc alt -> p135 args.(0) ctx cc alt);
  Jit.install batch "user" "s_all" 1 (fun args ctx cc alt -> p136 args.(0) ctx cc alt);
  Jit.install batch "user" "int_det" 6 (fun args ctx cc alt -> p137 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "rel_adj" 5 (fun args ctx cc alt -> p138 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "adj" 2 (fun args ctx cc alt -> p139 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "verb_args" 9 (fun args ctx cc alt -> p140 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "name" 1 (fun args ctx cc alt -> p141 args.(0) ctx cc alt);
  Jit.install batch "user" "comp_adv" 5 (fun args ctx cc alt -> p142 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "regular_past" 2 (fun args ctx cc alt -> p143 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "sup_adj" 2 (fun args ctx cc alt -> p144 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "whq" 8 (fun args ctx cc alt -> p145 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "advs" 7 (fun args ctx cc alt -> p146 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "conj" 9 (fun args ctx cc alt -> p147 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "rel_conj" 8 (fun args ctx cc alt -> p148 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "object" 8 (fun args ctx cc alt -> p149 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "verb_root" 1 (fun args ctx cc alt -> p150 args.(0) ctx cc alt);
  Jit.install batch "user" "subj_case" 1 (fun args ctx cc alt -> p151 args.(0) ctx cc alt);
  Jit.install batch "user" "adv_phrase" 7 (fun args ctx cc alt -> p152 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "pp" 8 (fun args ctx cc alt -> p153 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "question" 7 (fun args ctx cc alt -> p154 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "np_head0" 7 (fun args ctx cc alt -> p155 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "adj" 6 (fun args ctx cc alt -> p156 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "terminator" 5 (fun args ctx cc alt -> p157 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  ())
