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
let k200 : plTerm = (`List ((`Atom "-" : plTerm), []) : plTerm)
(* [[]] *)
let k205 : plTerm = (`List ((`Nil () : plTerm), []) : plTerm)
(* [fac(3),quick([3,1,2])] *)
let k293 : plTerm = (`List ((`Compound1 ("fac", (`Int (Z.of_int (3)) : plTerm)) : plTerm), [(`Compound1 ("quick", (`List ((`Int (Z.of_int (3)) : plTerm), [(`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (2)) : plTerm)]) : plTerm)) : plTerm)]) : plTerm)
(* fac(3) *)
let k294 : plTerm = (`Compound1 ("fac", (`Int (Z.of_int (3)) : plTerm)) : plTerm)
(* [quick([3,1,2])] *)
let k295 : plTerm = (`List ((`Compound1 ("quick", (`List ((`Int (Z.of_int (3)) : plTerm), [(`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (2)) : plTerm)]) : plTerm)) : plTerm), []) : plTerm)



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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok1 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 ctx cc alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok4 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok4 ()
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok56 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok56 ()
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify_nil a3 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok17 ()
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
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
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
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok19 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok19 ()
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
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok21 ()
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
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p6_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok3 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
  let[@local] ok279 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok279 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok279 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok15 ()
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
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok16 ()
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
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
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
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v1 v0 ctx cc alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "+" : plTerm); ok6 ()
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
  Jit.unify a0 (`Atom "+" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1+V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o5 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "-" : plTerm); ok8 ()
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
  Jit.unify a0 (`Atom "-" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1-V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o7 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "*" : plTerm); ok10 ()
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
  Jit.unify a0 (`Atom "*" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.mul (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o9 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "//" : plTerm); ok12 ()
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
  Jit.unify a0 (`Atom "//" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1//V2 => inline_is(general,unified) *)
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o11 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "mod" : plTerm); ok14 ()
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
  Jit.unify a0 (`Atom "mod" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1 mod V2 => inline_is(general,unified) *)
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o13 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)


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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok22 ()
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
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok23 ()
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
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p33_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p33_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok24 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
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
  let[@local] ok280 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c0_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok280 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok280 ()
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
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv(V1,V2) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p31_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok281 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c1_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok281 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok281 ()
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
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p31_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok34 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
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
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p12_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "-" : plTerm); ok45 ()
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
  Jit.unify a0 (`Atom "-" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0 is-V1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o44 ~me:Jit.me_is n1) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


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
  let[@local] ok261 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok261 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok261 ()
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
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then cc alt else plFail alt) in general ())

(* clause 1:  relop(>,V0,V1):-V0>V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok262 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok262 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok262 ()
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
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then cc alt else plFail alt) in general ())

(* clause 2:  relop(=<,V0,V1):-V0=<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: =< *)
  let[@local] ok263 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c2_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=<" || Stdlib.String.equal a "=<" then ok263 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=<" : plTerm); ok263 ()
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
  Jit.unify a0 (`Atom "=<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c2_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then cc alt else plFail alt) in general ())

(* clause 3:  relop(>=,V0,V1):-V0>=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: >= *)
  let[@local] ok264 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c3_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">=" || Stdlib.String.equal a ">=" then ok264 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">=" : plTerm); ok264 ()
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
  Jit.unify a0 (`Atom ">=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c3_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0>=V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then cc alt else plFail alt) in general ())

(* clause 4:  relop(=\=,V0,V1):-V0=\=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: =\= *)
  let[@local] ok265 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c4_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=\\=" || Stdlib.String.equal a "=\\=" then ok265 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=\\=" : plTerm); ok265 ()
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
  Jit.unify a0 (`Atom "=\\=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c4_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c4_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=\=V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then cc alt else plFail alt) in general ())

(* clause 5:  relop(=:=,V0,V1):-V0=:=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: =:= *)
  let[@local] ok266 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c5_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=:=" || Stdlib.String.equal a "=:=" then ok266 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=:=" : plTerm); ok266 ()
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
  Jit.unify a0 (`Atom "=:=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c5_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=:=V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then cc alt else plFail alt) in general ())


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
  let[@local] ok307 () =
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t296 = tail_of_CONS c in
        ((Jit.match_nil t296), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x297 = xs.(0) in let x300 = xs.(1) in let x301 = xs.(2) in
        let st = match pl_deref x297 with
          | `Compound2 ("=", x298, x299) ->
              (match Jit.unify_sync v0 x298 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_small_int x299 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0)))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_small_int x300 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x301 with
          | `Compound2 ("*", x302, x303) ->
              (match Jit.unify_sync v0 x302 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x303 with
                | `Compound1 ("fac", x304) ->
                    (match pl_deref x304 with
                      | `Pair (x305, x306) ->
                          (match Jit.unify_sync v0 x305 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x306 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "-" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "fac" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "*" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "fac" || Stdlib.String.equal a "fac" then ok307 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "fac" : plTerm); ok307 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: fac *)
and p37_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t308 = tail_of_CONS c in
        ((Jit.match_nil t308), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x309 = xs.(0) in let x312 = xs.(1) in let x313 = xs.(2) in
        let st = match pl_deref x309 with
          | `Compound2 ("=", x310, x311) ->
              (match Jit.unify_sync v0 x310 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_small_int x311 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0)))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_small_int x312 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x313 with
          | `Compound2 ("*", x314, x315) ->
              (match Jit.unify_sync v0 x314 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x315 with
                | `Compound1 ("fac", x316) ->
                    (match pl_deref x316 with
                      | `Pair (x317, x318) ->
                          (match Jit.unify_sync v0 x317 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x318 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "-" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "fac" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "*" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "fac" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  t_def(quick,[V0],cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: quick *)
  let[@local] ok336 () =
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t319 = tail_of_CONS c in
        ((Jit.match_nil t319), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x320 = xs.(0) in let x323 = xs.(1) in let x324 = xs.(2) in
        let st = match pl_deref x320 with
          | `Compound2 ("=", x321, x322) ->
              (match Jit.unify_sync v0 x321 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x322)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x323 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x324 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x325 = xs.(0) in let x329 = xs.(1) in let x330 = xs.(2) in
              let st = match pl_deref x325 with
                | `Compound2 ("=", x326, x328) ->
                    (let st = match pl_deref x326 with
                      | `Compound1 ("tl", x327) ->
                          (Jit.unify_sync v0 x327)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil x328)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x329 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x330 with
                | `Compound1 ("quick2", x331) ->
                    (match pl_deref x331 with
                      | `Compound2 ("split", x332, x334) ->
                          (let st = match pl_deref x332 with
                            | `Compound1 ("hd", x333) ->
                                (Jit.unify_sync v0 x333)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x334 with
                            | `Compound1 ("tl", x335) ->
                                (Jit.unify_sync v0 x335)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "quick2" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "quick" || Stdlib.String.equal a "quick" then ok336 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "quick" : plTerm); ok336 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: quick *)
and p37_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t337 = tail_of_CONS c in
        ((Jit.match_nil t337), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x338 = xs.(0) in let x341 = xs.(1) in let x342 = xs.(2) in
        let st = match pl_deref x338 with
          | `Compound2 ("=", x339, x340) ->
              (match Jit.unify_sync v0 x339 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x340)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x341 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x342 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x343 = xs.(0) in let x347 = xs.(1) in let x348 = xs.(2) in
              let st = match pl_deref x343 with
                | `Compound2 ("=", x344, x346) ->
                    (let st = match pl_deref x344 with
                      | `Compound1 ("tl", x345) ->
                          (Jit.unify_sync v0 x345)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil x346)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x347 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x348 with
                | `Compound1 ("quick2", x349) ->
                    (match pl_deref x349 with
                      | `Compound2 ("split", x350, x352) ->
                          (let st = match pl_deref x350 with
                            | `Compound1 ("hd", x351) ->
                                (Jit.unify_sync v0 x351)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x352 with
                            | `Compound1 ("tl", x353) ->
                                (Jit.unify_sync v0 x353)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "quick2" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "quick" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  t_def(quick2,[V0],append(quick(hd(V0)),quick(tl(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: quick2 *)
  let[@local] ok361 () =
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t354 = tail_of_CONS c in
        ((Jit.match_nil t354), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x355, x358) ->
        (let st = match pl_deref x355 with
          | `Compound1 ("quick", x356) ->
              (match pl_deref x356 with
                | `Compound1 ("hd", x357) ->
                    (Jit.unify_sync v0 x357)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x358 with
          | `Compound1 ("quick", x359) ->
              (match pl_deref x359 with
                | `Compound1 ("tl", x360) ->
                    (Jit.unify_sync v0 x360)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "quick2" || Stdlib.String.equal a "quick2" then ok361 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "quick2" : plTerm); ok361 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: quick2 *)
and p37_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t362 = tail_of_CONS c in
        ((Jit.match_nil t362), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x363, x366) ->
        (let st = match pl_deref x363 with
          | `Compound1 ("quick", x364) ->
              (match pl_deref x364 with
                | `Compound1 ("hd", x365) ->
                    (Jit.unify_sync v0 x365)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x366 with
          | `Compound1 ("quick", x367) ->
              (match pl_deref x367 with
                | `Compound1 ("tl", x368) ->
                    (Jit.unify_sync v0 x368)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "quick2" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 3:  t_def(split,[V1,V0],cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: split *)
  let[@local] ok398 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t369 = tail_of_CONS c in
        let st, v0 = match pl_deref t369 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t370 = tail_of_CONS c in
              ((Jit.match_nil t370), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x371 = xs.(0) in let x374 = xs.(1) in let x379 = xs.(2) in
        let st = match pl_deref x371 with
          | `Compound2 ("=", x372, x373) ->
              (match Jit.unify_sync v0 x372 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x373)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x374 with
          | #is_CONS as c ->
              (let h375 = head_of_CONS c and t378 = tail_of_CONS c in
              let st = match pl_deref h375 with
                | #is_CONS as c ->
                    (let h376 = head_of_CONS c and t377 = tail_of_CONS c in
                    match Jit.unify_sync v1 h376 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil t377)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil t378)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x379 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x380 = xs.(0) in let x384 = xs.(1) in let x391 = xs.(2) in
              let st = match pl_deref x380 with
                | `Compound2 ("=<", x381, x383) ->
                    (let st = match pl_deref x381 with
                      | `Compound1 ("hd", x382) ->
                          (Jit.unify_sync v0 x382)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x383)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x384 with
                | `Compound2 ("inserthead", x385, x387) ->
                    (let st = match pl_deref x385 with
                      | `Compound1 ("hd", x386) ->
                          (Jit.unify_sync v0 x386)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x387 with
                      | `Compound2 ("split", x388, x389) ->
                          (match Jit.unify_sync v1 x388 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x389 with
                            | `Compound1 ("tl", x390) ->
                                (Jit.unify_sync v0 x390)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserthead" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x391 with
                | `Compound2 ("inserttail", x392, x394) ->
                    (let st = match pl_deref x392 with
                      | `Compound1 ("hd", x393) ->
                          (Jit.unify_sync v0 x393)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x394 with
                      | `Compound2 ("split", x395, x396) ->
                          (match Jit.unify_sync v1 x395 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x396 with
                            | `Compound1 ("tl", x397) ->
                                (Jit.unify_sync v0 x397)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserttail" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "split" || Stdlib.String.equal a "split" then ok398 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "split" : plTerm); ok398 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: split *)
and p37_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t399 = tail_of_CONS c in
        let st, v0 = match pl_deref t399 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t400 = tail_of_CONS c in
              ((Jit.match_nil t400), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x401 = xs.(0) in let x404 = xs.(1) in let x409 = xs.(2) in
        let st = match pl_deref x401 with
          | `Compound2 ("=", x402, x403) ->
              (match Jit.unify_sync v0 x402 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x403)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x404 with
          | #is_CONS as c ->
              (let h405 = head_of_CONS c and t408 = tail_of_CONS c in
              let st = match pl_deref h405 with
                | #is_CONS as c ->
                    (let h406 = head_of_CONS c and t407 = tail_of_CONS c in
                    match Jit.unify_sync v1 h406 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_nil t407)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil t408)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x409 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x410 = xs.(0) in let x414 = xs.(1) in let x421 = xs.(2) in
              let st = match pl_deref x410 with
                | `Compound2 ("=<", x411, x413) ->
                    (let st = match pl_deref x411 with
                      | `Compound1 ("hd", x412) ->
                          (Jit.unify_sync v0 x412)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x413)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x414 with
                | `Compound2 ("inserthead", x415, x417) ->
                    (let st = match pl_deref x415 with
                      | `Compound1 ("hd", x416) ->
                          (Jit.unify_sync v0 x416)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x417 with
                      | `Compound2 ("split", x418, x419) ->
                          (match Jit.unify_sync v1 x418 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x419 with
                            | `Compound1 ("tl", x420) ->
                                (Jit.unify_sync v0 x420)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserthead" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x421 with
                | `Compound2 ("inserttail", x422, x424) ->
                    (let st = match pl_deref x422 with
                      | `Compound1 ("hd", x423) ->
                          (Jit.unify_sync v0 x423)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x424 with
                      | `Compound2 ("split", x425, x426) ->
                          (match Jit.unify_sync v1 x425 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x426 with
                            | `Compound1 ("tl", x427) ->
                                (Jit.unify_sync v0 x427)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserttail" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "split" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 4:  t_def(inserthead,[V1,V0],[[V1|hd(V0)]|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: inserthead *)
  let[@local] ok436 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t428 = tail_of_CONS c in
        let st, v0 = match pl_deref t428 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t429 = tail_of_CONS c in
              ((Jit.match_nil t429), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h430 = head_of_CONS c and t434 = tail_of_CONS c in
        let st = match pl_deref h430 with
          | #is_CONS as c ->
              (let h431 = head_of_CONS c and t432 = tail_of_CONS c in
              match Jit.unify_sync v1 h431 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t432 with
                | `Compound1 ("hd", x433) ->
                    (Jit.unify_sync v0 x433)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t434 with
          | `Compound1 ("tl", x435) ->
              (Jit.unify_sync v0 x435)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "inserthead" || Stdlib.String.equal a "inserthead" then ok436 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "inserthead" : plTerm); ok436 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: inserthead *)
and p37_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t437 = tail_of_CONS c in
        let st, v0 = match pl_deref t437 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t438 = tail_of_CONS c in
              ((Jit.match_nil t438), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h439 = head_of_CONS c and t443 = tail_of_CONS c in
        let st = match pl_deref h439 with
          | #is_CONS as c ->
              (let h440 = head_of_CONS c and t441 = tail_of_CONS c in
              match Jit.unify_sync v1 h440 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t441 with
                | `Compound1 ("hd", x442) ->
                    (Jit.unify_sync v0 x442)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t443 with
          | `Compound1 ("tl", x444) ->
              (Jit.unify_sync v0 x444)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "inserthead" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm)) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 5:  t_def(inserttail,[V1,V0],[hd(V0),V1|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: inserttail *)
  let[@local] ok453 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t445 = tail_of_CONS c in
        let st, v0 = match pl_deref t445 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t446 = tail_of_CONS c in
              ((Jit.match_nil t446), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h447 = head_of_CONS c and t449 = tail_of_CONS c in
        let st = match pl_deref h447 with
          | `Compound1 ("hd", x448) ->
              (Jit.unify_sync v0 x448)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t449 with
          | #is_CONS as c ->
              (let h450 = head_of_CONS c and t451 = tail_of_CONS c in
              match Jit.unify_sync v1 h450 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t451 with
                | `Compound1 ("tl", x452) ->
                    (Jit.unify_sync v0 x452)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "inserttail" || Stdlib.String.equal a "inserttail" then ok453 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "inserttail" : plTerm); ok453 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: inserttail *)
and p37_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t454 = tail_of_CONS c in
        let st, v0 = match pl_deref t454 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t455 = tail_of_CONS c in
              ((Jit.match_nil t455), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h456 = head_of_CONS c and t458 = tail_of_CONS c in
        let st = match pl_deref h456 with
          | `Compound1 ("hd", x457) ->
              (Jit.unify_sync v0 x457)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t458 with
          | #is_CONS as c ->
              (let h459 = head_of_CONS c and t460 = tail_of_CONS c in
              match Jit.unify_sync v1 h459 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t460 with
                | `Compound1 ("tl", x461) ->
                    (Jit.unify_sync v0 x461)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "inserttail" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 6:  t_def(append,[V1,V0],cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p37_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: append *)
  let[@local] ok475 () =
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t462 = tail_of_CONS c in
        let st, v0 = match pl_deref t462 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t463 = tail_of_CONS c in
              ((Jit.match_nil t463), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x464 = xs.(0) in let x467 = xs.(1) in let x468 = xs.(2) in
        let st = match pl_deref x464 with
          | `Compound2 ("=", x465, x466) ->
              (match Jit.unify_sync v1 x465 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x466)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x467 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x468 with
          | #is_CONS as c ->
              (let h469 = head_of_CONS c and t471 = tail_of_CONS c in
              let st = match pl_deref h469 with
                | `Compound1 ("hd", x470) ->
                    (Jit.unify_sync v1 x470)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t471 with
                | `Compound2 ("append", x472, x474) ->
                    (let st = match pl_deref x472 with
                      | `Compound1 ("tl", x473) ->
                          (Jit.unify_sync v1 x473)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x474)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "append" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "append" || Stdlib.String.equal a "append" then ok475 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "append" : plTerm); ok475 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: append *)
and p37_c6_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p37_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t476 = tail_of_CONS c in
        let st, v0 = match pl_deref t476 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t477 = tail_of_CONS c in
              ((Jit.match_nil t477), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x478 = xs.(0) in let x481 = xs.(1) in let x482 = xs.(2) in
        let st = match pl_deref x478 with
          | `Compound2 ("=", x479, x480) ->
              (match Jit.unify_sync v1 x479 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x480)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x481 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x482 with
          | #is_CONS as c ->
              (let h483 = head_of_CONS c and t485 = tail_of_CONS c in
              let st = match pl_deref h483 with
                | `Compound1 ("hd", x484) ->
                    (Jit.unify_sync v1 x484)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t485 with
                | `Compound2 ("append", x486, x488) ->
                    (let st = match pl_deref x486 with
                      | `Compound1 ("tl", x487) ->
                          (Jit.unify_sync v1 x487)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x488)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "append" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "append" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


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
  let[@local] ok282 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok282 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok282 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
  let[@local] ok493 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h491 = head_of_CONS c and t492 = tail_of_CONS c in
        match Jit.unify_sync v0 h491 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t492)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok493 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok493 ()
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
        (let h494 = head_of_CONS c and t495 = tail_of_CONS c in
        match Jit.unify_sync v0 h494 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t495)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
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
  let[@local] ok269 () =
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
        (let h268 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h268), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok269 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok269 ()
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
        (let h270 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h270), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V1,V2,V3,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok272 () =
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
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok272 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok272 ()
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
        (let h273 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h273), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv(V1,V3,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok275 () =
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
        (let h274 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h274), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok275 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok275 ()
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
        (let h276 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h276), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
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
        (let h201 = head_of_CONS c and t204 = tail_of_CONS c in
        let st = match pl_deref h201 with
          | #is_CONS as c ->
              (let h202 = head_of_CONS c and t203 = tail_of_CONS c in
              match Jit.unify_sync v0 h202 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil t203)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t204)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 ctx cc alt) alt) alt) alt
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
  match Jit.match_ground a1 k205 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k205 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 ctx cc alt) alt) alt) alt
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
        (let v0 = head_of_CONS c and t206 = tail_of_CONS c in
        ((Jit.match_nil t206), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k205 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c2_body v0 ctx cc alt
(* fast path, the first argument known from the index: [V0] *)
and p22_c2_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p22_c2_slow a0 a1 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [] *)
  let[@local] ok207 () =
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k205 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c2_body v0 ctx cc alt in
  (match pl_deref at with
   | `Nil _ -> ok207 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok207 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a1 k205 (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 ctx cc alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V4,[V1|V0],[V3|V2]] *)
  let st, v4, v1, v0, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t208 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t208 with
          | #is_CONS as c ->
              (let h209 = head_of_CONS c and t210 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h209 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t210 with
                | #is_CONS as c ->
                    (let h211 = head_of_CONS c and t212 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h211 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    ((Jit.match_nil t212), v3, v2))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v1, v0, v3, v2))
          | `V _ as v ->
              let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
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
        (let v4 = head_of_CONS c and t213 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t213 with
          | #is_CONS as c ->
              (let h214 = head_of_CONS c and t215 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h214 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t215 with
                | #is_CONS as c ->
                    (let h216 = head_of_CONS c and t217 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h216 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    ((Jit.match_nil t217), v3, v2))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v1, v0, v3, v2))
          | `V _ as v ->
              let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) and v3 = plFreeVarWithID (id + 5) and v2 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 (Jit.cons v6 v5) (fun alt -> Jit.unify a1 (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt) alt) alt) alt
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
        (let h219 = head_of_CONS c and t220 = tail_of_CONS c in
        match Jit.unify_sync v1 h219 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom t220 (`Atom "k" : plTerm) "k")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "k" : plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p23_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v1 (`Atom "k" : plTerm)) (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk218 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (* jit: V1\==V0 => inline_test *)
      (if (plTermCompare (v1) (v0) <> 0) then kk218 alt else plFail alt)) alt else plFail alt)) alt in (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then kk218 alt else plFail alt)))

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); p23_c1_body v0 v1 v2 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (`Atom "i" : plTerm) (fun alt -> flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h221 = head_of_CONS c and t222 = tail_of_CONS c in
        match Jit.unify_sync v1 h221 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom t222 (`Atom "k" : plTerm) "k")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "k" : plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p23_c2_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> Jit.unify a3 (Jit.cons v1 (`Atom "k" : plTerm)) (fun alt -> flush_wakeups (fun alt -> p23_c2_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt) alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [V5,V3,V4] *)
  let st, v5, v3, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v5 = head_of_CONS c and t227 = tail_of_CONS c in
        let st, v3, v4 = match pl_deref t227 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t228 = tail_of_CONS c in
              let st, v4 = match pl_deref t228 with
                | #is_CONS as c ->
                    (let v4 = head_of_CONS c and t229 = tail_of_CONS c in
                    ((Jit.match_nil t229), v4))
                | `V _ as v ->
                    let v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 Jit.nil); (Ok, v4)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v3, v4))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v4 Jit.nil)); (Ok, v3, v4)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v5, v3, v4))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v5 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))); (Ok, v5, v3, v4)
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))) (fun alt -> Jit.unify a3 v6 (fun alt -> flush_wakeups (fun alt -> p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c3_body v0 v2 v1 v5 v3 v4 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v10 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v7 = plFreeVarWithID (id + 4) and v13 = plFreeVarWithID (id + 5) and v8 = plFreeVarWithID (id + 6) in 
  (let kk226 = (fun alt ->
      (let kk225 = (fun alt ->
      (let kk223 = (fun alt ->
      (* jit: t_rule1(V0,V1,V7,V4,V2,V8,V3,V6) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v0) (v1) (v7) (v4) (v2) (v8) (v3) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> (let kk224 = (fun alt ->
      (* jit: V9\==[] => inline_test *)
      (if (plTermCompare (v9) (Jit.nil) <> 0) then kk223 alt else plFail alt)) in (* jit: V12=[V11,[V9|V10]] => inline_unify *)
      (if pl_unify v12 (Jit.cons v11 (Jit.cons (Jit.cons v9 v10) Jit.nil)) ctx alt then (match !pending_wakeups with [] -> kk224 alt | _ -> flush_wakeups kk224 alt) else plFail alt))) alt in (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then kk223 alt else plFail alt)))) in (* jit: V4=[V7|V12] => inline_unify *)
      (if pl_unify v4 (Jit.cons v7 v12) ctx alt then (match !pending_wakeups with [] -> kk225 alt | _ -> flush_wakeups kk225 alt) else plFail alt))) in (* jit: V3=[V8|V13] => inline_unify *)
      (if pl_unify v3 (Jit.cons v8 v13) ctx alt then (match !pending_wakeups with [] -> kk226 alt | _ -> flush_wakeups kk226 alt) else plFail alt))

(* clause 4:  t_trans(V0,[V3,V2|V1],[V6,V4,V5],V7):-V4=[V10|V16],V5=[V15,V9,V14],V14=[V13|V12],V9=[V8|V11],t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t234 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t234 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [V6,V4,V5] *)
  let st, v6, v4, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v6 = head_of_CONS c and t235 = tail_of_CONS c in
        let st, v4, v5 = match pl_deref t235 with
          | #is_CONS as c ->
              (let v4 = head_of_CONS c and t236 = tail_of_CONS c in
              let st, v5 = match pl_deref t236 with
                | #is_CONS as c ->
                    (let v5 = head_of_CONS c and t237 = tail_of_CONS c in
                    ((Jit.match_nil t237), v5))
                | `V _ as v ->
                    let v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 Jit.nil); (Ok, v5)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v4, v5))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v5 Jit.nil)); (Ok, v4, v5)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v6, v4, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))); (Ok, v6, v4, v5)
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a2 (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))) (fun alt -> Jit.unify a3 v7 (fun alt -> flush_wakeups (fun alt -> p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v11 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) and v13 = plFreeVarWithID (id + 3) and v14 = plFreeVarWithID (id + 4) and v9 = plFreeVarWithID (id + 5) and v15 = plFreeVarWithID (id + 6) and v16 = plFreeVarWithID (id + 7) and v10 = plFreeVarWithID (id + 8) in 
  (let kk233 = (fun alt ->
      (let kk232 = (fun alt ->
      (let kk231 = (fun alt ->
      (let kk230 = (fun alt ->
      (* jit: t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v2) (v8) (v9) (v3) (v10) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=[V8|V11] => inline_unify *)
      (if pl_unify v9 (Jit.cons v8 v11) ctx alt then (match !pending_wakeups with [] -> kk230 alt | _ -> flush_wakeups kk230 alt) else plFail alt))) in (* jit: V14=[V13|V12] => inline_unify *)
      (if pl_unify v14 (Jit.cons v13 v12) ctx alt then (match !pending_wakeups with [] -> kk231 alt | _ -> flush_wakeups kk231 alt) else plFail alt))) in (* jit: V5=[V15,V9,V14] => inline_unify *)
      (if pl_unify v5 (Jit.cons v15 (Jit.cons v9 (Jit.cons v14 Jit.nil))) ctx alt then (match !pending_wakeups with [] -> kk232 alt | _ -> flush_wakeups kk232 alt) else plFail alt))) in (* jit: V4=[V10|V16] => inline_unify *)
      (if pl_unify v4 (Jit.cons v10 v16) ctx alt then (match !pending_wakeups with [] -> kk233 alt | _ -> flush_wakeups kk233 alt) else plFail alt))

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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v1 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "b" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v7))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v7 (Jit.cons v1 (`Atom "b" : plTerm))), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v7 (Jit.cons v1 (`Atom "b" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
              let v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 (`Atom "c" : plTerm)); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 (Jit.cons v7 (`Atom "c" : plTerm))), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v4 (Jit.cons v7 (`Atom "c" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
              let v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 (`Atom "s" : plTerm)); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v8, v7))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v8 (Jit.cons v7 (`Atom "s" : plTerm))); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v8 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v8 (Jit.cons v7 (`Atom "s" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
        (let h238 = head_of_CONS c and t239 = tail_of_CONS c in
        match Jit.unify_sync v5 h238 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t239 with
          | #is_CONS as c ->
              (let h240 = head_of_CONS c and t241 = tail_of_CONS c in
              match Jit.unify_sync v1 h240 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom t241 (`Atom "c" : plTerm) "c")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "c" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v5 (Jit.cons v1 (`Atom "c" : plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v5 (Jit.cons v1 (`Atom "c" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
        (let v8 = head_of_CONS c and t242 = tail_of_CONS c in
        ((match pl_deref t242 with
          | #is_CONS as c ->
              (let h243 = head_of_CONS c and t244 = tail_of_CONS c in
              match Jit.unify_sync v1 h243 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom t244 (`Atom "s" : plTerm) "s")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "s" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 (`Atom "s" : plTerm))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v8 (Jit.cons v1 (`Atom "s" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
        (let h245 = head_of_CONS c and t246 = tail_of_CONS c in
        match Jit.unify_sync v5 h245 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t246 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t247 = tail_of_CONS c in
              ((match pl_deref t247 with
                | #is_CONS as c ->
                    (let h248 = head_of_CONS c and t249 = tail_of_CONS c in
                    match Jit.unify_sync v1 h248 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom t249 (`Atom "cp" : plTerm) "cp")
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "cp" : plTerm))
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail), v8))
          | `V _ as v ->
              let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm))), v8)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm)))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm)))) (fun alt -> flush_wakeups (fun alt -> p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
        (let v9 = head_of_CONS c and t250 = tail_of_CONS c in
        let st, v8 = match pl_deref t250 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t251 = tail_of_CONS c in
              ((match pl_deref t251 with
                | #is_CONS as c ->
                    (let h252 = head_of_CONS c and t253 = tail_of_CONS c in
                    match Jit.unify_sync v1 h252 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom t253 (`Atom "sp" : plTerm) "sp")
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "sp" : plTerm))
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail), v8))
          | `V _ as v ->
              let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm))), v8)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v9, v8))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v9 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm)))), v9, v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v9 = plFreeVarWithID (id + 8) and v8 = plFreeVarWithID (id + 9) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm)))) (fun alt -> flush_wakeups (fun alt -> p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
        (let h254 = head_of_CONS c and t255 = tail_of_CONS c in
        match Jit.unify_sync v2 h254 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t255)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v2 v1) (fun alt -> flush_wakeups (fun alt -> p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
        (let v8 = head_of_CONS c and t256 = tail_of_CONS c in
        ((match pl_deref t256 with
          | #is_CONS as c ->
              (let h257 = head_of_CONS c and t258 = tail_of_CONS c in
              match Jit.unify_sync v2 h257 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t258 with
                | #is_CONS as c ->
                    (let h259 = head_of_CONS c and t260 = tail_of_CONS c in
                    match Jit.unify_sync v1 h259 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom t260 (`Atom "bp" : plTerm) "bp")
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "bp" : plTerm))
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))) (fun alt -> flush_wakeups (fun alt -> p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok57 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p18_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p38_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c0_body v0 (ctx:pl_context) cc alt =
  (let kk489 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then kk489 alt else plFail alt)) alt in (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then kk489 alt else plFail alt)))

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p38_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p38_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk490 = (fun alt ->
      (* jit: listify_list(1,V3,V2,V0) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V2,V1,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v2) (v1) (v3) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk490 alt | _ -> flush_wakeups kk490 alt) else plFail alt))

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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p15_c0_body v0 v1 v2 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify_nil a3 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk46 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk46 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk46 alt else plFail alt) in general ()))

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
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p15_c1_body v0 v1 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v4 v3 ctx cc alt) alt) alt) alt) alt) alt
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
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: listify_list(V5,V1,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: listify(V6,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: listify_list(V5,V1,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk47 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk47 alt else plFail alt) in general ()))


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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p40_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
        (let h277 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h277), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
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
        (let h278 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h278), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p28_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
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
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v1 v0 ctx cc alt) alt) alt) alt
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
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (`Atom "." : plTerm)); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (`Atom "." : plTerm))); (Ok, v3, v2)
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "." : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))); (Ok, v1, v0)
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
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (`Atom "." : plTerm)); (Ok, v2)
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "." : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (`Atom "." : plTerm))) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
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
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c2_body v1 v0 ctx cc alt) alt) alt) alt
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
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c5_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c6_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c7_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c8_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c9_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c10_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c11_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c12_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c13_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c14_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c15_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c16_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c17_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt) in let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c16_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = (Jit.cons v1 (`Atom "=" : plTerm)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c15_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v3 and at = (Jit.cons v2 v1) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c14_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v3 and at = (Jit.cons v2 v1) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c13_k a0 ah at a1 ctx cc alt)) alt) in let v1 = plFreshVar () in  let ah = v1 and at = (`Atom "tl" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c12_k a0 ah at a1 ctx cc alt)) alt) in let v1 = plFreshVar () in  let ah = v1 and at = (`Atom "hd" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c11_k a0 ah at a1 ctx cc alt)) alt) in let v1 = plFreshVar () in  let ah = v1 and at = (`Atom "apply" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c10_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v0 and at = (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c9_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in  let ah = v2 and at = (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c8_k a0 ah at a1 ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = v0 and at = (`Atom "i" : plTerm) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c7_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = (Jit.cons v0 (`Atom "k" : plTerm)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c6_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v1 and at = (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c5_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v2 and at = (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c4_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v3 and at = (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c3_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in  let ah = v2 and at = (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c2_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in  let ah = v3 and at = (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c1_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 4 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in  let ah = v4 and at = (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p21_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Cons (ah, at) -> p21_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c3_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c8_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c9_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c10_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c11_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c12_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c13_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c14_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c15_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c16_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p21_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c3_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c8_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c9_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c10_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c11_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c12_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c13_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c14_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c15_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c16_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p21_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c3_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c8_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c9_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c10_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c11_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c12_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c13_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c14_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c15_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c16_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt))
  | _ -> p21_c17 a0 a1 ctx cc alt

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
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "sp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v3, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))))); (Ok, v4, v3, v1, v0)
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
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v2)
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
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t75)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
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
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "sp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))); (Ok, v3, v1, v0)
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
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v2)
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
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t85)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c0_body v4 v3 v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v4 v3 v1 v0 v2 ctx cc alt) alt) alt) alt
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
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "bp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))))); (Ok, v3, v2, v1, v0)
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t93 with
          | #is_CONS as c ->
              (let h94 = head_of_CONS c and t95 = tail_of_CONS c in
              match Jit.unify_sync v1 h94 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t95)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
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
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "bp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))); (Ok, v2, v1, v0)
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t102 with
          | #is_CONS as c ->
              (let h103 = head_of_CONS c and t104 = tail_of_CONS c in
              match Jit.unify_sync v1 h103 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t104)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0)) (fun alt -> flush_wakeups cc alt) alt) alt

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
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "cp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v3, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v2, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))))); (Ok, v2, v3, v1, v0)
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
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t114)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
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
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "cp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))); (Ok, v3, v1, v0)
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
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t123)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))))) (fun alt -> Jit.unify a1 (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0)) (fun alt -> flush_wakeups cc alt) alt) alt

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
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "s" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm)))); (Ok, v3, v2, v0)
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
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t129 with
          | #is_CONS as c ->
              (let h130 = head_of_CONS c and t131 = tail_of_CONS c in
              match Jit.unify_sync v1 h130 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t131)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "s" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))); (Ok, v2, v0)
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
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t136 with
          | #is_CONS as c ->
              (let h137 = head_of_CONS c and t138 = tail_of_CONS c in
              match Jit.unify_sync v1 h137 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t138)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c3_body v3 v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm)))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)) (fun alt -> flush_wakeups (fun alt -> p21_c3_body v3 v2 v0 v1 ctx cc alt) alt) alt) alt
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
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "b" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm)))); (Ok, v2, v1, v0)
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t145)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "b" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))); (Ok, v1, v0)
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t151)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm)))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v2 v1) v0) (fun alt -> flush_wakeups cc alt) alt) alt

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
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "c" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v1, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm)))); (Ok, v1, v2, v0)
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 v0))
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "c" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))); (Ok, v2, v0)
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
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm)))) (fun alt -> Jit.unify a1 (Jit.cons v2 (Jit.cons v1 v0)) (fun alt -> flush_wakeups cc alt) alt) alt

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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "k" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "k" : plTerm))); (Ok, v1, v0)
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
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "k" : plTerm)); (Ok, v0)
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
  Jit.unify a0 (Jit.cons v1 (Jit.cons v0 (`Atom "k" : plTerm))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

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
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "i" : plTerm)); (Ok, v0)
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok169 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 (`Atom "i" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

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
                    let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v0, v1))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v0, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v0, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm)))); (Ok, v2, v0, v1)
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
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v0, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v0, v1)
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
  Jit.unify a0 (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm)))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c8_body v2 v0 v1 ctx cc alt) alt) alt) alt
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
                    let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v1))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v0, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm)))); (Ok, v0, v2, v1)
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
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm)))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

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
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "apply" : plTerm)); (Ok, v1)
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "apply" : plTerm); ok182 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (Jit.cons v1 (`Atom "apply" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c10_body v1 v0 ctx cc alt) alt) alt) alt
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
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "hd" : plTerm)); (Ok, v1)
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "hd" : plTerm); ok184 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (Jit.cons v1 (`Atom "hd" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c11_body v1 v0 ctx cc alt) alt) alt) alt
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
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "tl" : plTerm)); (Ok, v1)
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "tl" : plTerm); ok186 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (Jit.cons v1 (`Atom "tl" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c12_body v1 v0 ctx cc alt) alt) alt) alt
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
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c13_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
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
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c14_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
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
        (let v2 = head_of_CONS c and t197 = tail_of_CONS c in
        let st, v1 = match pl_deref t197 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t198 = tail_of_CONS c in
              ((Jit.match_atom t198 (`Atom "=" : plTerm) "="), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "=" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "=" : plTerm))); (Ok, v2, v1)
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
        (let v1 = head_of_CONS c and t199 = tail_of_CONS c in
        ((Jit.match_atom t199 (`Atom "=" : plTerm) "="), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "=" : plTerm)); (Ok, v1)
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
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (`Atom "=" : plTerm))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c15_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c15_body v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: t_reduce(V1,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V3) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk195 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt194 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=false => inline_unify *)
      (if pl_unify v0 (`Atom "false" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk195 alt | _ -> flush_wakeups kk195 alt) else plFail alt)) alt194 in (let kk196 = (fun _ -> scc_prune alt194; let alt = alt194 in (* jit: V0=true => inline_unify *)
      (if pl_unify v0 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk195 alt | _ -> flush_wakeups kk195 alt) else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk196 alt | _ -> flush_wakeups kk196 alt) else plFail alt))))) alt) alt else plFail alt)) alt) alt else plFail alt)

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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c16_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c16_body v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[-]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r188 [| v1; k200 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c17_body v1 v0 ctx cc alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok32 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok32 ()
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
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
  let[@local] ok285 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h283 = head_of_CONS c and t284 = tail_of_CONS c in
        match Jit.unify_sync v0 h283 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t284)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok285 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok285 ()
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
        (let h286 = head_of_CONS c and t287 = tail_of_CONS c in
        match Jit.unify_sync v0 h286 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t287)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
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
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p34_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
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
  let[@local] ok289 () =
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
        (let h288 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h288), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok289 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok289 ()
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
        (let h290 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h290), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p35_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V2|V3],V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok291 () =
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
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok291 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok291 ()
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
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p35_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V3,V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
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
  p35_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok292 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok292 ()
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
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p35_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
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
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok33 ()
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
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt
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
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "." : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "." : plTerm))); (Ok, v2, v1)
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
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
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
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "." : plTerm)); (Ok, v1)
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
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (`Atom "." : plTerm))) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p30_c0_body v1 v0 ctx cc alt) alt) alt) alt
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
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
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
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 Jit.nil); (Ok, v2)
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
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p13_c0_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 Jit.nil)) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> flush_wakeups (fun alt -> p13_c0_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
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
  let[@local] ok267 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok267 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok267 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p26_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify_nil a1 (fun alt -> flush_wakeups cc alt) alt) alt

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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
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
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p26_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
  | `V _ as v -> (let ah = k294 and at = k295 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p36_c0_k a0 ah at ctx cc alt)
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
  match Jit.match_ground a0 k293 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [fac(3),quick([3,1,2])] *)
and p36_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p36_c0_slow a0 ctx cc alt in
  (* arg 1, head: fac(3) *)
  match Jit.match_ground ah k294 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: [quick([3,1,2])] *)
  match Jit.match_ground at k295 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k293 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "06fc5d397b60283bb38c135bf1aae9af" (fun () ->
  let batch = "06fc5d397b60283bb38c135bf1aae9af" in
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
