[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let o2 = Jit.op2 "+"
let o3 = Jit.op2 "-"
let o4 = Jit.op2 "*"
let o5 = Jit.op2 "//"
let o6 = Jit.op2 "mod"
let o25 = Jit.op1 "-"
let r37 = Jit.find_ref "user" "atomic" 1
(* [+,-,*,//,mod] *)
let k161 : plTerm = (`List ((`Atom "+" : plTerm), [(`Atom "-" : plTerm); (`Atom "*" : plTerm); (`Atom "//" : plTerm); (`Atom "mod" : plTerm)]) : plTerm)
let r162 = Jit.find_ref "user" "member" 2
(* [<,>,=<,>=,=\=,=:=] *)
let k166 : plTerm = (`List ((`Atom "<" : plTerm), [(`Atom ">" : plTerm); (`Atom "=<" : plTerm); (`Atom ">=" : plTerm); (`Atom "=\\=" : plTerm); (`Atom "=:=" : plTerm)]) : plTerm)
(* [-] *)
let k174 : plTerm = (`List ((`Atom "-" : plTerm), []) : plTerm)
(* [[]] *)
let k179 : plTerm = (`List ((`Nil () : plTerm), []) : plTerm)
(* [fac(3),quick([3,1,2])] *)
let k248 : plTerm = (`List ((`Compound1 ("fac", (`Int (Z.of_int (3)) : plTerm)) : plTerm), [(`Compound1 ("quick", (`List ((`Int (Z.of_int (3)) : plTerm), [(`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (2)) : plTerm)]) : plTerm)) : plTerm)]) : plTerm)
(* fac(3) *)
let k249 : plTerm = (`Compound1 ("fac", (`Int (Z.of_int (3)) : plTerm)) : plTerm)
(* [quick([3,1,2])] *)
let k250 : plTerm = (`List ((`Compound1 ("quick", (`List ((`Int (Z.of_int (3)) : plTerm), [(`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (2)) : plTerm)]) : plTerm)) : plTerm), []) : plTerm)



(* ==========================================================================
   user:currylist/3

   %% clause 0:  currylist([],V0,V0):-!.
   %% clause 1:  currylist([V1|V0],V2,V3):-curry(V1,V4),currylist(V0,V2,[V4|V3]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p0_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  currylist([],V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c0_body v0 ctx cc alt
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  currylist([V1|V0],V2,V3):-curry(V1,V4),currylist(V0,V2,[V4|V3]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p0_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p0_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: curry(V1,V4) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: currylist(V0,V2,[V4|V3]) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) ((Jit.cons v4 v3)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:curry/2

   %% clause 0:  curry(V0,V0):-(var(V0);atomic(V0)),!.
   %% clause 1:  curry([V2|V1],V0):-currylist(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> p19_c0 a0 a1 ctx cc alt

(* clause 0:  curry(V0,V0):-(var(V0);atomic(V0)),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 (ctx:pl_context) cc alt =
  (let kk36 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then kk36 alt else plFail alt)) alt in (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then kk36 alt else plFail alt)))

(* clause 1:  curry([V2|V1],V0):-currylist(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p19_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: currylist(V1,V0,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p3_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p3_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p3_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V2,V1,V0,V3) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p17_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p17_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p17_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p17_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p17_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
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
      match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: intersectv_3(V5,V2,V3,V1,V0,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p6_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p6_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p6_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 (`Atom "<" : plTerm) with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
(* fast path, the first argument known from the index: < *)
and p6_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V1,V2,V3,V4) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 (`Atom "=" : plTerm) with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
        (let h7 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h7), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p6_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
        (let h8 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h8), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv(V1,V3,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
(* fast path, the first argument known from the index: > *)
and p6_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p6_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V3,V0,V1,V4) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersectv_list/3

   %% clause 0:  intersectv_list([],V0,V1):-V0=V1.
   %% clause 1:  intersectv_list([V1|V0],V2,V3):-intersectv(V1,V2,V4),intersectv_list(V0,V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p1_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p1_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p1_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p1_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_list([],V0,V1):-V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [] *)
and p1_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)

(* clause 1:  intersectv_list([V1|V0],V2,V3):-intersectv(V1,V2,V4),intersectv_list(V0,V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p1_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p1_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: intersectv(V1,V2,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersectv_list(V0,V4,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:notinv_2/2

   %% clause 0:  notinv_2([],V0).
   %% clause 1:  notinv_2([V2|V1],V0):-compare(V3,V0,V2),notinv_3(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p29_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p29_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p29_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p29_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p29_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  notinv_2([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p29_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* fast path, the first argument known from the index: [] *)
and p29_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  notinv_2([V2|V1],V0):-compare(V3,V0,V2),notinv_3(V3,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p29_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p29_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p29_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V0,V2) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v0) (v2) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: notinv_3(V3,V0,V1) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:notinv_3/3

   %% clause 0:  notinv_3(<,V0,V1).
   %% clause 1:  notinv_3(>,V0,V1):-notinv_2(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "<" -> p5_c0_k a0 a1 a2 ctx cc alt | ">" -> p5_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  notinv_3(<,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 (`Atom "<" : plTerm) with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* fast path, the first argument known from the index: < *)
and p5_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  notinv_3(>,V0,V1):-notinv_2(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p5_c1_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p5_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: notinv_2(V1,V0) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:notinv/2

   %% clause 0:  notinv(V1,V0):-notinv_2(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p2_c0 a0 a1 ctx cc alt

(* clause 0:  notinv(V1,V0):-notinv_2(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p2_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: notinv_2(V0,V1) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "*" -> p4_c2_k a0 a1 a2 a3 ctx cc alt | "+" -> p4_c0_k a0 a1 a2 a3 ctx cc alt | "-" -> p4_c1_k a0 a1 a2 a3 ctx cc alt | "//" -> p4_c3_k a0 a1 a2 a3 ctx cc alt | "mod" -> p4_c4_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  eval(+,V0,V1,V2):-V0 is V1+V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: + *)
  match Jit.match_atomic a0 (`Atom "+" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c0_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: + *)
and p4_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "+" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1+V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* clause 1:  eval(-,V0,V1,V2):-V0 is V1-V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: - *)
  match Jit.match_atomic a0 (`Atom "-" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c1_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: - *)
and p4_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "-" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1-V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* clause 2:  eval( *,V0,V1,V2):-V0 is V1*V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: * *)
  match Jit.match_atomic a0 (`Atom "*" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c2_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: * *)
and p4_c2_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "*" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.mul (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o4 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* clause 3:  eval(//,V0,V1,V2):-V0 is V1//V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: // *)
  match Jit.match_atomic a0 (`Atom "//" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c3_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: // *)
and p4_c3_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "//" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1//V2 => inline_is(general,unified) *)
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o5 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)

(* clause 4:  eval(mod,V0,V1,V2):-V0 is V1 mod V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: mod *)
  match Jit.match_atomic a0 (`Atom "mod" : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c4_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: mod *)
and p4_c4_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "mod" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0 is V1 mod V2 => inline_is(general,unified) *)
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o6 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p7_c0_k a0 a1 a2 ctx cc alt | ">" -> p7_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 (`Atom "=" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* fast path, the first argument known from the index: = *)
and p7_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c1_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p7_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V1) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p33_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 ctx cc alt | Ok ->
  p33_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p33_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: inv_2(V3,V2,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p8_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p8_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p8_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p8_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* fast path, the first argument known from the index: [] *)
and p8_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p8_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 ctx cc alt | [] ->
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
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V3,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v3) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: subsetv_2(V4,V3,V2,V0) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v4) (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p31 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p31_c0_k a0 a1 a2 a3 ctx cc alt | ">" -> p31_c1_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 (`Atom "=" : plTerm) with
  | Fail -> plFail alt | Slow -> p31_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c0_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p31_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv(V1,V2) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p31_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c1_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p31_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p31_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p31_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv([V0|V1],V2) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v0 v1)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:concatenate/3

   %% clause 0:  concatenate([],V0,V0).
   %% clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p12_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p12_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p12_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p12_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  concatenate([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p12_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h16 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h16), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p12_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h17 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h17), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: concatenate(V0,V2,V3) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:eval1/3

   %% clause 0:  eval1(-,V0,V1):-V0 is-V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "-" -> p14_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  eval1(-,V0,V1):-V0 is-V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: - *)
  match Jit.match_atomic a0 (`Atom "-" : plTerm) with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p14_c0_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: - *)
and p14_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p14_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "-" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0 is-V1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o25 ~me:Jit.me_is n1) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c5 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "<" -> p25_c0_k a0 a1 a2 ctx cc alt | "=:=" -> p25_c5_k a0 a1 a2 ctx cc alt | "=<" -> p25_c2_k a0 a1 a2 ctx cc alt | "=\\=" -> p25_c4_k a0 a1 a2 ctx cc alt | ">" -> p25_c1_k a0 a1 a2 ctx cc alt | ">=" -> p25_c3_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  relop(<,V0,V1):-V0<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 (`Atom "<" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c0_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p25_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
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
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p25_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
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
  match !pending_wakeups with _ :: _ -> p25_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: =< *)
  match Jit.match_atomic a0 (`Atom "=<" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c2_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: =< *)
and p25_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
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
  match !pending_wakeups with _ :: _ -> p25_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: >= *)
  match Jit.match_atomic a0 (`Atom ">=" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c3_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: >= *)
and p25_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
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
  match !pending_wakeups with _ :: _ -> p25_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: =\= *)
  match Jit.match_atomic a0 (`Atom "=\\=" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c4_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: =\= *)
and p25_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c4_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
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
  match !pending_wakeups with _ :: _ -> p25_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: =:= *)
  match Jit.match_atomic a0 (`Atom "=:=" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c5_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: =:= *)
and p25_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p37_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "append" -> p37_c6_k a0 a1 a2 ctx cc alt | "fac" -> p37_c0_k a0 a1 a2 ctx cc alt | "inserthead" -> p37_c4_k a0 a1 a2 ctx cc alt | "inserttail" -> p37_c5_k a0 a1 a2 ctx cc alt | "quick" -> p37_c1_k a0 a1 a2 ctx cc alt | "quick2" -> p37_c2_k a0 a1 a2 ctx cc alt | "split" -> p37_c3_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  t_def(fac,[V0],cond(V0=0,1,V0*fac(V0-1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: fac *)
  match Jit.match_atomic a0 (`Atom "fac" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t251 = tail_of_CONS c in
        ((Jit.match_atomic t251 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x252 = xs.(0) in let x255 = xs.(1) in let x256 = xs.(2) in
        let st = match pl_deref x252 with
          | `Compound2 ("=", x253, x254) ->
              (match Jit.unify_sync v0 x253 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x254 (`Int (Z.of_int (0)) : plTerm))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x255 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x256 with
          | `Compound2 ("*", x257, x258) ->
              (match Jit.unify_sync v0 x257 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x258 with
                | `Compound1 ("fac", x259) ->
                    (match pl_deref x259 with
                      | `Pair (x260, x261) ->
                          (match Jit.unify_sync v0 x260 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_atomic x261 (`Int (Z.of_int (1)) : plTerm))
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
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: fac *)
and p37_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t262 = tail_of_CONS c in
        ((Jit.match_atomic t262 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x263 = xs.(0) in let x266 = xs.(1) in let x267 = xs.(2) in
        let st = match pl_deref x263 with
          | `Compound2 ("=", x264, x265) ->
              (match Jit.unify_sync v0 x264 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x265 (`Int (Z.of_int (0)) : plTerm))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x266 (`Int (Z.of_int (1)) : plTerm) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x267 with
          | `Compound2 ("*", x268, x269) ->
              (match Jit.unify_sync v0 x268 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x269 with
                | `Compound1 ("fac", x270) ->
                    (match pl_deref x270 with
                      | `Pair (x271, x272) ->
                          (match Jit.unify_sync v0 x271 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_atomic x272 (`Int (Z.of_int (1)) : plTerm))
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
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "fac" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; (`Int (Z.of_int (0)) : plTerm) |]) :> plTerm); (`Int (Z.of_int (1)) : plTerm); ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  t_def(quick,[V0],cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quick *)
  match Jit.match_atomic a0 (`Atom "quick" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t273 = tail_of_CONS c in
        ((Jit.match_atomic t273 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x274 = xs.(0) in let x277 = xs.(1) in let x278 = xs.(2) in
        let st = match pl_deref x274 with
          | `Compound2 ("=", x275, x276) ->
              (match Jit.unify_sync v0 x275 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x276 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x277 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x278 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x279 = xs.(0) in let x283 = xs.(1) in let x284 = xs.(2) in
              let st = match pl_deref x279 with
                | `Compound2 ("=", x280, x282) ->
                    (let st = match pl_deref x280 with
                      | `Compound1 ("tl", x281) ->
                          (Jit.unify_sync v0 x281)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic x282 Jit.nil)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x283 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x284 with
                | `Compound1 ("quick2", x285) ->
                    (match pl_deref x285 with
                      | `Compound2 ("split", x286, x288) ->
                          (let st = match pl_deref x286 with
                            | `Compound1 ("hd", x287) ->
                                (Jit.unify_sync v0 x287)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x288 with
                            | `Compound1 ("tl", x289) ->
                                (Jit.unify_sync v0 x289)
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
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: quick *)
and p37_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t290 = tail_of_CONS c in
        ((Jit.match_atomic t290 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x291 = xs.(0) in let x294 = xs.(1) in let x295 = xs.(2) in
        let st = match pl_deref x291 with
          | `Compound2 ("=", x292, x293) ->
              (match Jit.unify_sync v0 x292 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x293 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x294 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x295 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x296 = xs.(0) in let x300 = xs.(1) in let x301 = xs.(2) in
              let st = match pl_deref x296 with
                | `Compound2 ("=", x297, x299) ->
                    (let st = match pl_deref x297 with
                      | `Compound1 ("tl", x298) ->
                          (Jit.unify_sync v0 x298)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic x299 Jit.nil)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x300 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x301 with
                | `Compound1 ("quick2", x302) ->
                    (match pl_deref x302 with
                      | `Compound2 ("split", x303, x305) ->
                          (let st = match pl_deref x303 with
                            | `Compound1 ("hd", x304) ->
                                (Jit.unify_sync v0 x304)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x305 with
                            | `Compound1 ("tl", x306) ->
                                (Jit.unify_sync v0 x306)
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
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "quick" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  t_def(quick2,[V0],append(quick(hd(V0)),quick(tl(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quick2 *)
  match Jit.match_atomic a0 (`Atom "quick2" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t307 = tail_of_CONS c in
        ((Jit.match_atomic t307 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x308, x311) ->
        (let st = match pl_deref x308 with
          | `Compound1 ("quick", x309) ->
              (match pl_deref x309 with
                | `Compound1 ("hd", x310) ->
                    (Jit.unify_sync v0 x310)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x311 with
          | `Compound1 ("quick", x312) ->
              (match pl_deref x312 with
                | `Compound1 ("tl", x313) ->
                    (Jit.unify_sync v0 x313)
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
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: quick2 *)
and p37_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t314 = tail_of_CONS c in
        ((Jit.match_atomic t314 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x315, x318) ->
        (let st = match pl_deref x315 with
          | `Compound1 ("quick", x316) ->
              (match pl_deref x316 with
                | `Compound1 ("hd", x317) ->
                    (Jit.unify_sync v0 x317)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x318 with
          | `Compound1 ("quick", x319) ->
              (match pl_deref x319 with
                | `Compound1 ("tl", x320) ->
                    (Jit.unify_sync v0 x320)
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
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "quick2" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 3:  t_def(split,[V1,V0],cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: split *)
  match Jit.match_atomic a0 (`Atom "split" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t321 = tail_of_CONS c in
        let st, v0 = match pl_deref t321 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t322 = tail_of_CONS c in
              ((Jit.match_atomic t322 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x323 = xs.(0) in let x326 = xs.(1) in let x331 = xs.(2) in
        let st = match pl_deref x323 with
          | `Compound2 ("=", x324, x325) ->
              (match Jit.unify_sync v0 x324 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x325 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x326 with
          | #is_CONS as c ->
              (let h327 = head_of_CONS c and t330 = tail_of_CONS c in
              let st = match pl_deref h327 with
                | #is_CONS as c ->
                    (let h328 = head_of_CONS c and t329 = tail_of_CONS c in
                    match Jit.unify_sync v1 h328 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic t329 Jit.nil)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic t330 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x331 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x332 = xs.(0) in let x336 = xs.(1) in let x343 = xs.(2) in
              let st = match pl_deref x332 with
                | `Compound2 ("=<", x333, x335) ->
                    (let st = match pl_deref x333 with
                      | `Compound1 ("hd", x334) ->
                          (Jit.unify_sync v0 x334)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x335)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x336 with
                | `Compound2 ("inserthead", x337, x339) ->
                    (let st = match pl_deref x337 with
                      | `Compound1 ("hd", x338) ->
                          (Jit.unify_sync v0 x338)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x339 with
                      | `Compound2 ("split", x340, x341) ->
                          (match Jit.unify_sync v1 x340 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x341 with
                            | `Compound1 ("tl", x342) ->
                                (Jit.unify_sync v0 x342)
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
              match pl_deref x343 with
                | `Compound2 ("inserttail", x344, x346) ->
                    (let st = match pl_deref x344 with
                      | `Compound1 ("hd", x345) ->
                          (Jit.unify_sync v0 x345)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x346 with
                      | `Compound2 ("split", x347, x348) ->
                          (match Jit.unify_sync v1 x347 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x348 with
                            | `Compound1 ("tl", x349) ->
                                (Jit.unify_sync v0 x349)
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
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: split *)
and p37_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t350 = tail_of_CONS c in
        let st, v0 = match pl_deref t350 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t351 = tail_of_CONS c in
              ((Jit.match_atomic t351 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x352 = xs.(0) in let x355 = xs.(1) in let x360 = xs.(2) in
        let st = match pl_deref x352 with
          | `Compound2 ("=", x353, x354) ->
              (match Jit.unify_sync v0 x353 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x354 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x355 with
          | #is_CONS as c ->
              (let h356 = head_of_CONS c and t359 = tail_of_CONS c in
              let st = match pl_deref h356 with
                | #is_CONS as c ->
                    (let h357 = head_of_CONS c and t358 = tail_of_CONS c in
                    match Jit.unify_sync v1 h357 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic t358 Jit.nil)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic t359 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x360 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x361 = xs.(0) in let x365 = xs.(1) in let x372 = xs.(2) in
              let st = match pl_deref x361 with
                | `Compound2 ("=<", x362, x364) ->
                    (let st = match pl_deref x362 with
                      | `Compound1 ("hd", x363) ->
                          (Jit.unify_sync v0 x363)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x364)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x365 with
                | `Compound2 ("inserthead", x366, x368) ->
                    (let st = match pl_deref x366 with
                      | `Compound1 ("hd", x367) ->
                          (Jit.unify_sync v0 x367)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x368 with
                      | `Compound2 ("split", x369, x370) ->
                          (match Jit.unify_sync v1 x369 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x370 with
                            | `Compound1 ("tl", x371) ->
                                (Jit.unify_sync v0 x371)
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
              match pl_deref x372 with
                | `Compound2 ("inserttail", x373, x375) ->
                    (let st = match pl_deref x373 with
                      | `Compound1 ("hd", x374) ->
                          (Jit.unify_sync v0 x374)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x375 with
                      | `Compound2 ("split", x376, x377) ->
                          (match Jit.unify_sync v1 x376 with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x377 with
                            | `Compound1 ("tl", x378) ->
                                (Jit.unify_sync v0 x378)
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
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "split" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 4:  t_def(inserthead,[V1,V0],[[V1|hd(V0)]|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: inserthead *)
  match Jit.match_atomic a0 (`Atom "inserthead" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t379 = tail_of_CONS c in
        let st, v0 = match pl_deref t379 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t380 = tail_of_CONS c in
              ((Jit.match_atomic t380 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h381 = head_of_CONS c and t385 = tail_of_CONS c in
        let st = match pl_deref h381 with
          | #is_CONS as c ->
              (let h382 = head_of_CONS c and t383 = tail_of_CONS c in
              match Jit.unify_sync v1 h382 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t383 with
                | `Compound1 ("hd", x384) ->
                    (Jit.unify_sync v0 x384)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t385 with
          | `Compound1 ("tl", x386) ->
              (Jit.unify_sync v0 x386)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: inserthead *)
and p37_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t387 = tail_of_CONS c in
        let st, v0 = match pl_deref t387 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t388 = tail_of_CONS c in
              ((Jit.match_atomic t388 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h389 = head_of_CONS c and t393 = tail_of_CONS c in
        let st = match pl_deref h389 with
          | #is_CONS as c ->
              (let h390 = head_of_CONS c and t391 = tail_of_CONS c in
              match Jit.unify_sync v1 h390 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t391 with
                | `Compound1 ("hd", x392) ->
                    (Jit.unify_sync v0 x392)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t393 with
          | `Compound1 ("tl", x394) ->
              (Jit.unify_sync v0 x394)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "inserthead" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm)) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 5:  t_def(inserttail,[V1,V0],[hd(V0),V1|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: inserttail *)
  match Jit.match_atomic a0 (`Atom "inserttail" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t395 = tail_of_CONS c in
        let st, v0 = match pl_deref t395 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t396 = tail_of_CONS c in
              ((Jit.match_atomic t396 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h397 = head_of_CONS c and t399 = tail_of_CONS c in
        let st = match pl_deref h397 with
          | `Compound1 ("hd", x398) ->
              (Jit.unify_sync v0 x398)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t399 with
          | #is_CONS as c ->
              (let h400 = head_of_CONS c and t401 = tail_of_CONS c in
              match Jit.unify_sync v1 h400 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t401 with
                | `Compound1 ("tl", x402) ->
                    (Jit.unify_sync v0 x402)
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
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: inserttail *)
and p37_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t403 = tail_of_CONS c in
        let st, v0 = match pl_deref t403 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t404 = tail_of_CONS c in
              ((Jit.match_atomic t404 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h405 = head_of_CONS c and t407 = tail_of_CONS c in
        let st = match pl_deref h405 with
          | `Compound1 ("hd", x406) ->
              (Jit.unify_sync v0 x406)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t407 with
          | #is_CONS as c ->
              (let h408 = head_of_CONS c and t409 = tail_of_CONS c in
              match Jit.unify_sync v1 h408 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t409 with
                | `Compound1 ("tl", x410) ->
                    (Jit.unify_sync v0 x410)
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
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "inserttail" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 6:  t_def(append,[V1,V0],cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append *)
  match Jit.match_atomic a0 (`Atom "append" : plTerm) with
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t411 = tail_of_CONS c in
        let st, v0 = match pl_deref t411 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t412 = tail_of_CONS c in
              ((Jit.match_atomic t412 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x413 = xs.(0) in let x416 = xs.(1) in let x417 = xs.(2) in
        let st = match pl_deref x413 with
          | `Compound2 ("=", x414, x415) ->
              (match Jit.unify_sync v1 x414 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x415 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x416 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x417 with
          | #is_CONS as c ->
              (let h418 = head_of_CONS c and t420 = tail_of_CONS c in
              let st = match pl_deref h418 with
                | `Compound1 ("hd", x419) ->
                    (Jit.unify_sync v1 x419)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t420 with
                | `Compound2 ("append", x421, x423) ->
                    (let st = match pl_deref x421 with
                      | `Compound1 ("tl", x422) ->
                          (Jit.unify_sync v1 x422)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x423)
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
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: append *)
and p37_c6_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p37_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t424 = tail_of_CONS c in
        let st, v0 = match pl_deref t424 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t425 = tail_of_CONS c in
              ((Jit.match_atomic t425 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x426 = xs.(0) in let x429 = xs.(1) in let x430 = xs.(2) in
        let st = match pl_deref x426 with
          | `Compound2 ("=", x427, x428) ->
              (match Jit.unify_sync v1 x427 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic x428 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x429 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x430 with
          | #is_CONS as c ->
              (let h431 = head_of_CONS c and t433 = tail_of_CONS c in
              let st = match pl_deref h431 with
                | `Compound1 ("hd", x432) ->
                    (Jit.unify_sync v1 x432)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t433 with
                | `Compound2 ("append", x434, x436) ->
                    (let st = match pl_deref x434 with
                      | `Compound1 ("tl", x435) ->
                          (Jit.unify_sync v1 x435)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x436)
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
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "append" : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p32 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p32_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p32_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p32_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p32_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p32_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p32_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p32_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p32_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p32_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p32_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V2,V1,V0,V3) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p39 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p39_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p39_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p39_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p39_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p39_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h439 = head_of_CONS c and t440 = tail_of_CONS c in
        match Jit.unify_sync v0 h439 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t440)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p39_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h441 = head_of_CONS c and t442 = tail_of_CONS c in
        match Jit.unify_sync v0 h441 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t442)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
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
      match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: unionv_3(V5,V2,V3,V1,V0,V4) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p27 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p27_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p27_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p27_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p27_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 (`Atom "<" : plTerm) with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
        (let h234 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h234), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p27_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
        (let h235 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h235), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V1,V2,V3,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 (`Atom "=" : plTerm) with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
        (let h236 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h236), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p27_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
        (let h237 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h237), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv(V1,V3,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
        (let h238 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h238), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p27_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
        (let h239 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h239), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V3,V0,V1,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_vars/2

   %% clause 0:  t_vars(V0,[[V0]]):-var(V0),!.
   %% clause 1:  t_vars(V0,[[]]):-atomic(V0),!.
   %% clause 2:  t_vars([V0],[[]]):-atomic(V0),!.
   %% clause 3:  t_vars([V6|V5],[V4,[V1|V0],[V3|V2]]):-t_vars(V6,[V1|V0]),t_vars(V5,[V3|V2]),unionv(V1,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Cons (ah, at) -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p22_c3_k a0 ah at a1 ctx cc alt) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p22_c3_k a0 ah at a1 ctx cc alt) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p22_c3_k a0 ah at a1 ctx cc alt) alt)) alt)) alt))
  | _ -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  t_vars(V0,[[V0]]):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [[V0]] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h175 = head_of_CONS c and t178 = tail_of_CONS c in
        let st = match pl_deref h175 with
          | #is_CONS as c ->
              (let h176 = head_of_CONS c and t177 = tail_of_CONS c in
              match Jit.unify_sync v0 h176 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic t177 Jit.nil)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atomic t178 Jit.nil)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 ctx cc alt | Ok ->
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
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k179 with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 ctx cc alt | Ok ->
  p22_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k179 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 2:  t_vars([V0],[[]]):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t180 = tail_of_CONS c in
        ((Jit.match_atomic t180 Jit.nil), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k179 with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 ctx cc alt | Ok ->
  p22_c2_body v0 ctx cc alt
(* fast path, the first argument known from the index: [V0] *)
and p22_c2_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [] *)
  match Jit.match_atomic at Jit.nil with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k179 with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 ctx cc alt | Ok ->
  p22_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a1 k179 (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 3:  t_vars([V6|V5],[V4,[V1|V0],[V3|V2]]):-t_vars(V6,[V1|V0]),t_vars(V5,[V3|V2]),unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V6|V5] *)
  let st, v6, v5 = match pl_deref a0 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V4,[V1|V0],[V3|V2]] *)
  let st, v4, v1, v0, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t181 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t181 with
          | #is_CONS as c ->
              (let h182 = head_of_CONS c and t183 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h182 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t183 with
                | #is_CONS as c ->
                    (let h184 = head_of_CONS c and t185 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h184 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    ((Jit.match_atomic t185 Jit.nil), v3, v2))
                | `V _ as v ->
                    let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v1, v0, v3, v2))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let v4 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 ctx cc alt | Ok ->
  p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt
(* fast path, the first argument known from the index: [V6|V5] *)
and p22_c3_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V6 *)
  let v6 = ah in
  (* arg 1, tail: V5 *)
  let v5 = at in
  (* arg 2: [V4,[V1|V0],[V3|V2]] *)
  let st, v4, v1, v0, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t186 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t186 with
          | #is_CONS as c ->
              (let h187 = head_of_CONS c and t188 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h187 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t188 with
                | #is_CONS as c ->
                    (let h189 = head_of_CONS c and t190 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h189 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    ((Jit.match_atomic t190 Jit.nil), v3, v2))
                | `V _ as v ->
                    let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v1, v0, v3, v2))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let v4 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 ctx cc alt | Ok ->
  p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v6 v5) (fun alt -> Jit.unify a1 (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c3_body v6 v5 v4 v1 v0 v3 v2 (ctx:pl_context) cc alt =
  (* jit: t_vars(V6,[V1|V0]) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v6) ((Jit.cons v1 v0)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_vars(V5,[V3|V2]) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v5) ((Jit.cons v3 v2)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: unionv(V1,V3,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p23_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  t_trans(V0,V1,V2,[V1|k]):-(atomic(V1);var(V1),V1\==V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h192 = head_of_CONS c and t193 = tail_of_CONS c in
        match Jit.unify_sync v1 h192 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atomic t193 (`Atom "k" : plTerm))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "k" : plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p23_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v1 (`Atom "k" : plTerm)) (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk191 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (* jit: V1\==V0 => inline_test *)
      (if (plTermCompare (v1) (v0) <> 0) then kk191 alt else plFail alt)) alt else plFail alt)) alt in (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then kk191 alt else plFail alt)))

(* clause 1:  t_trans(V0,V1,V2,i):-V0==V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: i *)
  match Jit.match_atomic a3 (`Atom "i" : plTerm) with
  | Fail -> plFail alt | Slow -> p23_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p23_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (`Atom "i" : plTerm) (fun alt -> flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V0==V1 => inline_test *)
      (if (plTermCompare (v0) (v1) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 2:  t_trans(V0,V1,[V3|V2],[V1|k]):-notinv(V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h194 = head_of_CONS c and t195 = tail_of_CONS c in
        match Jit.unify_sync v1 h194 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atomic t195 (`Atom "k" : plTerm))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "k" : plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p23_c2_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> Jit.unify a3 (Jit.cons v1 (`Atom "k" : plTerm)) (fun alt -> flush_wakeups (fun alt -> p23_c2_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  t_trans(V0,[V2|V1],[V5,V3,V4],V6):-V3=[V8|V13],V4=[V7|V12],(atom(V1);V12=[V11,[V9|V10]],V9\==[]),t_rule1(V0,V1,V7,V4,V2,V8,V3,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: [V5,V3,V4] *)
  let st, v5, v3, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v5 = head_of_CONS c and t200 = tail_of_CONS c in
        let st, v3, v4 = match pl_deref t200 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t201 = tail_of_CONS c in
              let st, v4 = match pl_deref t201 with
                | #is_CONS as c ->
                    (let v4 = head_of_CONS c and t202 = tail_of_CONS c in
                    ((Jit.match_atomic t202 Jit.nil), v4))
                | `V _ as v ->
                    let v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 Jit.nil); (Ok, v4)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v3, v4))
          | `V _ as v ->
              let v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v4 Jit.nil)); (Ok, v3, v4)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v5, v3, v4))
    | `V _ as v ->
        let v5 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))); (Ok, v5, v3, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V6 *)
  let v6 = a3 in
  p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v5 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))) (fun alt -> Jit.unify a3 v6 (fun alt -> flush_wakeups (fun alt -> p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c3_body v0 v2 v1 v5 v3 v4 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v7 = plFreshVar () in let v13 = plFreshVar () in let v8 = plFreshVar () in 
  (let kk199 = (fun alt ->
      (let kk198 = (fun alt ->
      (let kk196 = (fun alt ->
      (* jit: t_rule1(V0,V1,V7,V4,V2,V8,V3,V6) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v0) (v1) (v7) (v4) (v2) (v8) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> (let kk197 = (fun alt ->
      (* jit: V9\==[] => inline_test *)
      (if (plTermCompare (v9) (Jit.nil) <> 0) then kk196 alt else plFail alt)) in (* jit: V12=[V11,[V9|V10]] => inline_unify *)
      (if pl_unify v12 (Jit.cons v11 (Jit.cons (Jit.cons v9 v10) Jit.nil)) ctx alt then (match !pending_wakeups with [] -> kk197 alt | _ -> flush_wakeups kk197 alt) else plFail alt))) alt in (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then kk196 alt else plFail alt)))) in (* jit: V4=[V7|V12] => inline_unify *)
      (if pl_unify v4 (Jit.cons v7 v12) ctx alt then (match !pending_wakeups with [] -> kk198 alt | _ -> flush_wakeups kk198 alt) else plFail alt))) in (* jit: V3=[V8|V13] => inline_unify *)
      (if pl_unify v3 (Jit.cons v8 v13) ctx alt then (match !pending_wakeups with [] -> kk199 alt | _ -> flush_wakeups kk199 alt) else plFail alt))

(* clause 4:  t_trans(V0,[V3,V2|V1],[V6,V4,V5],V7):-V4=[V10|V16],V5=[V15,V9,V14],V14=[V13|V12],V9=[V8|V11],t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t207 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t207 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: [V6,V4,V5] *)
  let st, v6, v4, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v6 = head_of_CONS c and t208 = tail_of_CONS c in
        let st, v4, v5 = match pl_deref t208 with
          | #is_CONS as c ->
              (let v4 = head_of_CONS c and t209 = tail_of_CONS c in
              let st, v5 = match pl_deref t209 with
                | #is_CONS as c ->
                    (let v5 = head_of_CONS c and t210 = tail_of_CONS c in
                    ((Jit.match_atomic t210 Jit.nil), v5))
                | `V _ as v ->
                    let v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 Jit.nil); (Ok, v5)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v4, v5))
          | `V _ as v ->
              let v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v5 Jit.nil)); (Ok, v4, v5)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v6, v4, v5))
    | `V _ as v ->
        let v6 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))); (Ok, v6, v4, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V7 *)
  let v7 = a3 in
  p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v6 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a2 (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))) (fun alt -> Jit.unify a3 v7 (fun alt -> flush_wakeups (fun alt -> p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v8 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in let v10 = plFreshVar () in 
  (let kk206 = (fun alt ->
      (let kk205 = (fun alt ->
      (let kk204 = (fun alt ->
      (let kk203 = (fun alt ->
      (* jit: t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v2) (v8) (v9) (v3) (v10) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=[V8|V11] => inline_unify *)
      (if pl_unify v9 (Jit.cons v8 v11) ctx alt then (match !pending_wakeups with [] -> kk203 alt | _ -> flush_wakeups kk203 alt) else plFail alt))) in (* jit: V14=[V13|V12] => inline_unify *)
      (if pl_unify v14 (Jit.cons v13 v12) ctx alt then (match !pending_wakeups with [] -> kk204 alt | _ -> flush_wakeups kk204 alt) else plFail alt))) in (* jit: V5=[V15,V9,V14] => inline_unify *)
      (if pl_unify v5 (Jit.cons v15 (Jit.cons v9 (Jit.cons v14 Jit.nil))) ctx alt then (match !pending_wakeups with [] -> kk205 alt | _ -> flush_wakeups kk205 alt) else plFail alt))) in (* jit: V4=[V10|V16] => inline_unify *)
      (if pl_unify v4 (Jit.cons v10 v16) ctx alt then (match !pending_wakeups with [] -> kk206 alt | _ -> flush_wakeups kk206 alt) else plFail alt))

(* ==========================================================================
   user:t_rule1/8

   %% clause 0:  t_rule1(V0,V1,V2,V3,V4,V5,V6,V1):-notinv(V0,V2),V0==V4,!.
   %% clause 1:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V7,V1|b]):-notinv(V0,V2),inv(V0,V5),V0\==V4,!,t_trans(V0,V4,V6,V7).
   %% clause 2:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V4,V7|c]):-notinv(V0,V5),!,t_trans(V0,V1,V3,V7).
   %% clause 3:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V8,V7|s]):-t_trans(V0,V1,V3,V7),t_trans(V0,V4,V6,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  t_rule1(V0,V1,V2,V3,V4,V5,V6,V1):-notinv(V0,V2),V0==V4,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v1 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0==V4 => inline_test *)
      (if (plTermCompare (v0) (v4) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V7,V1|b]):-notinv(V0,V2),inv(V0,V5),V0\==V4,!,t_trans(V0,V4,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
        (let v7 = head_of_CONS c and t28 = tail_of_CONS c in
        ((match pl_deref t28 with
          | #is_CONS as c ->
              (let h29 = head_of_CONS c and t30 = tail_of_CONS c in
              match Jit.unify_sync v1 h29 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic t30 (`Atom "b" : plTerm))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "b" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v7))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v7 (Jit.cons v1 (`Atom "b" : plTerm))), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v7 (Jit.cons v1 (`Atom "b" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: inv(V0,V5) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0\==V4 => inline_test *)
      (if (plTermCompare (v0) (v4) <> 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V4,V6,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V4,V6,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V4,V7|c]):-notinv(V0,V5),!,t_trans(V0,V1,V3,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
        (let h31 = head_of_CONS c and t32 = tail_of_CONS c in
        match Jit.unify_sync v4 h31 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t32 with
          | #is_CONS as c ->
              (let v7 = head_of_CONS c and t33 = tail_of_CONS c in
              ((Jit.match_atomic t33 (`Atom "c" : plTerm)), v7))
          | `V _ as v ->
              let v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 (`Atom "c" : plTerm)); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 (Jit.cons v7 (`Atom "c" : plTerm))), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v4 (Jit.cons v7 (`Atom "c" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: notinv(V0,V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V1,V3,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V1,V3,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 3:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V8,V7|s]):-t_trans(V0,V1,V3,V7),t_trans(V0,V4,V6,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
        (let v8 = head_of_CONS c and t34 = tail_of_CONS c in
        let st, v7 = match pl_deref t34 with
          | #is_CONS as c ->
              (let v7 = head_of_CONS c and t35 = tail_of_CONS c in
              ((Jit.match_atomic t35 (`Atom "s" : plTerm)), v7))
          | `V _ as v ->
              let v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 (`Atom "s" : plTerm)); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v8, v7))
    | `V _ as v ->
        let v8 = plFreshVar () and v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v8 (Jit.cons v7 (`Atom "s" : plTerm))); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v8 (Jit.cons v7 (`Atom "s" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 (ctx:pl_context) cc alt =
  (* jit: t_trans(V0,V1,V3,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V0,V4,V6,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt)) alt)) alt)

(* clause 0:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V1|c]):-V0==V2,notinv(V0,V6),!. *)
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
  (* arg 9: [V5,V1|c] *)
  let st = match pl_deref a8 with
    | #is_CONS as c ->
        (let h211 = head_of_CONS c and t212 = tail_of_CONS c in
        match Jit.unify_sync v5 h211 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t212 with
          | #is_CONS as c ->
              (let h213 = head_of_CONS c and t214 = tail_of_CONS c in
              match Jit.unify_sync v1 h213 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic t214 (`Atom "c" : plTerm))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "c" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v5 (Jit.cons v1 (`Atom "c" : plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v5 (Jit.cons v1 (`Atom "c" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: V0==V2 => inline_test *)
      (if (plTermCompare (v0) (v2) = 0) then (fun alt ->
      (* jit: notinv(V0,V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else plFail alt)

(* clause 1:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V1|s]):-V0==V2,!,t_trans(V0,V5,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
        (let v8 = head_of_CONS c and t215 = tail_of_CONS c in
        ((match pl_deref t215 with
          | #is_CONS as c ->
              (let h216 = head_of_CONS c and t217 = tail_of_CONS c in
              match Jit.unify_sync v1 h216 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atomic t217 (`Atom "s" : plTerm))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 (`Atom "s" : plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 (`Atom "s" : plTerm))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v8 (Jit.cons v1 (`Atom "s" : plTerm))) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: V0==V2 => inline_test *)
      (if (plTermCompare (v0) (v2) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V5,V7,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V5,V7,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 2:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V8,V1|cp]):-inv(V0,V3),notinv(V0,V6),!,t_trans(V0,V2,V4,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
        (let h218 = head_of_CONS c and t219 = tail_of_CONS c in
        match Jit.unify_sync v5 h218 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t219 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t220 = tail_of_CONS c in
              ((match pl_deref t220 with
                | #is_CONS as c ->
                    (let h221 = head_of_CONS c and t222 = tail_of_CONS c in
                    match Jit.unify_sync v1 h221 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic t222 (`Atom "cp" : plTerm))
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
  | Fail -> plFail alt | Slow -> p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 (`Atom "cp" : plTerm)))) (fun alt -> flush_wakeups (fun alt -> p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V3) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: notinv(V0,V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V9,V8,V1|sp]):-inv(V0,V3),!,t_trans(V0,V2,V4,V8),t_trans(V0,V5,V7,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
        (let v9 = head_of_CONS c and t223 = tail_of_CONS c in
        let st, v8 = match pl_deref t223 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t224 = tail_of_CONS c in
              ((match pl_deref t224 with
                | #is_CONS as c ->
                    (let h225 = head_of_CONS c and t226 = tail_of_CONS c in
                    match Jit.unify_sync v1 h225 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic t226 (`Atom "sp" : plTerm))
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
        let v9 = plFreshVar () and v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm)))), v9, v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 (`Atom "sp" : plTerm)))) (fun alt -> flush_wakeups (fun alt -> p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V3) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V0,V5,V7,V9) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_trans(V0,V2,V4,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V0,V5,V7,V9) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 4:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V2|V1]):-V0==V5,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
        (let h227 = head_of_CONS c and t228 = tail_of_CONS c in
        match Jit.unify_sync v2 h227 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t228)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v2 v1) (fun alt -> flush_wakeups (fun alt -> p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: V0==V5 => inline_test *)
      (if (plTermCompare (v0) (v5) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 5:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V2,V1|bp]):-t_trans(V0,V5,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
        (let v8 = head_of_CONS c and t229 = tail_of_CONS c in
        ((match pl_deref t229 with
          | #is_CONS as c ->
              (let h230 = head_of_CONS c and t231 = tail_of_CONS c in
              match Jit.unify_sync v2 h230 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref t231 with
                | #is_CONS as c ->
                    (let h232 = head_of_CONS c and t233 = tail_of_CONS c in
                    match Jit.unify_sync v1 h232 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atomic t233 (`Atom "bp" : plTerm))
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
  | Fail -> plFail alt | Slow -> p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 (`Atom "bp" : plTerm)))) (fun alt -> flush_wakeups (fun alt -> p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: t_trans(V0,V5,V7,V8) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_argvars/3

   %% clause 0:  t_argvars([],V0,V0).
   %% clause 1:  t_argvars([V1|V0],V2,V3):-t_argvars(V0,V2,V4),t_vars(V4,V5),t_trans(V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p18_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p18_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p18_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p18_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  t_argvars([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p18_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  t_argvars([V1|V0],V2,V3):-t_argvars(V0,V2,V4),t_vars(V4,V5),t_trans(V1,V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p18_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p18_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p18_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: t_argvars(V0,V2,V4) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_vars(V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_trans(V1,V4,V5,V3) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:listify/2

   %% clause 0:  listify(V0,V0):-(var(V0);atomic(V0)),!.
   %% clause 1:  listify(V2,[V1|V0]):-functor(V2,V1,V3),listify_list(1,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p38_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  listify(V0,V0):-(var(V0);atomic(V0)),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p38_c0_slow a0 a1 ctx cc alt | Ok ->
  p38_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p38_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c0_body v0 (ctx:pl_context) cc alt =
  (let kk437 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then kk437 alt else plFail alt)) alt in (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then kk437 alt else plFail alt)))

(* clause 1:  listify(V2,[V1|V0]):-functor(V2,V1,V3),listify_list(1,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p38_c1_slow a0 a1 ctx cc alt | Ok ->
  p38_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p38_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk438 = (fun alt ->
      (* jit: listify_list(1,V3,V2,V0) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V2,V1,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v2) (v1) (v3) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk438 alt | _ -> flush_wakeups kk438 alt) else plFail alt))

(* ==========================================================================
   user:listify_list/4

   %% clause 0:  listify_list(V0,V1,V2,[]):-V0>V1,!.
   %% clause 1:  listify_list(V0,V1,V2,[V4|V3]):-V0=<V1,!,arg(V0,V2,V6),listify(V6,V4),V5 is V0+1,listify_list(V5,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  listify_list(V0,V1,V2,[]):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p15_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk26 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk26 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk26 alt else plFail alt) in general ()))

(* clause 1:  listify_list(V0,V1,V2,[V4|V3]):-V0=<V1,!,arg(V0,V2,V6),listify(V6,V4),V5 is V0+1,listify_list(V5,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p15_c1_body v0 v1 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v4 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v4 v3 (ctx:pl_context) cc alt =
  (let kk27 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: listify(V6,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: listify_list(V5,V1,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: listify(V6,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: listify_list(V5,V1,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk27 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk27 alt else plFail alt) in general ()))


(* ==========================================================================
   user:t/3

   %% clause 0:  t(V0,V1,V2):-listify(V1,V4),curry(V4,V3),t_argvars(V0,V3,V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p40 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p40_c0 a0 a1 a2 ctx cc alt

(* clause 0:  t(V0,V1,V2):-listify(V1,V4),curry(V4,V3),t_argvars(V0,V3,V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p40_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p40_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: listify(V1,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: curry(V4,V3) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_argvars(V0,V3,V2) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:t_append/4

   %% clause 0:  t_append(V0,V0,V1,V1).
   %% clause 1:  t_append([V1|V0],V2,V3,[V1|V4]):-t_append(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Cons (ah, at) -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_k a0 ah at a1 a2 a3 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_k a0 ah at a1 a2 a3 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1_k a0 ah at a1 a2 a3 ctx cc alt) alt))
  | _ -> p28_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  t_append(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  t_append([V1|V0],V2,V3,[V1|V4]):-t_append(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h240 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h240), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p28_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
        (let h241 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h241), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p28_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: t_append(V0,V2,V3,V4) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_reduce/2

   %% clause 0:  t_reduce(V1,V0):-atomic(V1),!,V0=V1.
   %% clause 1:  t_reduce([V3,V2|'.'],[V1,V0|'.']):-t_reduce(V2,V0),!,t_reduce(V3,V1),!.
   %% clause 2:  t_reduce(V1,V0):-t_append(V2,V3,V4,V1),t_redex(V4,V3),!,t_reduce(V2,V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt)
  | `Cons (ah, at) -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt))
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)

(* clause 0:  t_reduce(V1,V0):-atomic(V1),!,V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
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
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2|'.'] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t9 = tail_of_CONS c in
        let st, v2 = match pl_deref t9 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t10 = tail_of_CONS c in
              ((Jit.match_atomic t10 (`Atom "." : plTerm)), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (`Atom "." : plTerm)); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (`Atom "." : plTerm))); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1,V0|'.'] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t11 = tail_of_CONS c in
        let st, v0 = match pl_deref t11 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t12 = tail_of_CONS c in
              ((Jit.match_atomic t12 (`Atom "." : plTerm)), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "." : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  p9_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2|'.'] *)
and p9_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2|'.'] *)
  let st, v2 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t13 = tail_of_CONS c in
        ((Jit.match_atomic t13 (`Atom "." : plTerm)), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (`Atom "." : plTerm)); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1,V0|'.'] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t14 = tail_of_CONS c in
        let st, v0 = match pl_deref t14 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t15 = tail_of_CONS c in
              ((Jit.match_atomic t15 (`Atom "." : plTerm)), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "." : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  p9_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (`Atom "." : plTerm))) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 (`Atom "." : plTerm))) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V2,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_reduce(V3,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_reduce(V3,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 2:  t_reduce(V1,V0):-t_append(V2,V3,V4,V1),t_redex(V4,V3),!,t_reduce(V2,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c2_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body v1 v0 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  (* jit: t_append(V2,V3,V4,V1) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (v3) (v4) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_redex(V4,V3) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: t_reduce(V2,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: t_reduce(V2,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Cons (ah, at) -> p21_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c3_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c8_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c9_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c10_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c11_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c12_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c13_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c14_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c15_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c16_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p21_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c3_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c8_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c9_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c10_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c11_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c12_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c13_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c14_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c15_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c16_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p21_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c3_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c8_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c9_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c10_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c11_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c12_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c13_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c14_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c15_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c16_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt))
  | _ -> p21_c17 a0 a1 ctx cc alt

(* clause 0:  t_redex([V4,V3,V1,V0|sp],[[V2|V3],[V2|V1]|V0]):-t_reduce(V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V4,V3,V1,V0|sp] *)
  let st, v4, v3, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t43 = tail_of_CONS c in
        let st, v3, v1, v0 = match pl_deref t43 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t44 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t44 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t45 = tail_of_CONS c in
                    let st, v0 = match pl_deref t45 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t46 = tail_of_CONS c in
                          ((Jit.match_atomic t46 (`Atom "sp" : plTerm)), v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "sp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v3, v1, v0))
          | `V _ as v ->
              let v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v1, v0))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))))); (Ok, v4, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V2|V3],[V2|V1]|V0] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h47 = head_of_CONS c and t49 = tail_of_CONS c in
        let st, v2 = match pl_deref h47 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t48 = tail_of_CONS c in
              ((Jit.unify_sync v3 t48), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t49 with
          | #is_CONS as c ->
              (let h50 = head_of_CONS c and t53 = tail_of_CONS c in
              let st = match pl_deref h50 with
                | #is_CONS as c ->
                    (let h51 = head_of_CONS c and t52 = tail_of_CONS c in
                    match Jit.unify_sync v2 h51 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t52)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t53)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  p21_c0_body v4 v3 v1 v0 v2 ctx cc alt
(* fast path, the first argument known from the index: [V4,V3,V1,V0|sp] *)
and p21_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V4 *)
  let v4 = ah in
  (* arg 1, tail: [V3,V1,V0|sp] *)
  let st, v3, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t54 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t54 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t55 = tail_of_CONS c in
              let st, v0 = match pl_deref t55 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t56 = tail_of_CONS c in
                    ((Jit.match_atomic t56 (`Atom "sp" : plTerm)), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "sp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v1, v0))
    | `V _ as v ->
        let v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm)))); (Ok, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V2|V3],[V2|V1]|V0] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h57 = head_of_CONS c and t59 = tail_of_CONS c in
        let st, v2 = match pl_deref h57 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t58 = tail_of_CONS c in
              ((Jit.unify_sync v3 t58), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t59 with
          | #is_CONS as c ->
              (let h60 = head_of_CONS c and t63 = tail_of_CONS c in
              let st = match pl_deref h60 with
                | #is_CONS as c ->
                    (let h61 = head_of_CONS c and t62 = tail_of_CONS c in
                    match Jit.unify_sync v2 h61 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t62)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t63)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  p21_c0_body v4 v3 v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "sp" : plTerm))))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v4 v3 v1 v0 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v4 v3 v1 v0 v2 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V4,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  t_redex([V3,V2,V1,V0|bp],[[V3|V2],V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2,V1,V0|bp] *)
  let st, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t64 = tail_of_CONS c in
        let st, v2, v1, v0 = match pl_deref t64 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t65 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t65 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t66 = tail_of_CONS c in
                    let st, v0 = match pl_deref t66 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t67 = tail_of_CONS c in
                          ((Jit.match_atomic t67 (`Atom "bp" : plTerm)), v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "bp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v3, v2, v1, v0))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))))); (Ok, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V3|V2],V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h68 = head_of_CONS c and t71 = tail_of_CONS c in
        let st = match pl_deref h68 with
          | #is_CONS as c ->
              (let h69 = head_of_CONS c and t70 = tail_of_CONS c in
              match Jit.unify_sync v3 h69 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t70)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t71 with
          | #is_CONS as c ->
              (let h72 = head_of_CONS c and t73 = tail_of_CONS c in
              match Jit.unify_sync v1 h72 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t73)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V3,V2,V1,V0|bp] *)
and p21_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2,V1,V0|bp] *)
  let st, v2, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t74 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t74 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t75 = tail_of_CONS c in
              let st, v0 = match pl_deref t75 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t76 = tail_of_CONS c in
                    ((Jit.match_atomic t76 (`Atom "bp" : plTerm)), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "bp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm)))); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V3|V2],V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h77 = head_of_CONS c and t80 = tail_of_CONS c in
        let st = match pl_deref h77 with
          | #is_CONS as c ->
              (let h78 = head_of_CONS c and t79 = tail_of_CONS c in
              match Jit.unify_sync v3 h78 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t79)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t80 with
          | #is_CONS as c ->
              (let h81 = head_of_CONS c and t82 = tail_of_CONS c in
              match Jit.unify_sync v1 h81 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t82)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "bp" : plTerm))))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0)) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  t_redex([V2,V3,V1,V0|cp],[V3,[V2|V1]|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V3,V1,V0|cp] *)
  let st, v2, v3, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t83 = tail_of_CONS c in
        let st, v3, v1, v0 = match pl_deref t83 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t84 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t84 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t85 = tail_of_CONS c in
                    let st, v0 = match pl_deref t85 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t86 = tail_of_CONS c in
                          ((Jit.match_atomic t86 (`Atom "cp" : plTerm)), v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "cp" : plTerm)); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    (st, v1, v0))
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              (st, v3, v1, v0))
          | `V _ as v ->
              let v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v2, v3, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))))); (Ok, v2, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V3,[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h87 = head_of_CONS c and t88 = tail_of_CONS c in
        match Jit.unify_sync v3 h87 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t88 with
          | #is_CONS as c ->
              (let h89 = head_of_CONS c and t92 = tail_of_CONS c in
              let st = match pl_deref h89 with
                | #is_CONS as c ->
                    (let h90 = head_of_CONS c and t91 = tail_of_CONS c in
                    match Jit.unify_sync v2 h90 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t91)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t92)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V2,V3,V1,V0|cp] *)
and p21_c2_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V3,V1,V0|cp] *)
  let st, v3, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t93 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t93 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t94 = tail_of_CONS c in
              let st, v0 = match pl_deref t94 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t95 = tail_of_CONS c in
                    ((Jit.match_atomic t95 (`Atom "cp" : plTerm)), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "cp" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v1, v0))
    | `V _ as v ->
        let v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm)))); (Ok, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V3,[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h96 = head_of_CONS c and t97 = tail_of_CONS c in
        match Jit.unify_sync v3 h96 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t97 with
          | #is_CONS as c ->
              (let h98 = head_of_CONS c and t101 = tail_of_CONS c in
              let st = match pl_deref h98 with
                | #is_CONS as c ->
                    (let h99 = head_of_CONS c and t100 = tail_of_CONS c in
                    match Jit.unify_sync v2 h99 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 t100)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t101)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 (`Atom "cp" : plTerm))))) (fun alt -> Jit.unify a1 (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0)) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  t_redex([V3,V2,V0|s],[[V1|V2],V1|V0]):-t_reduce(V3,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2,V0|s] *)
  let st, v3, v2, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t102 = tail_of_CONS c in
        let st, v2, v0 = match pl_deref t102 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t103 = tail_of_CONS c in
              let st, v0 = match pl_deref t103 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t104 = tail_of_CONS c in
                    ((Jit.match_atomic t104 (`Atom "s" : plTerm)), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "s" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v0))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm)))); (Ok, v3, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V1|V2],V1|V0] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h105 = head_of_CONS c and t107 = tail_of_CONS c in
        let st, v1 = match pl_deref h105 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t106 = tail_of_CONS c in
              ((Jit.unify_sync v2 t106), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t107 with
          | #is_CONS as c ->
              (let h108 = head_of_CONS c and t109 = tail_of_CONS c in
              match Jit.unify_sync v1 h108 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t109)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 ctx cc alt | Ok ->
  p21_c3_body v3 v2 v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2,V0|s] *)
and p21_c3_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2,V0|s] *)
  let st, v2, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t110 = tail_of_CONS c in
        let st, v0 = match pl_deref t110 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t111 = tail_of_CONS c in
              ((Jit.match_atomic t111 (`Atom "s" : plTerm)), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "s" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm))); (Ok, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V1|V2],V1|V0] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h112 = head_of_CONS c and t114 = tail_of_CONS c in
        let st, v1 = match pl_deref h112 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t113 = tail_of_CONS c in
              ((Jit.unify_sync v2 t113), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((match pl_deref t114 with
          | #is_CONS as c ->
              (let h115 = head_of_CONS c and t116 = tail_of_CONS c in
              match Jit.unify_sync v1 h115 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t116)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 ctx cc alt | Ok ->
  p21_c3_body v3 v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 (`Atom "s" : plTerm)))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)) (fun alt -> flush_wakeups (fun alt -> p21_c3_body v3 v2 v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c3_body v3 v2 v0 v1 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V3,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 4:  t_redex([V2,V1,V0|b],[[V2|V1]|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V1,V0|b] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t117 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t117 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t118 = tail_of_CONS c in
              let st, v0 = match pl_deref t118 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t119 = tail_of_CONS c in
                    ((Jit.match_atomic t119 (`Atom "b" : plTerm)), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "b" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v1, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm)))); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V2|V1]|V0] *)
  let st = match pl_deref a1 with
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
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V2,V1,V0|b] *)
and p21_c4_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1,V0|b] *)
  let st, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t124 = tail_of_CONS c in
        let st, v0 = match pl_deref t124 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t125 = tail_of_CONS c in
              ((Jit.match_atomic t125 (`Atom "b" : plTerm)), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "b" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h126 = head_of_CONS c and t129 = tail_of_CONS c in
        let st = match pl_deref h126 with
          | #is_CONS as c ->
              (let h127 = head_of_CONS c and t128 = tail_of_CONS c in
              match Jit.unify_sync v2 h127 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 t128)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t129)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 (`Atom "b" : plTerm)))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v2 v1) v0) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  t_redex([V1,V2,V0|c],[V2,V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1,V2,V0|c] *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t130 = tail_of_CONS c in
        let st, v2, v0 = match pl_deref t130 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t131 = tail_of_CONS c in
              let st, v0 = match pl_deref t131 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t132 = tail_of_CONS c in
                    ((Jit.match_atomic t132 (`Atom "c" : plTerm)), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "c" : plTerm)); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v1, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm)))); (Ok, v1, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V2,V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h133 = head_of_CONS c and t134 = tail_of_CONS c in
        match Jit.unify_sync v2 h133 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t134 with
          | #is_CONS as c ->
              (let h135 = head_of_CONS c and t136 = tail_of_CONS c in
              match Jit.unify_sync v1 h135 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t136)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V1,V2,V0|c] *)
and p21_c5_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: [V2,V0|c] *)
  let st, v2, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t137 = tail_of_CONS c in
        let st, v0 = match pl_deref t137 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t138 = tail_of_CONS c in
              ((Jit.match_atomic t138 (`Atom "c" : plTerm)), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "c" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm))); (Ok, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V2,V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h139 = head_of_CONS c and t140 = tail_of_CONS c in
        match Jit.unify_sync v2 h139 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t140 with
          | #is_CONS as c ->
              (let h141 = head_of_CONS c and t142 = tail_of_CONS c in
              match Jit.unify_sync v1 h141 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 t142)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 (`Atom "c" : plTerm)))) (fun alt -> Jit.unify a1 (Jit.cons v2 (Jit.cons v1 v0)) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 6:  t_redex([V1,V0|k],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1,V0|k] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t143 = tail_of_CONS c in
        let st, v0 = match pl_deref t143 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t144 = tail_of_CONS c in
              ((Jit.match_atomic t144 (`Atom "k" : plTerm)), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "k" : plTerm)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 (`Atom "k" : plTerm))); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V1,V0|k] *)
and p21_c6_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: [V0|k] *)
  let st, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t145 = tail_of_CONS c in
        ((Jit.match_atomic t145 (`Atom "k" : plTerm)), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "k" : plTerm)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (Jit.cons v0 (`Atom "k" : plTerm))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 7:  t_redex([V0|i],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0|i] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t146 = tail_of_CONS c in
        ((Jit.match_atomic t146 (`Atom "i" : plTerm)), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (`Atom "i" : plTerm)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V0|i] *)
and p21_c7_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: i *)
  match Jit.match_atomic at (`Atom "i" : plTerm) with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 (`Atom "i" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 8:  t_redex([V2,V0,V1|cond],V0):-t_reduce(V1,V3),V3=true,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V0,V1|cond] *)
  let st, v2, v0, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t148 = tail_of_CONS c in
        let st, v0, v1 = match pl_deref t148 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t149 = tail_of_CONS c in
              let st, v1 = match pl_deref t149 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t150 = tail_of_CONS c in
                    ((Jit.match_atomic t150 (`Atom "cond" : plTerm)), v1))
                | `V _ as v ->
                    let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v0, v1))
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v0, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v0, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm)))); (Ok, v2, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 a1 ctx cc alt | Ok ->
  p21_c8_body v2 v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [V2,V0,V1|cond] *)
and p21_c8_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V0,V1|cond] *)
  let st, v0, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t151 = tail_of_CONS c in
        let st, v1 = match pl_deref t151 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t152 = tail_of_CONS c in
              ((Jit.match_atomic t152 (`Atom "cond" : plTerm)), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 a1 ctx cc alt | Ok ->
  p21_c8_body v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 (`Atom "cond" : plTerm)))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c8_body v2 v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c8_body v2 v0 v1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: t_reduce(V1,V3) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk147 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V3=true => inline_unify *)
      (if pl_unify v3 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk147 alt | _ -> flush_wakeups kk147 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 9:  t_redex([V0,V2,V1|cond],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0,V2,V1|cond] *)
  let st, v0, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t153 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t153 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t154 = tail_of_CONS c in
              let st, v1 = match pl_deref t154 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t155 = tail_of_CONS c in
                    ((Jit.match_atomic t155 (`Atom "cond" : plTerm)), v1))
                | `V _ as v ->
                    let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              (st, v2, v1))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v0, v2, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm)))); (Ok, v0, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V0,V2,V1|cond] *)
and p21_c9_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [V2,V1|cond] *)
  let st, v2, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t156 = tail_of_CONS c in
        let st, v1 = match pl_deref t156 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t157 = tail_of_CONS c in
              ((Jit.match_atomic t157 (`Atom "cond" : plTerm)), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "cond" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm))); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 (`Atom "cond" : plTerm)))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 10:  t_redex([V1|apply],V0):-t_reduce(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|apply] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t158 = tail_of_CONS c in
        ((Jit.match_atomic t158 (`Atom "apply" : plTerm)), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "apply" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c10_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|apply] *)
and p21_c10_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: apply *)
  match Jit.match_atomic at (`Atom "apply" : plTerm) with
  | Fail -> plFail alt | Slow -> p21_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c10_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (`Atom "apply" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c10_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c10_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: t_reduce(V1,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  t_redex([V1|hd],V0):-t_reduce(V1,[V2,V0|'.']). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|hd] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t159 = tail_of_CONS c in
        ((Jit.match_atomic t159 (`Atom "hd" : plTerm)), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "hd" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c11_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|hd] *)
and p21_c11_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: hd *)
  match Jit.match_atomic at (`Atom "hd" : plTerm) with
  | Fail -> plFail alt | Slow -> p21_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c11_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (`Atom "hd" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c11_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c11_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: t_reduce(V1,[V2,V0|'.']) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) ((Jit.cons v2 (Jit.cons v0 (`Atom "." : plTerm)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 12:  t_redex([V1|tl],V0):-t_reduce(V1,[V0,V2|'.']). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|tl] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t160 = tail_of_CONS c in
        ((Jit.match_atomic t160 (`Atom "tl" : plTerm)), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "tl" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c12_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|tl] *)
and p21_c12_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: tl *)
  match Jit.match_atomic at (`Atom "tl" : plTerm) with
  | Fail -> plFail alt | Slow -> p21_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c12_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (`Atom "tl" : plTerm)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c12_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c12_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: t_reduce(V1,[V0,V2|'.']) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) ((Jit.cons v0 (Jit.cons v2 (`Atom "." : plTerm)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 13:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[+,-,*,//,mod]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),eval(V1,V0,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t163 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t163 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c13_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2|V1] *)
and p21_c13_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2|V1] *)
  let st, v2, v1 = match pl_deref at with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c13_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c13_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c13_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[+,-,*,//,mod]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r162 [| v1; k161 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V3,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V4) => inline_test *)
      (if pl_is_number (v4) then (fun alt ->
      (* jit: number(V5) => inline_test *)
      (if pl_is_number (v5) then (fun alt ->
      (* jit: eval(V1,V0,V4,V5) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)

(* clause 14:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[<,>,=<,>=,=\=,=:=]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),(relop(V1,V4,V5)->V0=true;V0=false),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t167 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t167 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c14_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2|V1] *)
and p21_c14_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2|V1] *)
  let st, v2, v1 = match pl_deref at with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c14_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c14_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c14_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[<,>,=<,>=,=\=,=:=]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r162 [| v1; k166 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V3,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V4) => inline_test *)
      (if pl_is_number (v4) then (fun alt ->
      (* jit: number(V5) => inline_test *)
      (if pl_is_number (v5) then (fun alt ->
      (let kk165 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt164 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=false => inline_unify *)
      (if pl_unify v0 (`Atom "false" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk165 alt | _ -> flush_wakeups kk165 alt) else plFail alt)) alt164 in (* jit: relop(V1,V4,V5) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v1) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt164; let alt = alt164 in (* jit: V0=true => inline_unify *)
      (if pl_unify v0 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk165 alt | _ -> flush_wakeups kk165 alt) else plFail alt)) alt) alt else plFail alt)))) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)

(* clause 15:  t_redex([V2,V1|=],V0):-t_reduce(V1,V4),t_reduce(V2,V3),(V4=V3->V0=true;V0=false),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V1|=] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t171 = tail_of_CONS c in
        let st, v1 = match pl_deref t171 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t172 = tail_of_CONS c in
              ((Jit.match_atomic t172 (`Atom "=" : plTerm)), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "=" : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "=" : plTerm))); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c15_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2,V1|=] *)
and p21_c15_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1|=] *)
  let st, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t173 = tail_of_CONS c in
        ((Jit.match_atomic t173 (`Atom "=" : plTerm)), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "=" : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c15_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (`Atom "=" : plTerm))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c15_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c15_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: t_reduce(V1,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V3) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk169 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt168 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=false => inline_unify *)
      (if pl_unify v0 (`Atom "false" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt)) alt168 in (let kk170 = (fun _ -> scc_prune alt168; let alt = alt168 in (* jit: V0=true => inline_unify *)
      (if pl_unify v0 (`Atom "true" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk170 alt | _ -> flush_wakeups kk170 alt) else plFail alt))))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 16:  t_redex([V2|V1],V0):-atom(V1),member(V1,[-]),t_reduce(V2,V4),number(V4),eval1(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c16_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p21_c16_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p21_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c16_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c16_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c16_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: atom(V1) => inline_test *)
      (if pl_is_atom (v1) then (fun alt ->
      (* jit: member(V1,[-]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r162 [| v1; k174 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V2,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: number(V4) => inline_test *)
      (if pl_is_number (v4) then (fun alt ->
      (* jit: eval1(V1,V3,V4) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)

(* clause 17:  t_redex(V1,V0):-concatenate(V2,V6,V1),atom(V6),t_def(V6,V4,V5),t(V4,V5,V3),concatenate(V2,V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c17_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c17_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c17_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v2 = plFreshVar () in 
  (* jit: concatenate(V2,V6,V1) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v6) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: atom(V6) => inline_test *)
      (if pl_is_atom (v6) then (fun alt ->
      (* jit: t_def(V6,V4,V5) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v6) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t(V4,V5,V3) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: concatenate(V2,V3,V0) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p10_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p10_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p10_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p10_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p10_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p10_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V2,V1,V0,V3) => direct_call(p34) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0|V1]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p34 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p34_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p34_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p34_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p34_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h242 = head_of_CONS c and t243 = tail_of_CONS c in
        match Jit.unify_sync v0 h242 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t243)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p34_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h244 = head_of_CONS c and t245 = tail_of_CONS c in
        match Jit.unify_sync v0 h244 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t245)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p34_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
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
      match !pending_wakeups with _ :: _ -> p34_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p34_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p34_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: diffv_3(V5,V2,V3,V1,V0,V4) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p35 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p35_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p35_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p35_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p35_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 (`Atom "<" : plTerm) with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
        (let h246 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h246), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p35_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
        (let h247 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h247), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p35_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V2|V3],V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 (`Atom "=" : plTerm) with
  | Fail -> plFail alt | Slow -> p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
(* fast path, the first argument known from the index: = *)
and p35_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p35_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V3,V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 (`Atom ">" : plTerm) with
  | Fail -> plFail alt | Slow -> p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
(* fast path, the first argument known from the index: > *)
and p35_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p35_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V3,V0,V1,V4) => direct_call(p34) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:small_subsetv/2

   %% clause 0:  small_subsetv([],V0).
   %% clause 1:  small_subsetv([V2|V1],V0):-inv(V2,V0),small_subsetv(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p11_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p11_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p11_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p11_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  small_subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p11_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* fast path, the first argument known from the index: [] *)
and p11_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  small_subsetv([V2|V1],V0):-inv(V2,V0),small_subsetv(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p11_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p11_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: inv(V2,V0) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: small_subsetv(V1,V0) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_list/2

   %% clause 0:  make_list(V0,V0):-atomic(V0).
   %% clause 1:  make_list([V2,V1|'.'],[V1|V0]):-make_list(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> p20_c0 a0 a1 ctx cc alt

(* clause 0:  make_list(V0,V0):-atomic(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 ctx cc alt | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r37 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  make_list([V2,V1|'.'],[V1|V0]):-make_list(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V1|'.'] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t38 = tail_of_CONS c in
        let st, v1 = match pl_deref t38 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t39 = tail_of_CONS c in
              ((Jit.match_atomic t39 (`Atom "." : plTerm)), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "." : plTerm)); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v2, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (`Atom "." : plTerm))); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h40 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h40), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 ctx cc alt | Ok ->
  p20_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2,V1|'.'] *)
and p20_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1|'.'] *)
  let st, v1 = match pl_deref at with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t41 = tail_of_CONS c in
        ((Jit.match_atomic t41 (`Atom "." : plTerm)), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (`Atom "." : plTerm)); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h42 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h42), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 ctx cc alt | Ok ->
  p20_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (`Atom "." : plTerm))) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: make_list(V2,V0) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:try/2

   %% clause 0:  try(V1,V0):-listify(V1,V4),curry(V4,V3),t_reduce(V3,V2),make_list(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p30_c0 a0 a1 ctx cc alt

(* clause 0:  try(V1,V0):-listify(V1,V4),curry(V4,V3),t_reduce(V3,V2),make_list(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p30_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p30_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: listify(V1,V4) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: curry(V4,V3) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: t_reduce(V3,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_list(V2,V0) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark([V3,V2],[V1,V0]):-try(V3,V1),try(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 ctx cc alt
  | `Cons (ah, at) -> p13_c0_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p13_c0_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p13_c0_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  benchmark([V3,V2],[V1,V0]):-try(V3,V1),try(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t18 = tail_of_CONS c in
        let st, v2 = match pl_deref t18 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t19 = tail_of_CONS c in
              ((Jit.match_atomic t19 Jit.nil), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t20 = tail_of_CONS c in
        let st, v0 = match pl_deref t20 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t21 = tail_of_CONS c in
              ((Jit.match_atomic t21 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  p13_c0_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3,V2] *)
and p13_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: [V2] *)
  let st, v2 = match pl_deref at with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t22 = tail_of_CONS c in
        ((Jit.match_atomic t22 Jit.nil), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 Jit.nil); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t23 = tail_of_CONS c in
        let st, v0 = match pl_deref t23 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t24 = tail_of_CONS c in
              ((Jit.match_atomic t24 Jit.nil), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  p13_c0_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 Jit.nil)) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> flush_wakeups (fun alt -> p13_c0_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: try(V3,V1) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: try(V2,V0) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:intersectv_list/2

   %% clause 0:  intersectv_list([],[]).
   %% clause 1:  intersectv_list([V2|V1],V0):-intersectv_list(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p26_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p26_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p26_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p26_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p26_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_list([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p26_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p26_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p26_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p26_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  intersectv_list([V2|V1],V0):-intersectv_list(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p26_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p26_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p26_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p26_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p26_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p26_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: intersectv_list(V1,V2,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([fac(3),quick([3,1,2])]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p36_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p36_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p36_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p36_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  data([fac(3),quick([3,1,2])]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [fac(3),quick([3,1,2])] *)
  match Jit.match_ground a0 k248 with
  | Fail -> plFail alt | Slow -> p36_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [fac(3),quick([3,1,2])] *)
and p36_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p36_c0_slow a0 ctx cc alt | [] ->
  (* arg 1, head: fac(3) *)
  match Jit.match_ground ah k249 with
  | Fail -> plFail alt | Slow -> p36_c0_slow a0 ctx cc alt | Ok ->
  (* arg 1, tail: [quick([3,1,2])] *)
  match Jit.match_ground at k250 with
  | Fail -> plFail alt | Slow -> p36_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k248 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "e46e350965dff46e8cf966707c8e90fa" (fun () ->
  let batch = "e46e350965dff46e8cf966707c8e90fa" in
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
