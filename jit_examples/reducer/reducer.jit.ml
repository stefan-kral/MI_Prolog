[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let o5 = Jit.op2 "+"
let o7 = Jit.op2 "-"
let o9 = Jit.op2 "*"
let o11 = Jit.op2 "//"
let o13 = Jit.op2 "mod"
let o44 = Jit.op1 "-"
let r59 = Jit.find_ref "user" "atomic" 1
(* [+,-,*,//,mod] *)
let k187 : plTerm = (`List ((`Atom "+" : plTerm), [(`Atom "-" : plTerm); (`Atom "*" : plTerm); (`Atom "//" : plTerm); (`Atom "mod" : plTerm)]) : plTerm)
let r188 = Jit.find_ref "user" "member" 2
(* [<,>,=<,>=,=\=,=:=] *)
let k192 : plTerm = (`List ((`Atom "<" : plTerm), [(`Atom ">" : plTerm); (`Atom "=<" : plTerm); (`Atom ">=" : plTerm); (`Atom "=\\=" : plTerm); (`Atom "=:=" : plTerm)]) : plTerm)
(* [-] *)
let k199 : plTerm = (`List ((`Atom "-" : plTerm), []) : plTerm)
let k200 : int array = Jit.iota 18
(* user:t_redex/2: keys of arguments 2..2 *)
let k201 : Jit.clause_index = Jit.clause_index [|
  [| Some Jit.FK_cons |];
  [| Some Jit.FK_cons |];
  [| Some Jit.FK_cons |];
  [| Some Jit.FK_cons |];
  [| Some Jit.FK_cons |];
  [| Some Jit.FK_cons |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
  [| None |];
|]
(* [[]] *)
let k206 : plTerm = (`List ((`Nil () : plTerm), []) : plTerm)
(* [fac(3),quick([3,1,2])] *)
let k294 : plTerm = (`List ((`Compound1 ("fac", (`Int (Z.of_int (3)) : plTerm)) : plTerm), [(`Compound1 ("quick", (`List ((`Int (Z.of_int (3)) : plTerm), [(`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (2)) : plTerm)]) : plTerm)) : plTerm)]) : plTerm)
(* fac(3) *)
let k295 : plTerm = (`Compound1 ("fac", (`Int (Z.of_int (3)) : plTerm)) : plTerm)
(* [quick([3,1,2])] *)
let k296 : plTerm = (`List ((`Compound1 ("quick", (`List ((`Int (Z.of_int (3)) : plTerm), [(`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (2)) : plTerm)]) : plTerm)) : plTerm), []) : plTerm)



(* ==========================================================================
   user:currylist/3

   %% clause 0:  currylist([],V0,V0):-!.
   %% clause 1:  currylist([V1|V0],V2,V3):-curry(V1,V4),currylist(V0,V2,[V4|V3]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p0_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p0_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  currylist([],V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok1 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok1 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  currylist([V1|V0],V2,V3):-curry(V1,V4),currylist(V0,V2,[V4|V3]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p0_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p0_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p0_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p0_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: curry(V1,V4) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: currylist(V0,V2,[V4|V3]) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) ((Jit.cons v4 v3)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:curry/2

   %% clause 0:  curry(V0,V0):-(var(V0);atomic(V0)),!.
   %% clause 1:  curry([V2|V1],V0):-currylist(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p19_c1_k a0 ah at a1 ctx cc alt)) alt)
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> p19_c0 a0 a1 ctx cc alt

(* clause 0:  curry(V0,V0):-(var(V0);atomic(V0)),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p19_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 (ctx:pl_context) cc alt =
  (let kk58 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then kk58 alt else plFail alt)) alt in (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then kk58 alt else plFail alt)))

(* clause 1:  curry([V2|V1],V0):-currylist(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p19_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 v1) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: currylist(V1,V0,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p3_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p3_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p3_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok4 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok4 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok4 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p3_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_nil_b a2 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p3_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V2,V1,V0,V3) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p17_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p17_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p17_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p17_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p17_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p17_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok56 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  (match pl_deref a3 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok56 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok56 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p17_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p17_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  (match pl_deref a3 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_nil_b a3 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p17_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p17_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p17_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 v4 alt
  then flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: intersectv_3(V5,V2,V3,V1,V0,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p6_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p6_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p6_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p6_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p6_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p6_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p6_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok17 () =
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
  p6_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok17 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "<" : plTerm); ok17 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p6_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  p6_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom "<" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
  then flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V1,V2,V3,V4) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok19 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h18 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h18), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok19 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=" : plTerm); ok19 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p6_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h20 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h20), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom "=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 (Jit.cons v0 v4) alt
  then flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv(V1,V3,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok21 () =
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
  p6_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok21 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok21 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p6_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  p6_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
  then flush_wakeups (fun alt -> p6_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V3,V0,V1,V4) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersectv_list/3

   %% clause 0:  intersectv_list([],V0,V1):-V0=V1.
   %% clause 1:  intersectv_list([V1|V0],V2,V3):-intersectv(V1,V2,V4),intersectv_list(V0,V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p1_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p1_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p1_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p1_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p1_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p1_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_list([],V0,V1):-V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok3 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok3 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok3 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p1_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)

(* clause 1:  intersectv_list([V1|V0],V2,V3):-intersectv(V1,V2,V4),intersectv_list(V0,V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p1_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p1_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p1_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p1_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: intersectv(V1,V2,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersectv_list(V0,V4,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:notinv_2/2

   %% clause 0:  notinv_2([],V0).
   %% clause 1:  notinv_2([V2|V1],V0):-compare(V3,V0,V2),notinv_3(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p29_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p29_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p29_c0_k a0 a1 ctx cc alt)
  | #is_var -> p29_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p29_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p29_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p29_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p29_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  notinv_2([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok280 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok280 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok280 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p29_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  notinv_2([V2|V1],V0):-compare(V3,V0,V2),notinv_3(V3,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p29_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 v1) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p29_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p29_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V0,V2) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v0) (v2) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: notinv_3(V3,V0,V1) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:notinv_3/3

   %% clause 0:  notinv_3(<,V0,V1).
   %% clause 1:  notinv_3(>,V0,V1):-notinv_2(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p5_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p5_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "<" -> p5_c0_k a0 a1 a2 ctx cc alt | ">" -> p5_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  notinv_3(<,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok15 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok15 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "<" : plTerm); ok15 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p5_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "<" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  notinv_3(>,V0,V1):-notinv_2(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok16 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p5_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok16 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok16 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p5_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: notinv_2(V1,V0) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:notinv/2

   %% clause 0:  notinv(V1,V0):-notinv_2(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 ctx cc alt

(* clause 0:  notinv(V1,V0):-notinv_2(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p2_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p2_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: notinv_2(V0,V1) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:eval/4

   %% clause 0:  eval(+,V0,V1,V2):-V0 is V1+V2.
   %% clause 1:  eval(-,V0,V1,V2):-V0 is V1-V2.
   %% clause 2:  eval( *,V0,V1,V2):-V0 is V1*V2.
   %% clause 3:  eval(//,V0,V1,V2):-V0 is V1//V2.
   %% clause 4:  eval(mod,V0,V1,V2):-V0 is V1 mod V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c3_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c4_slow a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "mod" : plTerm); p4_c4_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "//" : plTerm); p4_c3_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "*" : plTerm); p4_c2_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "-" : plTerm); p4_c1_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "+" : plTerm); p4_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "*" -> p4_c2_k a0 a1 a2 a3 ctx cc alt | "+" -> p4_c0_k a0 a1 a2 a3 ctx cc alt | "-" -> p4_c1_k a0 a1 a2 a3 ctx cc alt | "//" -> p4_c3_k a0 a1 a2 a3 ctx cc alt | "mod" -> p4_c4_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  eval(+,V0,V1,V2):-V0 is V1+V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: + *)
  let[@local] ok6 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c0_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "+" || Stdlib.String.equal a "+" then ok6 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "+" : plTerm); ok6 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: + *)
and p4_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom "+" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1+V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o5 Jit.me_is v1 v2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))

(* clause 1:  eval(-,V0,V1,V2):-V0 is V1-V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: - *)
  let[@local] ok8 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c1_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "-" || Stdlib.String.equal a "-" then ok8 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "-" : plTerm); ok8 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: - *)
and p4_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom "-" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p4_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1-V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_sub (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o7 Jit.me_is v1 v2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))

(* clause 2:  eval( *,V0,V1,V2):-V0 is V1*V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: * *)
  let[@local] ok10 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c2_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "*" || Stdlib.String.equal a "*" then ok10 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "*" : plTerm); ok10 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: * *)
and p4_c2_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom "*" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p4_c2_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_mul (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o9 Jit.me_is v1 v2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))

(* clause 3:  eval(//,V0,V1,V2):-V0 is V1//V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c3_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: // *)
  let[@local] ok12 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c3_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "//" || Stdlib.String.equal a "//" then ok12 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "//" : plTerm); ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: // *)
and p4_c3_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom "//" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p4_c3_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1//V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o11 Jit.me_is v1 v2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))

(* clause 4:  eval(mod,V0,V1,V2):-V0 is V1 mod V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: mod *)
  let[@local] ok14 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c4_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "mod" || Stdlib.String.equal a "mod" then ok14 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "mod" : plTerm); ok14 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: mod *)
and p4_c4_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom "mod" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p4_c4_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1 mod V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o13 Jit.me_is v1 v2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))


(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p7_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p7_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p7_c0_k a0 a1 a2 ctx cc alt | ">" -> p7_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok22 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok22 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=" : plTerm); ok22 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p7_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok23 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok23 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok23 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p7_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V1) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p33_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p33_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p33_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v2 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p33_c0_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p33_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: inv_2(V3,V2,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p8_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p8_c0_k a0 a1 ctx cc alt)
  | #is_var -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p8_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p8_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p8_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p8_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok24 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok24 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok24 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p8_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p8_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p8_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 v2) alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p8_c1_body v3 v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V3,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v3) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: subsetv_2(V4,V3,V2,V0) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v4) (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p31 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p31_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p31_c1_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p31_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p31_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p31_c0_k a0 a1 a2 a3 ctx cc alt | ">" -> p31_c1_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p31_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok281 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c0_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok281 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=" : plTerm); ok281 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p31_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom "=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv(V1,V2) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p31_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok282 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c1_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok282 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok282 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p31_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p31_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p31_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv([V0|V1],V2) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v0 v1)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:concatenate/3

   %% clause 0:  concatenate([],V0,V0).
   %% clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p12_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p12_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p12_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p12_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p12_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p12_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  concatenate([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok34 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok34 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok34 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p12_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p12_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h35 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h35), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p12_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p12_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p12_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h36 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h36), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p12_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 (Jit.cons v1 v3) alt
  then flush_wakeups (fun alt -> p12_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p12_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: concatenate(V0,V2,V3) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:eval1/3

   %% clause 0:  eval1(-,V0,V1):-V0 is-V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Atom "-" : plTerm); p14_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p14_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "-" -> p14_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  eval1(-,V0,V1):-V0 is-V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: - *)
  let[@local] ok45 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p14_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "-" || Stdlib.String.equal a "-" then ok45 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "-" : plTerm); ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: - *)
and p14_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p14_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "-" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p14_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0 is-V1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_neg (Jit.int_of v1)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op1_leaf o44 Jit.me_is v1) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))


(* ==========================================================================
   user:relop/3

   %% clause 0:  relop(<,V0,V1):-V0<V1.
   %% clause 1:  relop(>,V0,V1):-V0>V1.
   %% clause 2:  relop(=<,V0,V1):-V0=<V1.
   %% clause 3:  relop(>=,V0,V1):-V0>=V1.
   %% clause 4:  relop(=\=,V0,V1):-V0=\=V1.
   %% clause 5:  relop(=:=,V0,V1):-V0=:=V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c5_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "=:=" : plTerm); p25_c5_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=\\=" : plTerm); p25_c4_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom ">=" : plTerm); p25_c3_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=<" : plTerm); p25_c2_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom ">" : plTerm); p25_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p25_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c5 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "<" -> p25_c0_k a0 a1 a2 ctx cc alt | "=:=" -> p25_c5_k a0 a1 a2 ctx cc alt | "=<" -> p25_c2_k a0 a1 a2 ctx cc alt | "=\\=" -> p25_c4_k a0 a1 a2 ctx cc alt | ">" -> p25_c1_k a0 a1 a2 ctx cc alt | ">=" -> p25_c3_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  relop(<,V0,V1):-V0<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok262 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok262 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "<" : plTerm); ok262 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p25_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "<" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0<V1 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v0) (Jit.int_of v1) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v0 v1 then cc alt else plFail alt))

(* clause 1:  relop(>,V0,V1):-V0>V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok263 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok263 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok263 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p25_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v0) (Jit.int_of v1) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v0 v1 then cc alt else plFail alt))

(* clause 2:  relop(=<,V0,V1):-V0=<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: =< *)
  let[@local] ok264 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c2_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=<" || Stdlib.String.equal a "=<" then ok264 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=<" : plTerm); ok264 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: =< *)
and p25_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "=<" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c2_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c2_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v0) (Jit.int_of v1) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v0 v1 then cc alt else plFail alt))

(* clause 3:  relop(>=,V0,V1):-V0>=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: >= *)
  let[@local] ok265 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c3_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">=" || Stdlib.String.equal a ">=" then ok265 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">=" : plTerm); ok265 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: >= *)
and p25_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom ">=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c3_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c3_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0>=V1 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v1) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v1 then cc alt else plFail alt))

(* clause 4:  relop(=\=,V0,V1):-V0=\=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: =\= *)
  let[@local] ok266 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c4_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=\\=" || Stdlib.String.equal a "=\\=" then ok266 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=\\=" : plTerm); ok266 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: =\= *)
and p25_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c4_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "=\\=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c4_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c4_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=\=V1 => inline_compare(int_fast_path) *)
      (match Jit.z_ne (Jit.int_of v0) (Jit.int_of v1) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_NEQ_2 (<>) v0 v1 then cc alt else plFail alt))

(* clause 5:  relop(=:=,V0,V1):-V0=:=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: =:= *)
  let[@local] ok267 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c5_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=:=" || Stdlib.String.equal a "=:=" then ok267 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=:=" : plTerm); ok267 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: =:= *)
and p25_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "=:=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c5_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c5_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=:=V1 => inline_compare(int_fast_path) *)
      (match Jit.z_eq (Jit.int_of v0) (Jit.int_of v1) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_EQ_2 (=) v0 v1 then cc alt else plFail alt))


(* ==========================================================================
   user:t_def/3

   %% clause 0:  t_def(fac,[V0],cond(V0=0,1,V0*fac(V0-1))).
   %% clause 1:  t_def(quick,[V0],cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0)))))).
   %% clause 2:  t_def(quick2,[V0],append(quick(hd(V0)),quick(tl(V0)))).
   %% clause 3:  t_def(split,[V1,V0],cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0)))))).
   %% clause 4:  t_def(inserthead,[V1,V0],[[V1|hd(V0)]|tl(V0)]).
   %% clause 5:  t_def(inserttail,[V1,V0],[hd(V0),V1|tl(V0)]).
   %% clause 6:  t_def(append,[V1,V0],cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)])).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p37 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c6_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "append" : plTerm); p37_c6_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "inserttail" : plTerm); p37_c5_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "inserthead" : plTerm); p37_c4_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "split" : plTerm); p37_c3_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "quick2" : plTerm); p37_c2_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "quick" : plTerm); p37_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "fac" : plTerm); p37_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p37_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "append" -> p37_c6_k a0 a1 a2 ctx cc alt | "fac" -> p37_c0_k a0 a1 a2 ctx cc alt | "inserthead" -> p37_c4_k a0 a1 a2 ctx cc alt | "inserttail" -> p37_c5_k a0 a1 a2 ctx cc alt | "quick" -> p37_c1_k a0 a1 a2 ctx cc alt | "quick2" -> p37_c2_k a0 a1 a2 ctx cc alt | "split" -> p37_c3_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  t_def(fac,[V0],cond(V0=0,1,V0*fac(V0-1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: fac *)
  let[@local] ok308 () =
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t297 = tail_of_CONS c in
        ((Jit.match_nil t297), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x298 = xs.(0) in let x301 = xs.(1) in let x302 = xs.(2) in
        let st = match pl_deref x298 with
          | `Compound2 ("=", x299, x300) ->
              (match Jit.unify_sync v0 x299 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_small_int x300 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0)))
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_small_int x301 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x302 with
          | `Compound2 ("*", x303, x304) ->
              (match Jit.unify_sync v0 x303 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x304 with
                | `Compound1 ("fac", x305) ->
                    (match pl_deref x305 with
                      | `Pair (x306, x307) ->
                          (match Jit.unify_sync v0 x306 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x307 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "-" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "fac" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "*" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "fac" || Stdlib.String.equal a "fac" then ok308 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "fac" : plTerm); ok308 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: fac *)
and p37_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t309 = tail_of_CONS c in
        ((Jit.match_nil t309), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x310 = xs.(0) in let x313 = xs.(1) in let x314 = xs.(2) in
        let st = match pl_deref x310 with
          | `Compound2 ("=", x311, x312) ->
              (match Jit.unify_sync v0 x311 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_small_int x312 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0)))
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_small_int x313 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x314 with
          | `Compound2 ("*", x315, x316) ->
              (match Jit.unify_sync v0 x315 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x316 with
                | `Compound1 ("fac", x317) ->
                    (match pl_deref x317 with
                      | `Pair (x318, x319) ->
                          (match Jit.unify_sync v0 x318 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x319 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "-" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "fac" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "*" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Atom "fac" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v0 Jit.nil) alt
     && Jit.unify_b a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  t_def(quick,[V0],cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: quick *)
  let[@local] ok337 () =
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t320 = tail_of_CONS c in
        ((Jit.match_nil t320), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x321 = xs.(0) in let x324 = xs.(1) in let x325 = xs.(2) in
        let st = match pl_deref x321 with
          | `Compound2 ("=", x322, x323) ->
              (match Jit.unify_sync v0 x322 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x323)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x324 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x325 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x326 = xs.(0) in let x330 = xs.(1) in let x331 = xs.(2) in
              let st = match pl_deref x326 with
                | `Compound2 ("=", x327, x329) ->
                    (let st = match pl_deref x327 with
                      | `Compound1 ("tl", x328) ->
                          (Jit.unify_sync v0 x328)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil x329)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x330 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x331 with
                | `Compound1 ("quick2", x332) ->
                    (match pl_deref x332 with
                      | `Compound2 ("split", x333, x335) ->
                          (let st = match pl_deref x333 with
                            | `Compound1 ("hd", x334) ->
                                (Jit.unify_sync v0 x334)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x335 with
                            | `Compound1 ("tl", x336) ->
                                (Jit.unify_sync v0 x336)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "quick2" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "quick" || Stdlib.String.equal a "quick" then ok337 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "quick" : plTerm); ok337 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: quick *)
and p37_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t338 = tail_of_CONS c in
        ((Jit.match_nil t338), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x339 = xs.(0) in let x342 = xs.(1) in let x343 = xs.(2) in
        let st = match pl_deref x339 with
          | `Compound2 ("=", x340, x341) ->
              (match Jit.unify_sync v0 x340 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x341)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x342 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x343 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x344 = xs.(0) in let x348 = xs.(1) in let x349 = xs.(2) in
              let st = match pl_deref x344 with
                | `Compound2 ("=", x345, x347) ->
                    (let st = match pl_deref x345 with
                      | `Compound1 ("tl", x346) ->
                          (Jit.unify_sync v0 x346)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil x347)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x348 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x349 with
                | `Compound1 ("quick2", x350) ->
                    (match pl_deref x350 with
                      | `Compound2 ("split", x351, x353) ->
                          (let st = match pl_deref x351 with
                            | `Compound1 ("hd", x352) ->
                                (Jit.unify_sync v0 x352)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x353 with
                            | `Compound1 ("tl", x354) ->
                                (Jit.unify_sync v0 x354)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "quick2" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Atom "quick" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v0 Jit.nil) alt
     && Jit.unify_b a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  t_def(quick2,[V0],append(quick(hd(V0)),quick(tl(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: quick2 *)
  let[@local] ok362 () =
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t355 = tail_of_CONS c in
        ((Jit.match_nil t355), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x356, x359) ->
        (let st = match pl_deref x356 with
          | `Compound1 ("quick", x357) ->
              (match pl_deref x357 with
                | `Compound1 ("hd", x358) ->
                    (Jit.unify_sync v0 x358)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x359 with
          | `Compound1 ("quick", x360) ->
              (match pl_deref x360 with
                | `Compound1 ("tl", x361) ->
                    (Jit.unify_sync v0 x361)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "quick2" || Stdlib.String.equal a "quick2" then ok362 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "quick2" : plTerm); ok362 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: quick2 *)
and p37_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t363 = tail_of_CONS c in
        ((Jit.match_nil t363), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x364, x367) ->
        (let st = match pl_deref x364 with
          | `Compound1 ("quick", x365) ->
              (match pl_deref x365 with
                | `Compound1 ("hd", x366) ->
                    (Jit.unify_sync v0 x366)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x367 with
          | `Compound1 ("quick", x368) ->
              (match pl_deref x368 with
                | `Compound1 ("tl", x369) ->
                    (Jit.unify_sync v0 x369)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Atom "quick2" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v0 Jit.nil) alt
     && Jit.unify_b a2 ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  t_def(split,[V1,V0],cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: split *)
  let[@local] ok399 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t370 = tail_of_CONS c in
        let st, v0 = match pl_deref t370 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t371 = tail_of_CONS c in
              ((Jit.match_nil t371), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x372 = xs.(0) in let x375 = xs.(1) in let x380 = xs.(2) in
        let st = match pl_deref x372 with
          | `Compound2 ("=", x373, x374) ->
              (match Jit.unify_sync v0 x373 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x374)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x375 with
          | #is_CONS as c ->
              (let h376 = head_of_CONS c and t379 = tail_of_CONS c in
              let st = match pl_deref h376 with
                | #is_CONS as c ->
                    (let h377 = head_of_CONS c and t378 = tail_of_CONS c in
                    match Jit.unify_sync v1 h377 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil t378)
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil t379)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x380 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x381 = xs.(0) in let x385 = xs.(1) in let x392 = xs.(2) in
              let st = match pl_deref x381 with
                | `Compound2 ("=<", x382, x384) ->
                    (let st = match pl_deref x382 with
                      | `Compound1 ("hd", x383) ->
                          (Jit.unify_sync v0 x383)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x384)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x385 with
                | `Compound2 ("inserthead", x386, x388) ->
                    (let st = match pl_deref x386 with
                      | `Compound1 ("hd", x387) ->
                          (Jit.unify_sync v0 x387)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x388 with
                      | `Compound2 ("split", x389, x390) ->
                          (match Jit.unify_sync v1 x389 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x390 with
                            | `Compound1 ("tl", x391) ->
                                (Jit.unify_sync v0 x391)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserthead" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x392 with
                | `Compound2 ("inserttail", x393, x395) ->
                    (let st = match pl_deref x393 with
                      | `Compound1 ("hd", x394) ->
                          (Jit.unify_sync v0 x394)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x395 with
                      | `Compound2 ("split", x396, x397) ->
                          (match Jit.unify_sync v1 x396 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x397 with
                            | `Compound1 ("tl", x398) ->
                                (Jit.unify_sync v0 x398)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserttail" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "split" || Stdlib.String.equal a "split" then ok399 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "split" : plTerm); ok399 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: split *)
and p37_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t400 = tail_of_CONS c in
        let st, v0 = match pl_deref t400 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t401 = tail_of_CONS c in
              ((Jit.match_nil t401), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x402 = xs.(0) in let x405 = xs.(1) in let x410 = xs.(2) in
        let st = match pl_deref x402 with
          | `Compound2 ("=", x403, x404) ->
              (match Jit.unify_sync v0 x403 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x404)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x405 with
          | #is_CONS as c ->
              (let h406 = head_of_CONS c and t409 = tail_of_CONS c in
              let st = match pl_deref h406 with
                | #is_CONS as c ->
                    (let h407 = head_of_CONS c and t408 = tail_of_CONS c in
                    match Jit.unify_sync v1 h407 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil t408)
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil t409)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x410 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x411 = xs.(0) in let x415 = xs.(1) in let x422 = xs.(2) in
              let st = match pl_deref x411 with
                | `Compound2 ("=<", x412, x414) ->
                    (let st = match pl_deref x412 with
                      | `Compound1 ("hd", x413) ->
                          (Jit.unify_sync v0 x413)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x414)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x415 with
                | `Compound2 ("inserthead", x416, x418) ->
                    (let st = match pl_deref x416 with
                      | `Compound1 ("hd", x417) ->
                          (Jit.unify_sync v0 x417)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x418 with
                      | `Compound2 ("split", x419, x420) ->
                          (match Jit.unify_sync v1 x419 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x420 with
                            | `Compound1 ("tl", x421) ->
                                (Jit.unify_sync v0 x421)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserthead" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x422 with
                | `Compound2 ("inserttail", x423, x425) ->
                    (let st = match pl_deref x423 with
                      | `Compound1 ("hd", x424) ->
                          (Jit.unify_sync v0 x424)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x425 with
                      | `Compound2 ("split", x426, x427) ->
                          (match Jit.unify_sync v1 x426 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x427 with
                            | `Compound1 ("tl", x428) ->
                                (Jit.unify_sync v0 x428)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserttail" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "split" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) alt
     && Jit.unify_b a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  t_def(inserthead,[V1,V0],[[V1|hd(V0)]|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: inserthead *)
  let[@local] ok437 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t429 = tail_of_CONS c in
        let st, v0 = match pl_deref t429 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t430 = tail_of_CONS c in
              ((Jit.match_nil t430), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h431 = head_of_CONS c and t435 = tail_of_CONS c in
        let st = match pl_deref h431 with
          | #is_CONS as c ->
              (let h432 = head_of_CONS c and t433 = tail_of_CONS c in
              match Jit.unify_sync v1 h432 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t433 with
                | `Compound1 ("hd", x434) ->
                    (Jit.unify_sync v0 x434)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t435 with
          | `Compound1 ("tl", x436) ->
              (Jit.unify_sync v0 x436)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "inserthead" || Stdlib.String.equal a "inserthead" then ok437 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "inserthead" : plTerm); ok437 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: inserthead *)
and p37_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t438 = tail_of_CONS c in
        let st, v0 = match pl_deref t438 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t439 = tail_of_CONS c in
              ((Jit.match_nil t439), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h440 = head_of_CONS c and t444 = tail_of_CONS c in
        let st = match pl_deref h440 with
          | #is_CONS as c ->
              (let h441 = head_of_CONS c and t442 = tail_of_CONS c in
              match Jit.unify_sync v1 h441 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t442 with
                | `Compound1 ("hd", x443) ->
                    (Jit.unify_sync v0 x443)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t444 with
          | `Compound1 ("tl", x445) ->
              (Jit.unify_sync v0 x445)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "inserthead" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) alt
     && Jit.unify_b a2 (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm)) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  t_def(inserttail,[V1,V0],[hd(V0),V1|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: inserttail *)
  let[@local] ok454 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t446 = tail_of_CONS c in
        let st, v0 = match pl_deref t446 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t447 = tail_of_CONS c in
              ((Jit.match_nil t447), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h448 = head_of_CONS c and t450 = tail_of_CONS c in
        let st = match pl_deref h448 with
          | `Compound1 ("hd", x449) ->
              (Jit.unify_sync v0 x449)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t450 with
          | #is_CONS as c ->
              (let h451 = head_of_CONS c and t452 = tail_of_CONS c in
              match Jit.unify_sync v1 h451 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t452 with
                | `Compound1 ("tl", x453) ->
                    (Jit.unify_sync v0 x453)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "inserttail" || Stdlib.String.equal a "inserttail" then ok454 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "inserttail" : plTerm); ok454 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: inserttail *)
and p37_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t455 = tail_of_CONS c in
        let st, v0 = match pl_deref t455 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t456 = tail_of_CONS c in
              ((Jit.match_nil t456), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h457 = head_of_CONS c and t459 = tail_of_CONS c in
        let st = match pl_deref h457 with
          | `Compound1 ("hd", x458) ->
              (Jit.unify_sync v0 x458)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t459 with
          | #is_CONS as c ->
              (let h460 = head_of_CONS c and t461 = tail_of_CONS c in
              match Jit.unify_sync v1 h460 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t461 with
                | `Compound1 ("tl", x462) ->
                    (Jit.unify_sync v0 x462)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "inserttail" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) alt
     && Jit.unify_b a2 (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  t_def(append,[V1,V0],cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: append *)
  let[@local] ok476 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t463 = tail_of_CONS c in
        let st, v0 = match pl_deref t463 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t464 = tail_of_CONS c in
              ((Jit.match_nil t464), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x465 = xs.(0) in let x468 = xs.(1) in let x469 = xs.(2) in
        let st = match pl_deref x465 with
          | `Compound2 ("=", x466, x467) ->
              (match Jit.unify_sync v1 x466 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x467)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x468 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x469 with
          | #is_CONS as c ->
              (let h470 = head_of_CONS c and t472 = tail_of_CONS c in
              let st = match pl_deref h470 with
                | `Compound1 ("hd", x471) ->
                    (Jit.unify_sync v1 x471)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t472 with
                | `Compound2 ("append", x473, x475) ->
                    (let st = match pl_deref x473 with
                      | `Compound1 ("tl", x474) ->
                          (Jit.unify_sync v1 x474)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x475)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "append" 2)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "append" || Stdlib.String.equal a "append" then ok476 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "append" : plTerm); ok476 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: append *)
and p37_c6_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t477 = tail_of_CONS c in
        let st, v0 = match pl_deref t477 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t478 = tail_of_CONS c in
              ((Jit.match_nil t478), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x479 = xs.(0) in let x482 = xs.(1) in let x483 = xs.(2) in
        let st = match pl_deref x479 with
          | `Compound2 ("=", x480, x481) ->
              (match Jit.unify_sync v1 x480 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x481)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x482 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x483 with
          | #is_CONS as c ->
              (let h484 = head_of_CONS c and t486 = tail_of_CONS c in
              let st = match pl_deref h484 with
                | `Compound1 ("hd", x485) ->
                    (Jit.unify_sync v1 x485)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t486 with
                | `Compound2 ("append", x487, x489) ->
                    (let st = match pl_deref x487 with
                      | `Compound1 ("tl", x488) ->
                          (Jit.unify_sync v1 x488)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x489)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "append" 2)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "append" : plTerm) alt
     && Jit.unify_b a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) alt
     && Jit.unify_b a2 ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p32 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p32_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p32_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p32_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p32_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p32_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p32_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p32_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p32_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p32_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok283 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok283 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok283 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p32_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p32_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p32_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p32_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p32_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p32_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p32_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V2,V1,V0,V3) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p39 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p39_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p39_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p39_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p39_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p39_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p39_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p39_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p39_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok494 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h492 = head_of_CONS c and t493 = tail_of_CONS c in
        match Jit.unify_sync v0 h492 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t493)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok494 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok494 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p39_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p39_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h495 = head_of_CONS c and t496 = tail_of_CONS c in
        match Jit.unify_sync v0 h495 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t496)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 (Jit.cons v0 v1) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p39_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p39_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p39_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p39_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 v4 alt
  then flush_wakeups (fun alt -> p39_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p39_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: unionv_3(V5,V2,V3,V1,V0,V4) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p27 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p27_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p27_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p27_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p27_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p27_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p27_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p27_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok270 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h269 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h269), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok270 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "<" : plTerm); ok270 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p27_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h271 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h271), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom "<" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 (Jit.cons v0 v4) alt
  then flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V1,V2,V3,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok273 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h272 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h272), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok273 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=" : plTerm); ok273 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p27_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h274 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h274), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom "=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 (Jit.cons v0 v4) alt
  then flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv(V1,V3,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok276 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V2|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h275 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h275), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok276 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok276 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p27_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V2|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h277 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h277), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 (Jit.cons v2 v4) alt
  then flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V3,V0,V1,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_vars/2

   %% clause 0:  t_vars(V0,[[V0]]):-var(V0),!.
   %% clause 1:  t_vars(V0,[[]]):-atomic(V0),!.
   %% clause 2:  t_vars([V0],[[]]):-atomic(V0),!.
   %% clause 3:  t_vars([V6|V5],[V4,[V1|V0],[V3|V2]]):-t_vars(V6,[V1|V0]),t_vars(V5,[V3|V2]),unionv(V1,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p22_c3_slow a0 a1 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in  let ah = v6 and at = v5 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p22_c3_k a0 ah at a1 ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = v0 and at = Jit.nil in Jit.bind_plain v (`Cons (ah, at) : plTerm); p22_c2_k a0 ah at a1 ctx cc alt)) alt)) alt)
  | #is_var -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Cons (ah, at) -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p22_c3_k a0 ah at a1 ctx cc alt) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p22_c3_k a0 ah at a1 ctx cc alt) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p22_c3_k a0 ah at a1 ctx cc alt) alt)) alt)) alt))
  | _ -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  t_vars(V0,[[V0]]):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [[V0]] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h202 = head_of_CONS c and t205 = tail_of_CONS c in
        let st = match pl_deref h202 with
          | #is_CONS as c ->
              (let h203 = head_of_CONS c and t204 = tail_of_CONS c in
              match Jit.unify_sync v0 h203 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil t204)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v0 Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t205)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil) alt
  then flush_wakeups (fun alt -> p22_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 1:  t_vars(V0,[[]]):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k206 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 k206 alt
  then flush_wakeups (fun alt -> p22_c1_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 2:  t_vars([V0],[[]]):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c2_slow a0 a1 ctx cc alt in
  (* arg 1: [V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t207 = tail_of_CONS c in
        ((Jit.match_nil t207), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k206 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c2_body v0 ctx cc alt
(* fast path, the first argument known from the index: [V0] *)
and p22_c2_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p22_c2_slow a0 a1 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [] *)
  let[@local] ok208 () =
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k206 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c2_body v0 ctx cc alt in
  (match pl_deref at with
   | `Nil _ -> ok208 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok208 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (Jit.cons v0 Jit.nil) alt
     && Jit.unify_b a1 k206 alt
  then flush_wakeups (fun alt -> p22_c2_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 3:  t_vars([V6|V5],[V4,[V1|V0],[V3|V2]]):-t_vars(V6,[V1|V0]),t_vars(V5,[V3|V2]),unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c3_slow a0 a1 ctx cc alt in
  (* arg 1: [V6|V5] *)
  let st, v6, v5 = match pl_deref a0 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V4,[V1|V0],[V3|V2]] *)
  let st, v4, v1, v0, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t209 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t209 with
          | #is_CONS as c ->
              (let h210 = head_of_CONS c and t211 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h210 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t211 with
                | #is_CONS as c ->
                    (let h212 = head_of_CONS c and t213 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h212 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    ((Jit.match_nil t213), v3, v2))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v1, v0, v3, v2))
          | `V _ as v ->
              let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in Jit.bind_plain v (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt
(* fast path, the first argument known from the index: [V6|V5] *)
and p22_c3_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p22_c3_slow a0 a1 ctx cc alt in
  (* arg 1, head: V6 *)
  let v6 = ah in
  (* arg 1, tail: V5 *)
  let v5 = at in
  (* arg 2: [V4,[V1|V0],[V3|V2]] *)
  let st, v4, v1, v0, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t214 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t214 with
          | #is_CONS as c ->
              (let h215 = head_of_CONS c and t216 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h215 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t216 with
                | #is_CONS as c ->
                    (let h217 = head_of_CONS c and t218 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h217 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    ((Jit.match_nil t218), v3, v2))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v1, v0, v3, v2))
          | `V _ as v ->
              let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in Jit.bind_plain v (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) and v3 = plFreeVarWithID (id + 5) and v2 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 (Jit.cons v6 v5) alt
     && Jit.unify_b a1 (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))) alt
  then flush_wakeups (fun alt -> p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c3_body v6 v5 v4 v1 v0 v3 v2 (ctx:pl_context) cc alt =
  (* jit: t_vars(V6,[V1|V0]) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v6) ((Jit.cons v1 v0)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_vars(V5,[V3|V2]) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v5) ((Jit.cons v3 v2)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: unionv(V1,V3,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:t_trans/4

   %% clause 0:  t_trans(V0,V1,V2,[V1|k]):-(atomic(V1);var(V1),V1\==V0),!.
   %% clause 1:  t_trans(V0,V1,V2,i):-V0==V1,!.
   %% clause 2:  t_trans(V0,V1,[V3|V2],[V1|k]):-notinv(V0,V3).
   %% clause 3:  t_trans(V0,[V2|V1],[V5,V3,V4],V6):-V3=[V8|V13],V4=[V7|V12],(atom(V1);V12=[V11,[V9|V10]],V9\==[]),t_rule1(V0,V1,V7,V4,V2,V8,V3,V6).
   %% clause 4:  t_trans(V0,[V3,V2|V1],[V6,V4,V5],V7):-V4=[V10|V16],V5=[V15,V9,V14],V14=[V13|V12],V9=[V8|V11],t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c1_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c2_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c3_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c4_slow a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p23_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  t_trans(V0,V1,V2,[V1|k]):-(atomic(V1);var(V1),V1\==V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h220 = head_of_CONS c and t221 = tail_of_CONS c in
        match Jit.unify_sync v1 h220 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom t221 (`Atom "k" : plTerm) "k")
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v1 (`Atom "k" : plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p23_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 (Jit.cons v1 (`Atom "k" : plTerm)) alt
  then flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk219 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (* jit: V1\==V0 => inline_test *)
      (if (plTermCompare (v1) (v0) <> 0) then kk219 alt else plFail alt)) alt else plFail alt)) alt in (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then kk219 alt else plFail alt)))

(* clause 1:  t_trans(V0,V1,V2,i):-V0==V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: i *)
  (match pl_deref a3 with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then p23_c1_body v0 v1 v2 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "i" : plTerm); p23_c1_body v0 v1 v2 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 (`Atom "i" : plTerm) alt
  then flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0==V1 => inline_test *)
      (if (plTermCompare (v0) (v1) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 2:  t_trans(V0,V1,[V3|V2],[V1|k]):-notinv(V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V3|V2] *)
  let st, v3, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h222 = head_of_CONS c and t223 = tail_of_CONS c in
        match Jit.unify_sync v1 h222 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom t223 (`Atom "k" : plTerm) "k")
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v1 (`Atom "k" : plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p23_c2_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 (Jit.cons v3 v2) alt
     && Jit.unify_b a3 (Jit.cons v1 (`Atom "k" : plTerm)) alt
  then flush_wakeups (fun alt -> p23_c2_body v0 v1 v3 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  t_trans(V0,[V2|V1],[V5,V3,V4],V6):-V3=[V8|V13],V4=[V7|V12],(atom(V1);V12=[V11,[V9|V10]],V9\==[]),t_rule1(V0,V1,V7,V4,V2,V8,V3,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c3_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [V5,V3,V4] *)
  let st, v5, v3, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v5 = head_of_CONS c and t228 = tail_of_CONS c in
        let st, v3, v4 = match pl_deref t228 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t229 = tail_of_CONS c in
              let st, v4 = match pl_deref t229 with
                | #is_CONS as c ->
                    (let v4 = head_of_CONS c and t230 = tail_of_CONS c in
                    ((Jit.match_nil t230), v4))
                | `V _ as v ->
                    let v4 = plFreshVar () in Jit.bind_plain v (Jit.cons v4 Jit.nil); (Ok, v4)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v3, v4))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v4 Jit.nil)); (Ok, v3, v4)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v5, v3, v4))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v5 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))); (Ok, v5, v3, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V6 *)
  let v6 = a3 in
  p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (Jit.cons v2 v1) alt
     && Jit.unify_b a2 (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))) alt
     && Jit.unify_b a3 v6 alt
  then flush_wakeups (fun alt -> p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c3_body v0 v2 v1 v5 v3 v4 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v10 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v7 = plFreeVarWithID (id + 4) and v13 = plFreeVarWithID (id + 5) and v8 = plFreeVarWithID (id + 6) in 
  (let kk227 = (fun alt ->
      (let kk226 = (fun alt ->
      (let kk224 = (fun alt ->
      (* jit: t_rule1(V0,V1,V7,V4,V2,V8,V3,V6) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v0) (v1) (v7) (v4) (v2) (v8) (v3) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> (let kk225 = (fun alt ->
      (* jit: V9\==[] => inline_test *)
      (if (plTermCompare (v9) (Jit.nil) <> 0) then kk224 alt else plFail alt)) in (* jit: V12=[V11,[V9|V10]] => inline_unify *)
      (if pl_unify v12 (Jit.cons v11 (Jit.cons (Jit.cons v9 v10) Jit.nil)) ctx alt then (match !pending_wakeups with [] -> kk225 alt | _ -> flush_wakeups kk225 alt) else plFail alt))) alt in (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then kk224 alt else plFail alt)))) in (* jit: V4=[V7|V12] => inline_unify *)
      (if pl_unify v4 (Jit.cons v7 v12) ctx alt then (match !pending_wakeups with [] -> kk226 alt | _ -> flush_wakeups kk226 alt) else plFail alt))) in (* jit: V3=[V8|V13] => inline_unify *)
      (if pl_unify v3 (Jit.cons v8 v13) ctx alt then (match !pending_wakeups with [] -> kk227 alt | _ -> flush_wakeups kk227 alt) else plFail alt))

(* clause 4:  t_trans(V0,[V3,V2|V1],[V6,V4,V5],V7):-V4=[V10|V16],V5=[V15,V9,V14],V14=[V13|V12],V9=[V8|V11],t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t235 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t235 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [V6,V4,V5] *)
  let st, v6, v4, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v6 = head_of_CONS c and t236 = tail_of_CONS c in
        let st, v4, v5 = match pl_deref t236 with
          | #is_CONS as c ->
              (let v4 = head_of_CONS c and t237 = tail_of_CONS c in
              let st, v5 = match pl_deref t237 with
                | #is_CONS as c ->
                    (let v5 = head_of_CONS c and t238 = tail_of_CONS c in
                    ((Jit.match_nil t238), v5))
                | `V _ as v ->
                    let v5 = plFreshVar () in Jit.bind_plain v (Jit.cons v5 Jit.nil); (Ok, v5)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v4, v5))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v4 (Jit.cons v5 Jit.nil)); (Ok, v4, v5)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v6, v4, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))); (Ok, v6, v4, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V7 *)
  let v7 = a3 in
  p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v6 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (Jit.cons v3 (Jit.cons v2 v1)) alt
     && Jit.unify_b a2 (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))) alt
     && Jit.unify_b a3 v7 alt
  then flush_wakeups (fun alt -> p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v11 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) and v13 = plFreeVarWithID (id + 3) and v14 = plFreeVarWithID (id + 4) and v9 = plFreeVarWithID (id + 5) and v15 = plFreeVarWithID (id + 6) and v16 = plFreeVarWithID (id + 7) and v10 = plFreeVarWithID (id + 8) in 
  (let kk234 = (fun alt ->
      (let kk233 = (fun alt ->
      (let kk232 = (fun alt ->
      (let kk231 = (fun alt ->
      (* jit: t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v2) (v8) (v9) (v3) (v10) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=[V8|V11] => inline_unify *)
      (if pl_unify v9 (Jit.cons v8 v11) ctx alt then (match !pending_wakeups with [] -> kk231 alt | _ -> flush_wakeups kk231 alt) else plFail alt))) in (* jit: V14=[V13|V12] => inline_unify *)
      (if pl_unify v14 (Jit.cons v13 v12) ctx alt then (match !pending_wakeups with [] -> kk232 alt | _ -> flush_wakeups kk232 alt) else plFail alt))) in (* jit: V5=[V15,V9,V14] => inline_unify *)
      (if pl_unify v5 (Jit.cons v15 (Jit.cons v9 (Jit.cons v14 Jit.nil))) ctx alt then (match !pending_wakeups with [] -> kk233 alt | _ -> flush_wakeups kk233 alt) else plFail alt))) in (* jit: V4=[V10|V16] => inline_unify *)
      (if pl_unify v4 (Jit.cons v10 v16) ctx alt then (match !pending_wakeups with [] -> kk234 alt | _ -> flush_wakeups kk234 alt) else plFail alt))

(* ==========================================================================
   user:t_rule1/8

   %% clause 0:  t_rule1(V0,V1,V2,V3,V4,V5,V6,V1):-notinv(V0,V2),V0==V4,!.
   %% clause 1:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V7,V1|b]):-notinv(V0,V2),inv(V0,V5),V0\==V4,!,t_trans(V0,V4,V6,V7).
   %% clause 2:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V4,V7|c]):-notinv(V0,V5),!,t_trans(V0,V1,V3,V7).
   %% clause 3:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V8,V7|s]):-t_trans(V0,V1,V3,V7),t_trans(V0,V4,V6,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  t_rule1(V0,V1,V2,V3,V4,V5,V6,V1):-notinv(V0,V2),V0==V4,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: V1 *)
  match Jit.unify_sync v1 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v1 alt
  then flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0==V4 => inline_test *)
      (if (plTermCompare (v0) (v4) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V7,V1|b]):-notinv(V0,V2),inv(V0,V5),V0\==V4,!,t_trans(V0,V4,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: [V7,V1|b] *)
  let st, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        (let v7 = head_of_CONS c and t48 = tail_of_CONS c in
        ((match pl_deref t48 with
          | #is_CONS as c ->
              (let h49 = head_of_CONS c and t50 = tail_of_CONS c in
              match Jit.unify_sync v1 h49 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom t50 (`Atom "b" : plTerm) "b")
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 (`Atom "b" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v7))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked v (Jit.cons v7 (Jit.cons v1 (`Atom "b" : plTerm))), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 (Jit.cons v7 (Jit.cons v1 (`Atom "b" : plTerm))) alt
  then flush_wakeups (fun alt -> p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: inv(V0,V5) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0\==V4 => inline_test *)
      (if (plTermCompare (v0) (v4) <> 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V4,V6,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V4,V6,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V4,V7|c]):-notinv(V0,V5),!,t_trans(V0,V1,V3,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: [V4,V7|c] *)
  let st, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        (let h51 = head_of_CONS c and t52 = tail_of_CONS c in
        match Jit.unify_sync v4 h51 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t52 with
          | #is_CONS as c ->
              (let v7 = head_of_CONS c and t53 = tail_of_CONS c in
              ((Jit.match_atom t53 (`Atom "c" : plTerm) "c"), v7))
          | `V _ as v ->
              let v7 = plFreshVar () in Jit.bind_plain v (Jit.cons v7 (`Atom "c" : plTerm)); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked v (Jit.cons v4 (Jit.cons v7 (`Atom "c" : plTerm))), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 (Jit.cons v4 (Jit.cons v7 (`Atom "c" : plTerm))) alt
  then flush_wakeups (fun alt -> p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V1,V3,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V1,V3,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 3:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V8,V7|s]):-t_trans(V0,V1,V3,V7),t_trans(V0,V4,V6,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: [V8,V7|s] *)
  let st, v8, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        (let v8 = head_of_CONS c and t54 = tail_of_CONS c in
        let st, v7 = match pl_deref t54 with
          | #is_CONS as c ->
              (let v7 = head_of_CONS c and t55 = tail_of_CONS c in
              ((Jit.match_atom t55 (`Atom "s" : plTerm) "s"), v7))
          | `V _ as v ->
              let v7 = plFreshVar () in Jit.bind_plain v (Jit.cons v7 (`Atom "s" : plTerm)); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v8, v7))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v8 (Jit.cons v7 (`Atom "s" : plTerm))); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v8 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 (Jit.cons v8 (Jit.cons v7 (`Atom "s" : plTerm))) alt
  then flush_wakeups (fun alt -> p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 (ctx:pl_context) cc alt =
  (* jit: t_trans(V0,V1,V3,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V0,V4,V6,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:t_rule2/9

   %% clause 0:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V1|c]):-V0==V2,notinv(V0,V6),!.
   %% clause 1:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V1|s]):-V0==V2,!,t_trans(V0,V5,V7,V8).
   %% clause 2:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V8,V1|cp]):-inv(V0,V3),notinv(V0,V6),!,t_trans(V0,V2,V4,V8).
   %% clause 3:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V9,V8,V1|sp]):-inv(V0,V3),!,t_trans(V0,V2,V4,V8),t_trans(V0,V5,V7,V9).
   %% clause 4:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V2|V1]):-V0==V5,!.
   %% clause 5:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V2,V1|bp]):-t_trans(V0,V5,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt)) alt)) alt)

(* clause 0:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V1|c]):-V0==V2,notinv(V0,V6),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 9: [V5,V1|c] *)
  let st = match pl_deref a8 with
    | #is_CONS as c ->
        (let h239 = head_of_CONS c and t240 = tail_of_CONS c in
        match Jit.unify_sync v5 h239 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t240 with
          | #is_CONS as c ->
              (let h241 = head_of_CONS c and t242 = tail_of_CONS c in
              match Jit.unify_sync v1 h241 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom t242 (`Atom "c" : plTerm) "c")
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 (`Atom "c" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v5 (Jit.cons v1 (`Atom "c" : plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (Jit.cons v5 (Jit.cons v1 (`Atom "c" : plTerm))) alt
  then flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: V0==V2 => inline_test *)
      (if (plTermCompare (v0) (v2) = 0) then (fun alt ->
      (* jit: notinv(V0,V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else plFail alt)

(* clause 1:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V1|s]):-V0==V2,!,t_trans(V0,V5,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 9: [V8,V1|s] *)
  let st, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let v8 = head_of_CONS c and t243 = tail_of_CONS c in
        ((match pl_deref t243 with
          | #is_CONS as c ->
              (let h244 = head_of_CONS c and t245 = tail_of_CONS c in
              match Jit.unify_sync v1 h244 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom t245 (`Atom "s" : plTerm) "s")
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 (`Atom "s" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked v (Jit.cons v8 (Jit.cons v1 (`Atom "s" : plTerm))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (Jit.cons v8 (Jit.cons v1 (`Atom "s" : plTerm))) alt
  then flush_wakeups (fun alt -> p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: V0==V2 => inline_test *)
      (if (plTermCompare (v0) (v2) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V5,V7,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V5,V7,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 2:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V8,V1|cp]):-inv(V0,V3),notinv(V0,V6),!,t_trans(V0,V2,V4,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 9: [V5,V8,V1|cp] *)
  let st, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let h246 = head_of_CONS c and t247 = tail_of_CONS c in
        match Jit.unify_sync v5 h246 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t247 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t248 = tail_of_CONS c in
              ((match pl_deref t248 with
                | #is_CONS as c ->
                    (let h249 = head_of_CONS c and t250 = tail_of_CONS c in
                    match Jit.unify_sync v1 h249 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom t250 (`Atom "cp" : plTerm) "cp")
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v1 (`Atom "cp" : plTerm))
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail), v8))
          | `V _ as v ->
              let v8 = plFreshVar () in (Jit.bind_checked v (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm))), v8)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked v (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm)))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm)))) alt
  then flush_wakeups (fun alt -> p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V3) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: notinv(V0,V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V9,V8,V1|sp]):-inv(V0,V3),!,t_trans(V0,V2,V4,V8),t_trans(V0,V5,V7,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 9: [V9,V8,V1|sp] *)
  let st, v9, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let v9 = head_of_CONS c and t251 = tail_of_CONS c in
        let st, v8 = match pl_deref t251 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t252 = tail_of_CONS c in
              ((match pl_deref t252 with
                | #is_CONS as c ->
                    (let h253 = head_of_CONS c and t254 = tail_of_CONS c in
                    match Jit.unify_sync v1 h253 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom t254 (`Atom "sp" : plTerm) "sp")
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v1 (`Atom "sp" : plTerm))
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail), v8))
          | `V _ as v ->
              let v8 = plFreshVar () in (Jit.bind_checked v (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm))), v8)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v9, v8))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v9 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) in (Jit.bind_checked v (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm)))), v9, v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v9 = plFreeVarWithID (id + 8) and v8 = plFreeVarWithID (id + 9) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm)))) alt
  then flush_wakeups (fun alt -> p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V3) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V0,V5,V7,V9) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V0,V5,V7,V9) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 4:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V2|V1]):-V0==V5,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 9: [V2|V1] *)
  let st = match pl_deref a8 with
    | #is_CONS as c ->
        (let h255 = head_of_CONS c and t256 = tail_of_CONS c in
        match Jit.unify_sync v2 h255 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t256)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v2 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (Jit.cons v2 v1) alt
  then flush_wakeups (fun alt -> p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: V0==V5 => inline_test *)
      (if (plTermCompare (v0) (v5) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 5:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V2,V1|bp]):-t_trans(V0,V5,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 9: [V8,V2,V1|bp] *)
  let st, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let v8 = head_of_CONS c and t257 = tail_of_CONS c in
        ((match pl_deref t257 with
          | #is_CONS as c ->
              (let h258 = head_of_CONS c and t259 = tail_of_CONS c in
              match Jit.unify_sync v2 h258 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t259 with
                | #is_CONS as c ->
                    (let h260 = head_of_CONS c and t261 = tail_of_CONS c in
                    match Jit.unify_sync v1 h260 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom t261 (`Atom "bp" : plTerm) "bp")
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v1 (`Atom "bp" : plTerm))
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked v (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))) alt
  then flush_wakeups (fun alt -> p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: t_trans(V0,V5,V7,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_argvars/3

   %% clause 0:  t_argvars([],V0,V0).
   %% clause 1:  t_argvars([V1|V0],V2,V3):-t_argvars(V0,V2,V4),t_vars(V4,V5),t_trans(V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p18_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p18_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p18_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p18_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p18_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p18_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  t_argvars([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok57 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok57 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok57 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p18_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p18_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  t_argvars([V1|V0],V2,V3):-t_argvars(V0,V2,V4),t_vars(V4,V5),t_trans(V1,V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p18_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p18_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p18_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p18_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p18_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: t_argvars(V0,V2,V4) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_vars(V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V1,V4,V5,V3) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:listify/2

   %% clause 0:  listify(V0,V0):-(var(V0);atomic(V0)),!.
   %% clause 1:  listify(V2,[V1|V0]):-functor(V2,V1,V3),listify_list(1,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p38_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p38_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  listify(V0,V0):-(var(V0);atomic(V0)),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p38_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p38_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p38_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p38_c0_body v0 (ctx:pl_context) cc alt =
  (let kk490 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then kk490 alt else plFail alt)) alt in (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then kk490 alt else plFail alt)))

(* clause 1:  listify(V2,[V1|V0]):-functor(V2,V1,V3),listify_list(1,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p38_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p38_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v2 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p38_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p38_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk491 = (fun alt ->
      (* jit: listify_list(1,V3,V2,V0) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V2,V1,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v2) (v1) (v3) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk491 alt | _ -> flush_wakeups kk491 alt) else plFail alt))

(* ==========================================================================
   user:listify_list/4

   %% clause 0:  listify_list(V0,V1,V2,[]):-V0>V1,!.
   %% clause 1:  listify_list(V0,V1,V2,[V4|V3]):-V0=<V1,!,arg(V0,V2,V6),listify(V6,V4),V5 is V0+1,listify_list(V5,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p15_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p15_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  listify_list(V0,V1,V2,[]):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p15_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [] *)
  (match pl_deref a3 with
   | `Nil _ -> p15_c0_body v0 v1 v2 ctx cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; p15_c0_body v0 v1 v2 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_nil_b a3 alt
  then flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk46 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk46 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v0 v1 then kk46 alt else plFail alt)))

(* clause 1:  listify_list(V0,V1,V2,[V4|V3]):-V0=<V1,!,arg(V0,V2,V6),listify(V6,V4),V5 is V0+1,listify_list(V5,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p15_c1_slow a0 a1 a2 a3 ctx cc alt in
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
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p15_c1_body v0 v1 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 (Jit.cons v4 v3) alt
  then flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v4 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v4 v3 (ctx:pl_context) cc alt =
  (let kk47 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: listify(V6,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o5 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: listify_list(V5,V1,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: listify(V6,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o5 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: listify_list(V5,V1,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk47 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v0 v1 then kk47 alt else plFail alt)))


(* ==========================================================================
   user:t/3

   %% clause 0:  t(V0,V1,V2):-listify(V1,V4),curry(V4,V3),t_argvars(V0,V3,V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p40 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p40_c0 a0 a1 a2 ctx cc alt

(* clause 0:  t(V0,V1,V2):-listify(V1,V4),curry(V4,V3),t_argvars(V0,V3,V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p40_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p40_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p40_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: listify(V1,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: curry(V4,V3) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_argvars(V0,V3,V2) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:t_append/4

   %% clause 0:  t_append(V0,V0,V1,V1).
   %% clause 1:  t_append([V1|V0],V2,V3,[V1|V4]):-t_append(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p28_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt)
  | #is_var -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Cons (ah, at) -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_k a0 ah at a1 a2 a3 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_k a0 ah at a1 a2 a3 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_k a0 ah at a1 a2 a3 ctx cc alt) alt))
  | _ -> p28_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  t_append(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  t_append([V1|V0],V2,V3,[V1|V4]):-t_append(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h278 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h278), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p28_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p28_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h279 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h279), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 (Jit.cons v1 v4) alt
  then flush_wakeups (fun alt -> p28_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p28_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: t_append(V0,V2,V3,V4) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_reduce/2

   %% clause 0:  t_reduce(V1,V0):-atomic(V1),!,V0=V1.
   %% clause 1:  t_reduce([V3,V2|'.'],[V1,V0|'.']):-t_reduce(V2,V0),!,t_reduce(V3,V1),!.
   %% clause 2:  t_reduce(V1,V0):-t_append(V2,V3,V4,V1),t_redex(V4,V3),!,t_reduce(V2,V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2_slow a0 a1 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt) in let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = (Jit.cons v2 (`Atom "." : plTerm)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p9_c1_k a0 ah at a1 ctx cc alt)) alt)
  | #is_var -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt)
  | `Cons (ah, at) -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt))
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)

(* clause 0:  t_reduce(V1,V0):-atomic(V1),!,V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p9_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 1:  t_reduce([V3,V2|'.'],[V1,V0|'.']):-t_reduce(V2,V0),!,t_reduce(V3,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V3,V2|'.'] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t25 = tail_of_CONS c in
        let st, v2 = match pl_deref t25 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t26 = tail_of_CONS c in
              ((Jit.match_atom t26 (`Atom "." : plTerm) "."), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain v (Jit.cons v2 (`Atom "." : plTerm)); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 (`Atom "." : plTerm))); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1,V0|'.'] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t27 = tail_of_CONS c in
        let st, v0 = match pl_deref t27 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t28 = tail_of_CONS c in
              ((Jit.match_atom t28 (`Atom "." : plTerm) "."), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "." : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2|'.'] *)
and p9_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p9_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2|'.'] *)
  let st, v2 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t29 = tail_of_CONS c in
        ((Jit.match_atom t29 (`Atom "." : plTerm) "."), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain v (Jit.cons v2 (`Atom "." : plTerm)); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1,V0|'.'] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t30 = tail_of_CONS c in
        let st, v0 = match pl_deref t30 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t31 = tail_of_CONS c in
              ((Jit.match_atom t31 (`Atom "." : plTerm) "."), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "." : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 (Jit.cons v2 (`Atom "." : plTerm))) alt
     && Jit.unify_b a1 (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))) alt
  then flush_wakeups (fun alt -> p9_c1_body v3 v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V2,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_reduce(V3,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_reduce(V3,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 2:  t_reduce(V1,V0):-t_append(V2,V3,V4,V1),t_redex(V4,V3),!,t_reduce(V2,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p9_c2_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c2_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  (* jit: t_append(V2,V3,V4,V1) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (v3) (v4) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_redex(V4,V3) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_reduce(V2,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_reduce(V2,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:t_redex/2

   %% clause 0:  t_redex([V4,V3,V1,V0|sp],[[V2|V3],[V2|V1]|V0]):-t_reduce(V4,V2).
   %% clause 1:  t_redex([V3,V2,V1,V0|bp],[[V3|V2],V1|V0]).
   %% clause 2:  t_redex([V2,V3,V1,V0|cp],[V3,[V2|V1]|V0]).
   %% clause 3:  t_redex([V3,V2,V0|s],[[V1|V2],V1|V0]):-t_reduce(V3,V1).
   %% clause 4:  t_redex([V2,V1,V0|b],[[V2|V1]|V0]).
   %% clause 5:  t_redex([V1,V2,V0|c],[V2,V1|V0]).
   %% clause 6:  t_redex([V1,V0|k],V0).
   %% clause 7:  t_redex([V0|i],V0).
   %% clause 8:  t_redex([V2,V0,V1|cond],V0):-t_reduce(V1,V3),V3=true,!.
   %% clause 9:  t_redex([V0,V2,V1|cond],V0).
   %% clause 10:  t_redex([V1|apply],V0):-t_reduce(V1,V0).
   %% clause 11:  t_redex([V1|hd],V0):-t_reduce(V1,[V2,V0|'.']).
   %% clause 12:  t_redex([V1|tl],V0):-t_reduce(V1,[V0,V2|'.']).
   %% clause 13:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[+,-,*,//,mod]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),eval(V1,V0,V4,V5).
   %% clause 14:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[<,>,=<,>=,=\=,=:=]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),(relop(V1,V4,V5)->V0=true;V0=false),!.
   %% clause 15:  t_redex([V2,V1|=],V0):-t_reduce(V1,V4),t_reduce(V2,V3),(V4=V3->V0=true;V0=false),!.
   %% clause 16:  t_redex([V2|V1],V0):-atom(V1),member(V1,[-]),t_reduce(V2,V4),number(V4),eval1(V1,V3,V4).
   %% clause 17:  t_redex(V1,V0):-concatenate(V2,V6,V1),atom(V6),t_def(V6,V4,V5),t(V4,V5,V3),concatenate(V2,V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_t3 k200 0 a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let cands = Jit.clause_candidates k201 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p21_t1 cands 0 v a0 a1 ctx cc alt)
  | #is_var -> (let cands = Jit.clause_candidates k201 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p21_t2 cands 0 a0 a1 ctx cc alt)
  | `Cons (ah, at) -> p21_t0 k200 0 ah at a0 a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p21_t0 k200 0 ah at a0 a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p21_t0 k200 0 ah at a0 a1 ctx cc alt)
  | _ -> p21_c17 a0 a1 ctx cc alt
(* long candidate lists: one choicepoint closure of constant size per clause *)
and p21_t0 (cands:int array) i ah at a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p21_t0 cands (i + 1) ah at a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p21_c0_k a0 ah at a1 ctx cc alt
  | 1 -> p21_c1_k a0 ah at a1 ctx cc alt
  | 2 -> p21_c2_k a0 ah at a1 ctx cc alt
  | 3 -> p21_c3_k a0 ah at a1 ctx cc alt
  | 4 -> p21_c4_k a0 ah at a1 ctx cc alt
  | 5 -> p21_c5_k a0 ah at a1 ctx cc alt
  | 6 -> p21_c6_k a0 ah at a1 ctx cc alt
  | 7 -> p21_c7_k a0 ah at a1 ctx cc alt
  | 8 -> p21_c8_k a0 ah at a1 ctx cc alt
  | 9 -> p21_c9_k a0 ah at a1 ctx cc alt
  | 10 -> p21_c10_k a0 ah at a1 ctx cc alt
  | 11 -> p21_c11_k a0 ah at a1 ctx cc alt
  | 12 -> p21_c12_k a0 ah at a1 ctx cc alt
  | 13 -> p21_c13_k a0 ah at a1 ctx cc alt
  | 14 -> p21_c14_k a0 ah at a1 ctx cc alt
  | 15 -> p21_c15_k a0 ah at a1 ctx cc alt
  | 16 -> p21_c16_k a0 ah at a1 ctx cc alt
  | 17 -> p21_c17 a0 a1 ctx cc alt
  | _ -> assert false
and p21_t1 (cands:int array) i v a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p21_t1 cands (i + 1) v a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> (let id = Jit.fresh_ids 4 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in  let ah = v4 and at = (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c0_k a0 ah at a1 ctx cc alt)
  | 1 -> (let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in  let ah = v3 and at = (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c1_k a0 ah at a1 ctx cc alt)
  | 2 -> (let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in  let ah = v2 and at = (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c2_k a0 ah at a1 ctx cc alt)
  | 3 -> (let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v3 and at = (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c3_k a0 ah at a1 ctx cc alt)
  | 4 -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v2 and at = (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c4_k a0 ah at a1 ctx cc alt)
  | 5 -> (let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v1 and at = (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c5_k a0 ah at a1 ctx cc alt)
  | 6 -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = (Jit.cons v0 (`Atom "k" : plTerm)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c6_k a0 ah at a1 ctx cc alt)
  | 7 -> (let v0 = plFreshVar () in  let ah = v0 and at = (`Atom "i" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c7_k a0 ah at a1 ctx cc alt)
  | 8 -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v2 and at = (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c8_k a0 ah at a1 ctx cc alt)
  | 9 -> (let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v0 and at = (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c9_k a0 ah at a1 ctx cc alt)
  | 10 -> (let v1 = plFreshVar () in  let ah = v1 and at = (`Atom "apply" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c10_k a0 ah at a1 ctx cc alt)
  | 11 -> (let v1 = plFreshVar () in  let ah = v1 and at = (`Atom "hd" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c11_k a0 ah at a1 ctx cc alt)
  | 12 -> (let v1 = plFreshVar () in  let ah = v1 and at = (`Atom "tl" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c12_k a0 ah at a1 ctx cc alt)
  | 13 -> (let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v3 and at = (Jit.cons v2 v1) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c13_k a0 ah at a1 ctx cc alt)
  | 14 -> (let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v3 and at = (Jit.cons v2 v1) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c14_k a0 ah at a1 ctx cc alt)
  | 15 -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = (Jit.cons v1 (`Atom "=" : plTerm)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c15_k a0 ah at a1 ctx cc alt)
  | 16 -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c16_k a0 ah at a1 ctx cc alt)
  | 17 -> p21_c17 a0 a1 ctx cc alt
  | _ -> assert false
and p21_t2 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p21_t2 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p21_c0 a0 a1 ctx cc alt
  | 1 -> p21_c1 a0 a1 ctx cc alt
  | 2 -> p21_c2 a0 a1 ctx cc alt
  | 3 -> p21_c3 a0 a1 ctx cc alt
  | 4 -> p21_c4 a0 a1 ctx cc alt
  | 5 -> p21_c5 a0 a1 ctx cc alt
  | 6 -> p21_c6 a0 a1 ctx cc alt
  | 7 -> p21_c7 a0 a1 ctx cc alt
  | 8 -> p21_c8 a0 a1 ctx cc alt
  | 9 -> p21_c9 a0 a1 ctx cc alt
  | 10 -> p21_c10 a0 a1 ctx cc alt
  | 11 -> p21_c11 a0 a1 ctx cc alt
  | 12 -> p21_c12 a0 a1 ctx cc alt
  | 13 -> p21_c13 a0 a1 ctx cc alt
  | 14 -> p21_c14 a0 a1 ctx cc alt
  | 15 -> p21_c15 a0 a1 ctx cc alt
  | 16 -> p21_c16 a0 a1 ctx cc alt
  | 17 -> p21_c17 a0 a1 ctx cc alt
  | _ -> assert false
and p21_t3 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p21_t3 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p21_c0_slow a0 a1 ctx cc alt
  | 1 -> p21_c1_slow a0 a1 ctx cc alt
  | 2 -> p21_c2_slow a0 a1 ctx cc alt
  | 3 -> p21_c3_slow a0 a1 ctx cc alt
  | 4 -> p21_c4_slow a0 a1 ctx cc alt
  | 5 -> p21_c5_slow a0 a1 ctx cc alt
  | 6 -> p21_c6_slow a0 a1 ctx cc alt
  | 7 -> p21_c7_slow a0 a1 ctx cc alt
  | 8 -> p21_c8_slow a0 a1 ctx cc alt
  | 9 -> p21_c9_slow a0 a1 ctx cc alt
  | 10 -> p21_c10_slow a0 a1 ctx cc alt
  | 11 -> p21_c11_slow a0 a1 ctx cc alt
  | 12 -> p21_c12_slow a0 a1 ctx cc alt
  | 13 -> p21_c13_slow a0 a1 ctx cc alt
  | 14 -> p21_c14_slow a0 a1 ctx cc alt
  | 15 -> p21_c15_slow a0 a1 ctx cc alt
  | 16 -> p21_c16_slow a0 a1 ctx cc alt
  | 17 -> p21_c17_slow a0 a1 ctx cc alt
  | _ -> assert false

(* clause 0:  t_redex([V4,V3,V1,V0|sp],[[V2|V3],[V2|V1]|V0]):-t_reduce(V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [V4,V3,V1,V0|sp] *)
  let st, v4, v3, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t65 = tail_of_CONS c in
        let st, v3, v1, v0 = match pl_deref t65 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t66 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t66 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t67 = tail_of_CONS c in
                    let st, v0 = match pl_deref t67 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t68 = tail_of_CONS c in
                          ((Jit.match_atom t68 (`Atom "sp" : plTerm) "sp"), v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "sp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v3, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))))); (Ok, v4, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V2|V3],[V2|V1]|V0] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h69 = head_of_CONS c and t71 = tail_of_CONS c in
        let st, v2 = match pl_deref h69 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t70 = tail_of_CONS c in
              ((Jit.unify_sync v3 t70), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked v (Jit.cons v2 v3), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t71 with
          | #is_CONS as c ->
              (let h72 = head_of_CONS c and t75 = tail_of_CONS c in
              let st = match pl_deref h72 with
                | #is_CONS as c ->
                    (let h73 = head_of_CONS c and t74 = tail_of_CONS c in
                    match Jit.unify_sync v2 h73 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t74)
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t75)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c0_body v4 v3 v1 v0 v2 ctx cc alt
(* fast path, the first argument known from the index: [V4,V3,V1,V0|sp] *)
and p21_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: V4 *)
  let v4 = ah in
  (* arg 1, tail: [V3,V1,V0|sp] *)
  let st, v3, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t76 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t76 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t77 = tail_of_CONS c in
              let st, v0 = match pl_deref t77 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t78 = tail_of_CONS c in
                    ((Jit.match_atom t78 (`Atom "sp" : plTerm) "sp"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "sp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))); (Ok, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V2|V3],[V2|V1]|V0] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h79 = head_of_CONS c and t81 = tail_of_CONS c in
        let st, v2 = match pl_deref h79 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t80 = tail_of_CONS c in
              ((Jit.unify_sync v3 t80), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked v (Jit.cons v2 v3), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t81 with
          | #is_CONS as c ->
              (let h82 = head_of_CONS c and t85 = tail_of_CONS c in
              let st = match pl_deref h82 with
                | #is_CONS as c ->
                    (let h83 = head_of_CONS c and t84 = tail_of_CONS c in
                    match Jit.unify_sync v2 h83 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t84)
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t85)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c0_body v4 v3 v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))))) alt
     && Jit.unify_b a1 (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)) alt
  then flush_wakeups (fun alt -> p21_c0_body v4 v3 v1 v0 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c0_body v4 v3 v1 v0 v2 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V4,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  t_redex([V3,V2,V1,V0|bp],[[V3|V2],V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V3,V2,V1,V0|bp] *)
  let st, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t86 = tail_of_CONS c in
        let st, v2, v1, v0 = match pl_deref t86 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t87 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t87 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t88 = tail_of_CONS c in
                    let st, v0 = match pl_deref t88 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t89 = tail_of_CONS c in
                          ((Jit.match_atom t89 (`Atom "bp" : plTerm) "bp"), v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "bp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))))); (Ok, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V3|V2],V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h90 = head_of_CONS c and t93 = tail_of_CONS c in
        let st = match pl_deref h90 with
          | #is_CONS as c ->
              (let h91 = head_of_CONS c and t92 = tail_of_CONS c in
              match Jit.unify_sync v3 h91 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t92)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t93 with
          | #is_CONS as c ->
              (let h94 = head_of_CONS c and t95 = tail_of_CONS c in
              match Jit.unify_sync v1 h94 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t95)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V3,V2,V1,V0|bp] *)
and p21_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2,V1,V0|bp] *)
  let st, v2, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t96 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t96 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t97 = tail_of_CONS c in
              let st, v0 = match pl_deref t97 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t98 = tail_of_CONS c in
                    ((Jit.match_atom t98 (`Atom "bp" : plTerm) "bp"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "bp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V3|V2],V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h99 = head_of_CONS c and t102 = tail_of_CONS c in
        let st = match pl_deref h99 with
          | #is_CONS as c ->
              (let h100 = head_of_CONS c and t101 = tail_of_CONS c in
              match Jit.unify_sync v3 h100 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t101)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t102 with
          | #is_CONS as c ->
              (let h103 = head_of_CONS c and t104 = tail_of_CONS c in
              match Jit.unify_sync v1 h103 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t104)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))))) alt
     && Jit.unify_b a1 (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0)) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  t_redex([V2,V3,V1,V0|cp],[V3,[V2|V1]|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c2_slow a0 a1 ctx cc alt in
  (* arg 1: [V2,V3,V1,V0|cp] *)
  let st, v2, v3, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t105 = tail_of_CONS c in
        let st, v3, v1, v0 = match pl_deref t105 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t106 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t106 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t107 = tail_of_CONS c in
                    let st, v0 = match pl_deref t107 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t108 = tail_of_CONS c in
                          ((Jit.match_atom t108 (`Atom "cp" : plTerm) "cp"), v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "cp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v3, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v2, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))))); (Ok, v2, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V3,[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h109 = head_of_CONS c and t110 = tail_of_CONS c in
        match Jit.unify_sync v3 h109 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t110 with
          | #is_CONS as c ->
              (let h111 = head_of_CONS c and t114 = tail_of_CONS c in
              let st = match pl_deref h111 with
                | #is_CONS as c ->
                    (let h112 = head_of_CONS c and t113 = tail_of_CONS c in
                    match Jit.unify_sync v2 h112 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t113)
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t114)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V2,V3,V1,V0|cp] *)
and p21_c2_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c2_slow a0 a1 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V3,V1,V0|cp] *)
  let st, v3, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t115 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t115 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t116 = tail_of_CONS c in
              let st, v0 = match pl_deref t116 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t117 = tail_of_CONS c in
                    ((Jit.match_atom t117 (`Atom "cp" : plTerm) "cp"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "cp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))); (Ok, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V3,[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h118 = head_of_CONS c and t119 = tail_of_CONS c in
        match Jit.unify_sync v3 h118 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t119 with
          | #is_CONS as c ->
              (let h120 = head_of_CONS c and t123 = tail_of_CONS c in
              let st = match pl_deref h120 with
                | #is_CONS as c ->
                    (let h121 = head_of_CONS c and t122 = tail_of_CONS c in
                    match Jit.unify_sync v2 h121 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t122)
                | `V _ as v ->
                    Jit.bind_checked v (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t123)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))))) alt
     && Jit.unify_b a1 (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0)) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  t_redex([V3,V2,V0|s],[[V1|V2],V1|V0]):-t_reduce(V3,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c3_slow a0 a1 ctx cc alt in
  (* arg 1: [V3,V2,V0|s] *)
  let st, v3, v2, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t124 = tail_of_CONS c in
        let st, v2, v0 = match pl_deref t124 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t125 = tail_of_CONS c in
              let st, v0 = match pl_deref t125 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t126 = tail_of_CONS c in
                    ((Jit.match_atom t126 (`Atom "s" : plTerm) "s"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "s" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm)))); (Ok, v3, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V1|V2],V1|V0] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h127 = head_of_CONS c and t129 = tail_of_CONS c in
        let st, v1 = match pl_deref h127 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t128 = tail_of_CONS c in
              ((Jit.unify_sync v2 t128), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t129 with
          | #is_CONS as c ->
              (let h130 = head_of_CONS c and t131 = tail_of_CONS c in
              match Jit.unify_sync v1 h130 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t131)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked v (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c3_body v3 v2 v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2,V0|s] *)
and p21_c3_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c3_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2,V0|s] *)
  let st, v2, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t132 = tail_of_CONS c in
        let st, v0 = match pl_deref t132 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t133 = tail_of_CONS c in
              ((Jit.match_atom t133 (`Atom "s" : plTerm) "s"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "s" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))); (Ok, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V1|V2],V1|V0] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h134 = head_of_CONS c and t136 = tail_of_CONS c in
        let st, v1 = match pl_deref h134 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t135 = tail_of_CONS c in
              ((Jit.unify_sync v2 t135), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t136 with
          | #is_CONS as c ->
              (let h137 = head_of_CONS c and t138 = tail_of_CONS c in
              match Jit.unify_sync v1 h137 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t138)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked v (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c3_body v3 v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm)))) alt
     && Jit.unify_b a1 (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)) alt
  then flush_wakeups (fun alt -> p21_c3_body v3 v2 v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c3_body v3 v2 v0 v1 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V3,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 4:  t_redex([V2,V1,V0|b],[[V2|V1]|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c4_slow a0 a1 ctx cc alt in
  (* arg 1: [V2,V1,V0|b] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t139 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t139 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t140 = tail_of_CONS c in
              let st, v0 = match pl_deref t140 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t141 = tail_of_CONS c in
                    ((Jit.match_atom t141 (`Atom "b" : plTerm) "b"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "b" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm)))); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h142 = head_of_CONS c and t145 = tail_of_CONS c in
        let st = match pl_deref h142 with
          | #is_CONS as c ->
              (let h143 = head_of_CONS c and t144 = tail_of_CONS c in
              match Jit.unify_sync v2 h143 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 t144)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v2 v1)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t145)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v2 v1) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V2,V1,V0|b] *)
and p21_c4_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c4_slow a0 a1 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1,V0|b] *)
  let st, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t146 = tail_of_CONS c in
        let st, v0 = match pl_deref t146 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t147 = tail_of_CONS c in
              ((Jit.match_atom t147 (`Atom "b" : plTerm) "b"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "b" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h148 = head_of_CONS c and t151 = tail_of_CONS c in
        let st = match pl_deref h148 with
          | #is_CONS as c ->
              (let h149 = head_of_CONS c and t150 = tail_of_CONS c in
              match Jit.unify_sync v2 h149 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 t150)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v2 v1)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t151)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons (Jit.cons v2 v1) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm)))) alt
     && Jit.unify_b a1 (Jit.cons (Jit.cons v2 v1) v0) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  t_redex([V1,V2,V0|c],[V2,V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c5_slow a0 a1 ctx cc alt in
  (* arg 1: [V1,V2,V0|c] *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t152 = tail_of_CONS c in
        let st, v2, v0 = match pl_deref t152 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t153 = tail_of_CONS c in
              let st, v0 = match pl_deref t153 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t154 = tail_of_CONS c in
                    ((Jit.match_atom t154 (`Atom "c" : plTerm) "c"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "c" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v1, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm)))); (Ok, v1, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V2,V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h155 = head_of_CONS c and t156 = tail_of_CONS c in
        match Jit.unify_sync v2 h155 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t156 with
          | #is_CONS as c ->
              (let h157 = head_of_CONS c and t158 = tail_of_CONS c in
              match Jit.unify_sync v1 h157 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t158)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v2 (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V1,V2,V0|c] *)
and p21_c5_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c5_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: [V2,V0|c] *)
  let st, v2, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t159 = tail_of_CONS c in
        let st, v0 = match pl_deref t159 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t160 = tail_of_CONS c in
              ((Jit.match_atom t160 (`Atom "c" : plTerm) "c"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "c" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))); (Ok, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V2,V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h161 = head_of_CONS c and t162 = tail_of_CONS c in
        match Jit.unify_sync v2 h161 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t162 with
          | #is_CONS as c ->
              (let h163 = head_of_CONS c and t164 = tail_of_CONS c in
              match Jit.unify_sync v1 h163 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t164)
          | `V _ as v ->
              Jit.bind_checked v (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v2 (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm)))) alt
     && Jit.unify_b a1 (Jit.cons v2 (Jit.cons v1 v0)) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  t_redex([V1,V0|k],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c6_slow a0 a1 ctx cc alt in
  (* arg 1: [V1,V0|k] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t165 = tail_of_CONS c in
        let st, v0 = match pl_deref t165 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t166 = tail_of_CONS c in
              ((Jit.match_atom t166 (`Atom "k" : plTerm) "k"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "k" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 (`Atom "k" : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V1,V0|k] *)
and p21_c6_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c6_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: [V0|k] *)
  let st, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t167 = tail_of_CONS c in
        ((Jit.match_atom t167 (`Atom "k" : plTerm) "k"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "k" : plTerm)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (Jit.cons v1 (Jit.cons v0 (`Atom "k" : plTerm))) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 7:  t_redex([V0|i],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c7_slow a0 a1 ctx cc alt in
  (* arg 1: [V0|i] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t168 = tail_of_CONS c in
        ((Jit.match_atom t168 (`Atom "i" : plTerm) "i"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 (`Atom "i" : plTerm)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V0|i] *)
and p21_c7_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c7_slow a0 a1 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: i *)
  let[@local] ok169 () =
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref at with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok169 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "i" : plTerm); ok169 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (Jit.cons v0 (`Atom "i" : plTerm)) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 8:  t_redex([V2,V0,V1|cond],V0):-t_reduce(V1,V3),V3=true,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c8_slow a0 a1 ctx cc alt in
  (* arg 1: [V2,V0,V1|cond] *)
  let st, v2, v0, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t171 = tail_of_CONS c in
        let st, v0, v1 = match pl_deref t171 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t172 = tail_of_CONS c in
              let st, v1 = match pl_deref t172 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t173 = tail_of_CONS c in
                    ((Jit.match_atom t173 (`Atom "cond" : plTerm) "cond"), v1))
                | `V _ as v ->
                    let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v0, v1))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v0, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v0, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm)))); (Ok, v2, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c8_body v2 v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [V2,V0,V1|cond] *)
and p21_c8_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c8_slow a0 a1 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V0,V1|cond] *)
  let st, v0, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t174 = tail_of_CONS c in
        let st, v1 = match pl_deref t174 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t175 = tail_of_CONS c in
              ((Jit.match_atom t175 (`Atom "cond" : plTerm) "cond"), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v0, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c8_body v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm)))) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c8_body v2 v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c8_body v2 v0 v1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: t_reduce(V1,V3) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk170 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V3=true => inline_unify *)
      (if pl_unify v3 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk170 alt | _ -> flush_wakeups kk170 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 9:  t_redex([V0,V2,V1|cond],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c9 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c9_slow a0 a1 ctx cc alt in
  (* arg 1: [V0,V2,V1|cond] *)
  let st, v0, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t176 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t176 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t177 = tail_of_CONS c in
              let st, v1 = match pl_deref t177 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t178 = tail_of_CONS c in
                    ((Jit.match_atom t178 (`Atom "cond" : plTerm) "cond"), v1))
                | `V _ as v ->
                    let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v1))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v0, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm)))); (Ok, v0, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V0,V2,V1|cond] *)
and p21_c9_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c9_slow a0 a1 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [V2,V1|cond] *)
  let st, v2, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t179 = tail_of_CONS c in
        let st, v1 = match pl_deref t179 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t180 = tail_of_CONS c in
              ((Jit.match_atom t180 (`Atom "cond" : plTerm) "cond"), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm)))) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 10:  t_redex([V1|apply],V0):-t_reduce(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c10 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c10_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|apply] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t181 = tail_of_CONS c in
        ((Jit.match_atom t181 (`Atom "apply" : plTerm) "apply"), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "apply" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c10_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|apply] *)
and p21_c10_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c10_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: apply *)
  let[@local] ok182 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c10_body v1 v0 ctx cc alt in
  (match pl_deref at with
   | `Atom a -> if a == "apply" || Stdlib.String.equal a "apply" then ok182 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "apply" : plTerm); ok182 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (Jit.cons v1 (`Atom "apply" : plTerm)) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c10_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c10_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V1,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  t_redex([V1|hd],V0):-t_reduce(V1,[V2,V0|'.']). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c11 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c11_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|hd] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t183 = tail_of_CONS c in
        ((Jit.match_atom t183 (`Atom "hd" : plTerm) "hd"), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "hd" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c11_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|hd] *)
and p21_c11_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c11_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: hd *)
  let[@local] ok184 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c11_body v1 v0 ctx cc alt in
  (match pl_deref at with
   | `Atom a -> if a == "hd" || Stdlib.String.equal a "hd" then ok184 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "hd" : plTerm); ok184 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (Jit.cons v1 (`Atom "hd" : plTerm)) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c11_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c11_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: t_reduce(V1,[V2,V0|'.']) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) ((Jit.cons v2 (Jit.cons v0 (`Atom "." : plTerm)))) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 12:  t_redex([V1|tl],V0):-t_reduce(V1,[V0,V2|'.']). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c12 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c12_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|tl] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t185 = tail_of_CONS c in
        ((Jit.match_atom t185 (`Atom "tl" : plTerm) "tl"), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "tl" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c12_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|tl] *)
and p21_c12_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c12_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: tl *)
  let[@local] ok186 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c12_body v1 v0 ctx cc alt in
  (match pl_deref at with
   | `Atom a -> if a == "tl" || Stdlib.String.equal a "tl" then ok186 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "tl" : plTerm); ok186 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (Jit.cons v1 (`Atom "tl" : plTerm)) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c12_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c12_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: t_reduce(V1,[V0,V2|'.']) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) ((Jit.cons v0 (Jit.cons v2 (`Atom "." : plTerm)))) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 13:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[+,-,*,//,mod]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),eval(V1,V0,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c13 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c13_slow a0 a1 ctx cc alt in
  (* arg 1: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t189 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t189 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c13_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2|V1] *)
and p21_c13_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c13_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2|V1] *)
  let st, v2, v1 = match pl_deref at with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c13_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 (Jit.cons v2 v1)) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c13_body v3 v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c13_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[+,-,*,//,mod]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r188 [| v1; k187 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V3,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V4) => inline_test *)
      (if pl_is_number (v4) then (fun alt ->
      (* jit: number(V5) => inline_test *)
      (if pl_is_number (v5) then (fun alt ->
      (* jit: eval(V1,V0,V4,V5) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)

(* clause 14:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[<,>,=<,>=,=\=,=:=]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),(relop(V1,V4,V5)->V0=true;V0=false),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c14 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c14_slow a0 a1 ctx cc alt in
  (* arg 1: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t193 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t193 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c14_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2|V1] *)
and p21_c14_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c14_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2|V1] *)
  let st, v2, v1 = match pl_deref at with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c14_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 (Jit.cons v2 v1)) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c14_body v3 v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c14_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[<,>,=<,>=,=\=,=:=]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r188 [| v1; k192 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V3,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V4) => inline_test *)
      (if pl_is_number (v4) then (fun alt ->
      (* jit: number(V5) => inline_test *)
      (if pl_is_number (v5) then (fun alt ->
      (let kk191 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt190 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=false => inline_unify *)
      (if pl_unify v0 (`Atom "false" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk191 alt | _ -> flush_wakeups kk191 alt) else plFail alt)) alt190 in (* jit: relop(V1,V4,V5) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v1) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt190; let alt = alt190 in (* jit: V0=true => inline_unify *)
      (if pl_unify v0 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk191 alt | _ -> flush_wakeups kk191 alt) else plFail alt)) alt) alt else plFail alt)))) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)

(* clause 15:  t_redex([V2,V1|=],V0):-t_reduce(V1,V4),t_reduce(V2,V3),(V4=V3->V0=true;V0=false),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c15 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c15_slow a0 a1 ctx cc alt in
  (* arg 1: [V2,V1|=] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t196 = tail_of_CONS c in
        let st, v1 = match pl_deref t196 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t197 = tail_of_CONS c in
              ((Jit.match_atom t197 (`Atom "=" : plTerm) "="), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "=" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (`Atom "=" : plTerm))); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c15_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2,V1|=] *)
and p21_c15_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p21_c15_slow a0 a1 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1|=] *)
  let st, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t198 = tail_of_CONS c in
        ((Jit.match_atom t198 (`Atom "=" : plTerm) "="), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "=" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c15_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v1 (`Atom "=" : plTerm))) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c15_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c15_body v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: t_reduce(V1,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V3) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk194 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: -> => sync_ite(trail_mark) -- semidet condition: no choicepoint *)
      (let tm195 = pl_trail_mark () in
   if (pl_unify v4 v3 ctx alt && Jit.wakeups_ok alt) then (pl_trail_commit tm195; (* jit: V0=true => inline_unify *)
      (if pl_unify v0 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk194 alt | _ -> flush_wakeups kk194 alt) else plFail alt))
   else (pl_undo_to tm195; (* jit: V0=false => inline_unify *)
      (if pl_unify v0 (`Atom "false" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk194 alt | _ -> flush_wakeups kk194 alt) else plFail alt))))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 16:  t_redex([V2|V1],V0):-atom(V1),member(V1,[-]),t_reduce(V2,V4),number(V4),eval1(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c16 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c16_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c16_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p21_c16_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c16_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 v1) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c16_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c16_body v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[-]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r188 [| v1; k199 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V4) => inline_test *)
      (if pl_is_number (v4) then (fun alt ->
      (* jit: eval1(V1,V3,V4) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)

(* clause 17:  t_redex(V1,V0):-concatenate(V2,V6,V1),atom(V6),t_def(V6,V4,V5),t(V4,V5,V3),concatenate(V2,V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c17 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c17_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c17_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c17_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v3 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v6 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in 
  (* jit: concatenate(V2,V6,V1) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v6) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: atom(V6) => inline_test *)
      (if pl_is_atom (v6) then (fun alt ->
      (* jit: t_def(V6,V4,V5) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v6) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t(V4,V5,V3) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: concatenate(V2,V3,V0) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v3) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p10_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p10_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p10_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p10_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p10_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok32 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok32 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok32 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p10_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p10_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_nil_b a2 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p10_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p10_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p10_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p10_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V2,V1,V0,V3) => direct_call(p34) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0|V1]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p34 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p34_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p34_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p34_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p34_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p34_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p34_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p34_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok286 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h284 = head_of_CONS c and t285 = tail_of_CONS c in
        match Jit.unify_sync v0 h284 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t285)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok286 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok286 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p34_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p34_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h287 = head_of_CONS c and t288 = tail_of_CONS c in
        match Jit.unify_sync v0 h287 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t288)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 (Jit.cons v0 v1) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p34_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p34_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p34_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p34_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 v4 alt
  then flush_wakeups (fun alt -> p34_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p34_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: diffv_3(V5,V2,V3,V1,V0,V4) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p35 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p35_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p35_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p35_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p35_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p35_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p35_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p35_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok290 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h289 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h289), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok290 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "<" : plTerm); ok290 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p35_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h291 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h291), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom "<" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 (Jit.cons v0 v4) alt
  then flush_wakeups (fun alt -> p35_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p35_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V2|V3],V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok292 () =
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
  p35_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok292 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "=" : plTerm); ok292 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p35_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  p35_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom "=" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
  then flush_wakeups (fun alt -> p35_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p35_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V3,V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok293 () =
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
  p35_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok293 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom ">" : plTerm); ok293 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p35_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  p35_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (`Atom ">" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
  then flush_wakeups (fun alt -> p35_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p35_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V3,V0,V1,V4) => direct_call(p34) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:small_subsetv/2

   %% clause 0:  small_subsetv([],V0).
   %% clause 1:  small_subsetv([V2|V1],V0):-inv(V2,V0),small_subsetv(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p11_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p11_c0_k a0 a1 ctx cc alt)
  | #is_var -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p11_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p11_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p11_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p11_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  small_subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p11_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok33 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok33 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok33 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p11_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  small_subsetv([V2|V1],V0):-inv(V2,V0),small_subsetv(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p11_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p11_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 v1) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p11_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p11_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: inv(V2,V0) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: small_subsetv(V1,V0) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_list/2

   %% clause 0:  make_list(V0,V0):-atomic(V0).
   %% clause 1:  make_list([V2,V1|'.'],[V1|V0]):-make_list(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = (Jit.cons v1 (`Atom "." : plTerm)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p20_c1_k a0 ah at a1 ctx cc alt)) alt)
  | #is_var -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> p20_c0 a0 a1 ctx cc alt

(* clause 0:  make_list(V0,V0):-atomic(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r59 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  make_list([V2,V1|'.'],[V1|V0]):-make_list(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2,V1|'.'] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t60 = tail_of_CONS c in
        let st, v1 = match pl_deref t60 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t61 = tail_of_CONS c in
              ((Jit.match_atom t61 (`Atom "." : plTerm) "."), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "." : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 (`Atom "." : plTerm))); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h62 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h62), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2,V1|'.'] *)
and p20_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p20_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1|'.'] *)
  let st, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t63 = tail_of_CONS c in
        ((Jit.match_atom t63 (`Atom "." : plTerm) "."), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v (Jit.cons v1 (`Atom "." : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h64 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h64), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v1 (`Atom "." : plTerm))) alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p20_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: make_list(V2,V0) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:try/2

   %% clause 0:  try(V1,V0):-listify(V1,V4),curry(V4,V3),t_reduce(V3,V2),make_list(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p30_c0 a0 a1 ctx cc alt

(* clause 0:  try(V1,V0):-listify(V1,V4),curry(V4,V3),t_reduce(V3,V2),make_list(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p30_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p30_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p30_c0_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in 
  (* jit: listify(V1,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: curry(V4,V3) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V3,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_list(V2,V0) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark([V3,V2],[V1,V0]):-try(V3,V1),try(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = (Jit.cons v2 Jit.nil) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p13_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p13_c0 a0 a1 ctx cc alt
  | `Cons (ah, at) -> p13_c0_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p13_c0_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p13_c0_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  benchmark([V3,V2],[V1,V0]):-try(V3,V1),try(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [V3,V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t37 = tail_of_CONS c in
        let st, v2 = match pl_deref t37 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t38 = tail_of_CONS c in
              ((Jit.match_nil t38), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain v (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t39 = tail_of_CONS c in
        let st, v0 = match pl_deref t39 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t40 = tail_of_CONS c in
              ((Jit.match_nil t40), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p13_c0_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2] *)
and p13_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p13_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2] *)
  let st, v2 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t41 = tail_of_CONS c in
        ((Jit.match_nil t41), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain v (Jit.cons v2 Jit.nil); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t42 = tail_of_CONS c in
        let st, v0 = match pl_deref t42 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t43 = tail_of_CONS c in
              ((Jit.match_nil t43), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p13_c0_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 (Jit.cons v2 Jit.nil)) alt
     && Jit.unify_b a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) alt
  then flush_wakeups (fun alt -> p13_c0_body v3 v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p13_c0_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: try(V3,V1) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: try(V2,V0) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:intersectv_list/2

   %% clause 0:  intersectv_list([],[]).
   %% clause 1:  intersectv_list([V2|V1],V0):-intersectv_list(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p26_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p26_c0_k a0 a1 ctx cc alt)
  | #is_var -> p26_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p26_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p26_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p26_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p26_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_list([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok268 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok268 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok268 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p26_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
     && Jit.unify_nil_b a1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  intersectv_list([V2|V1],V0):-intersectv_list(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p26_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p26_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p26_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 v1) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p26_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p26_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: intersectv_list(V1,V2,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([fac(3),quick([3,1,2])]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let ah = k295 and at = k296 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p36_c0_k a0 ah at ctx cc alt)
  | #is_var -> p36_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p36_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p36_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p36_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  data([fac(3),quick([3,1,2])]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p36_c0_slow a0 ctx cc alt in
  (* arg 1: [fac(3),quick([3,1,2])] *)
  match Jit.match_ground a0 k294 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [fac(3),quick([3,1,2])] *)
and p36_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p36_c0_slow a0 ctx cc alt in
  (* arg 1, head: fac(3) *)
  match Jit.match_ground ah k295 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: [quick([3,1,2])] *)
  match Jit.match_ground at k296 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 k294 alt
  then flush_wakeups cc alt
  else plFail alt

let () = Jit.register "9ce251a8aa0a00808b7de3fc157037f1" (fun () ->
  let batch = "9ce251a8aa0a00808b7de3fc157037f1" in
  Jit.install batch "user" "currylist" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_list" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "notinv" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "intersectv" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eval" 4 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "notinv_3" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_3" 6 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "inv_2" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "subsetv" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_reduce" 2 (fun args ctx cc alt -> p9 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "diffv" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "small_subsetv" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "concatenate" 3 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "eval1" 3 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "listify_list" 4 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t_rule1" 8 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "intersectv_2" 4 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t_argvars" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "curry" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "make_list" 2 (fun args ctx cc alt -> p20 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_redex" 2 (fun args ctx cc alt -> p21 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_vars" 2 (fun args ctx cc alt -> p22 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_trans" 4 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t_rule2" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "relop" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_list" 2 (fun args ctx cc alt -> p26 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unionv_3" 6 (fun args ctx cc alt -> p27 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "t_append" 4 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "notinv_2" 2 (fun args ctx cc alt -> p29 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "try" 2 (fun args ctx cc alt -> p30 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "subsetv_2" 4 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "unionv" 3 (fun args ctx cc alt -> p32 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "inv" 2 (fun args ctx cc alt -> p33 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "diffv_2" 4 (fun args ctx cc alt -> p34 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "diffv_3" 6 (fun args ctx cc alt -> p35 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p36 args.(0) ctx cc alt);
  Jit.install batch "user" "t_def" 3 (fun args ctx cc alt -> p37 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "listify" 2 (fun args ctx cc alt -> p38 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unionv_2" 4 (fun args ctx cc alt -> p39 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t" 3 (fun args ctx cc alt -> p40 args.(0) args.(1) args.(2) ctx cc alt);
  ())
