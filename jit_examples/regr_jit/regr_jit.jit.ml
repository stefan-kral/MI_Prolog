[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o4 = Jit.op2 "//"
let m6 = Jit.module_ "user"
(* wk_log(body) *)
let k10 : plTerm = (`Compound1 ("wk_log", (`Atom "body" : plTerm)) : plTerm)
let r11 = Jit.find_ref "user" "assertz" 1
let o14 = Jit.op2 "-"
(* [1,2,3] *)
let k17 : plTerm = (`List ((`Int (Z.of_int (1)) : plTerm), [(`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (3)) : plTerm)]) : plTerm)
let r18 = Jit.find_ref "user" "member" 2
(* [a,b,c] *)
let k26 : plTerm = (`List ((`Atom "a" : plTerm), [(`Atom "b" : plTerm); (`Atom "c" : plTerm)]) : plTerm)
(* [b,c] *)
let k27 : plTerm = (`List ((`Atom "b" : plTerm), [(`Atom "c" : plTerm)]) : plTerm)
let r33 = Jit.find_ref "user" "freeze" 2
let r37 = Jit.find_ref "user" "length" 2
let k38 : Z.t = (Z.of_string "123456789012345678901234567890")
let o40 = Jit.op2 "+"
let r41 = Jit.find_ref "user" "call" 1
let o44 = Jit.op2 "*"
(* wk_log(body_a) *)
let k52 : plTerm = (`Compound1 ("wk_log", (`Atom "body_a" : plTerm)) : plTerm)
(* wk_log(body_b) *)
let k53 : plTerm = (`Compound1 ("wk_log", (`Atom "body_b" : plTerm)) : plTerm)
let k57 : Z.t = (Z.of_string "-4611686018427387904")



(* ==========================================================================
   user:deep/2

   %% clause 0:  deep(f(g(V1),[V1|V0]),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 2) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  deep(f(g(V1),[V1|V0]),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  (* arg 1: f(g(V1),[V1|V0]) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("f", x1, x2) ->
        (let st, v1 = match pl_deref x1 with
          | `Compound1 ("g", v1) ->
              (Ok, v1)
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "g" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v0 = match pl_deref x2 with
          | #is_CONS as c ->
              (let h3 = head_of_CONS c and v0 = tail_of_CONS c in
              ((Jit.unify_sync v1 h3), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "f" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:arith2/2

   %% clause 0:  arith2(V1,V0):-V0 is V1//2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  arith2(V1,V0):-V0 is V1//2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V0 is V1//2 => inline_is(general,unified) *)
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o4 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:app/3

   %% clause 0:  app([],V0,V0).
   %% clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p2_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p2_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p2_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  app([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok5 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok5 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok5 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p2_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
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
        (let h7 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h7), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p2_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h8), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: app(V0,V2,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:flt/1

   %% clause 0:  flt(1.5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 ctx cc alt

(* clause 0:  flt(1.5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 ctx cc alt in
  (* arg 1: 1.5 *)
  match Jit.match_atomic a0 (`Float (0x1.8p+0) : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Float (0x1.8p+0) : plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:first/2

   %% clause 0:  first(V1,[V1|V0]):-!.
   %% clause 1:  first(V2,[V1|V0]):-first(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  first(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h9 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h9), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  first(V2,[V1|V0]):-first(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 ctx cc alt in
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
  p4_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: first(V2,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v2) (v0) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:wk_p/0

   %% clause 0:  wk_p:-assertz(wk_log(body)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow  ctx cc alt | [] ->
  (* jit: entry => no_indexing -- arity 0 *)
      p5_c0  ctx cc alt

(* clause 0:  wk_p:-assertz(wk_log(body)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 (ctx:pl_context) cc alt =
  p5_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p5_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body (ctx:pl_context) cc alt =
  (* jit: assertz(wk_log(body)) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| k10 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:cut_disj/1

   %% clause 0:  cut_disj(V0):-V0=1,!;V0=2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 ctx cc alt

(* clause 0:  cut_disj(V0):-V0=1,!;V0=2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  (let alt = plPushAlt (fun alt -> (* jit: V0=2 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (2)) : plTerm) ctx alt then cc alt else plFail alt)) alt in (let kk12 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0=1 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (1)) : plTerm) ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt)))


(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9 is V0-1,tak(V9,V1,V2,V4),V8 is V1-1,tak(V8,V2,V0,V5),V7 is V2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)
    | Some false -> p7_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p7_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p7_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk13 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk13 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk13 alt else plFail alt) in general ()))

(* clause 1:  tak(V0,V1,V2,V3):-V9 is V0-1,tak(V9,V1,V2,V4),V8 is V1-1,tak(V8,V2,V0,V5),V7 is V2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p7_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in 
  (* jit: V9 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o14 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V9,V1,V2,V4) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v9) (v1) (v2) (v4) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is V1-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o14 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V8,V2,V0,V5) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v8) (v2) (v0) (v5) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V2-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.sub (Jit.int_of v2) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o14 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V7,V0,V1,V6) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v7) (v0) (v1) (v6) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tak(V4,V5,V6,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v5) (v6) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:max/3

   %% clause 0:  max(V0,V1,V0):-V0>=V1,!.
   %% clause 1:  max(V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  max(V0,V1,V0):-V0>=V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let kk15 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk15 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk15 alt else plFail alt) in general ()))

(* clause 1:  max(V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:cut_in_body/1

   %% clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p9_c0 a0 ctx cc alt

(* clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: member(V0,[1,2,3]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r18 [| v0; k17 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk16 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk16 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (2)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk16 alt else plFail alt) in general ()))) alt) alt else plFail alt)


(* ==========================================================================
   user:neg/1

   %% clause 0:  neg(V0):- \+V0=a.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p10_c0 a0 ctx cc alt

(* clause 0:  neg(V0):- \+V0=a. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  (let alt20 = alt in let alt = plPushAlt cc alt20 in let cut19 = alt in (let kk21 = (fun _ -> scc_prune alt20; plFail alt20) in (* jit: V0=a => inline_unify *)
      (if pl_unify v0 (`Atom "a" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk21 alt | _ -> flush_wakeups kk21 alt) else plFail alt)))


(* ==========================================================================
   user:nested/2

   %% clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 a1 ctx cc alt

(* clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt22 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=none => inline_unify *)
      (if pl_unify v0 (`Atom "none" : plTerm) ctx alt then cc alt else plFail alt)) alt22 in (* jit: member(V1,[1,2,3]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r18 [| v1; k17 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk25 = (fun _ -> scc_prune alt22; let alt = alt22 in (let alt23 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=other => inline_unify *)
      (if pl_unify v0 (`Atom "other" : plTerm) ctx alt then cc alt else plFail alt)) alt23 in (let kk24 = (fun _ -> scc_prune alt23; let alt = alt23 in (* jit: V0=two => inline_unify *)
      (if pl_unify v0 (`Atom "two" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1=:=2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk24 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (2)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then kk24 alt else plFail alt) in general ())))) in (* jit: V1>1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk25 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (1)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk25 alt else plFail alt) in general ()))) alt) alt else plFail alt))


(* ==========================================================================
   user:str/1

   %% clause 0:  str([a,b,c]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let ah = (`Atom "a" : plTerm) and at = k27 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p12_c0_k a0 ah at ctx cc alt)
  | #is_var -> p12_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p12_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p12_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p12_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  str([a,b,c]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c0_slow a0 ctx cc alt in
  (* arg 1: [a,b,c] *)
  match Jit.match_ground a0 k26 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [a,b,c] *)
and p12_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p12_c0_slow a0 ctx cc alt in
  (* arg 1, head: a *)
  let[@local] ok28 () =
  (* arg 1, tail: [b,c] *)
  match Jit.match_ground at k27 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "a" || Stdlib.String.equal a "a" then ok28 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "a" : plTerm); ok28 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k26 (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:ite/2

   %% clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p13_c0 a0 a1 ctx cc alt

(* clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt29 = alt in let alt = plPushAlt (fun alt -> (let alt31 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=zero => inline_unify *)
      (if pl_unify v0 (`Atom "zero" : plTerm) ctx alt then cc alt else plFail alt)) alt31 in (let kk32 = (fun _ -> scc_prune alt31; let alt = alt31 in (* jit: V0=neg => inline_unify *)
      (if pl_unify v0 (`Atom "neg" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1<0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk32 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then kk32 alt else plFail alt) in general ())))) alt29 in (let kk30 = (fun _ -> scc_prune alt29; let alt = alt29 in (* jit: V0=pos => inline_unify *)
      (if pl_unify v0 (`Atom "pos" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk30 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk30 alt else plFail alt) in general ())))


(* ==========================================================================
   user:fz/2

   %% clause 0:  fz(V1,V0):-freeze(V1,V0=woken).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p14_c0 a0 a1 ctx cc alt

(* clause 0:  fz(V1,V0):-freeze(V1,V0=woken). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: freeze(V1,V0=woken) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v1; ((pl_callable "=" [| v0; (`Atom "woken" : plTerm) |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:it/2

   %% clause 0:  it(V1,V0):-(V1=a->V0=yes),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p15_c0 a0 a1 ctx cc alt

(* clause 0:  it(V1,V0):-(V1=a->V0=yes),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p15_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt34 = alt in (let kk35 = (fun _ -> scc_prune alt34; let alt = alt34 in (* jit: V0=yes => inline_unify *)
      (if pl_unify v0 (`Atom "yes" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1=a => inline_unify *)
      (if pl_unify v1 (`Atom "a" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk35 alt | _ -> flush_wakeups kk35 alt) else plFail alt)))


(* ==========================================================================
   user:occ/2

   %% clause 0:  occ(V0,f(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p16_c0 a0 a1 ctx cc alt

(* clause 0:  occ(V0,f(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: f(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("f", x36) ->
        (Jit.unify_sync v0 x36)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "f" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "f" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:lst/2

   %% clause 0:  lst(V1,V0):-length(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p17_c0 a0 a1 ctx cc alt

(* clause 0:  lst(V1,V0):-length(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p17_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p17_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: length(V1,V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r37 [| v1; v0 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:bigint/1

   %% clause 0:  bigint(123456789012345678901234567890).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Int k38 : plTerm); p18_c0_k a0 ctx cc alt)
  | #is_var -> p18_c0 a0 ctx cc alt
  | `Int z -> if Z.equal z k38 then p18_c0_k a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  bigint(123456789012345678901234567890). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c0_slow a0 ctx cc alt in
  (* arg 1: 123456789012345678901234567890 *)
  match Jit.match_atomic a0 (`Int k38 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: 123456789012345678901234567890 *)
and p18_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int k38 : plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:cmp/2

   %% clause 0:  cmp(V1,V0):-V1<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p19_c0 a0 a1 ctx cc alt

(* clause 0:  cmp(V1,V0):-V1<V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V1<V0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v0) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:len/2

   %% clause 0:  len([],0).
   %% clause 1:  len([V2|V1],V0):-len(V1,V3),V0 is V3+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p20_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p20_c0_k a0 a1 ctx cc alt)
  | #is_var -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p20_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p20_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p20_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p20_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  len([],0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok39 () =
  (* arg 2: 0 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok39 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok39 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p20_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p20_c0_slow a0 a1 ctx cc alt in
  (* arg 2: 0 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 (`Int (Z.of_int (0)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  len([V2|V1],V0):-len(V1,V3),V0 is V3+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c1_slow a0 a1 ctx cc alt in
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
  p20_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p20_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p20_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p20_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: len(V1,V3) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v1) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0 is V3+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o40 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)


(* ==========================================================================
   user:meta/1

   %% clause 0:  meta(V0):-call(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p21_c0 a0 ctx cc alt

(* clause 0:  meta(V0):-call(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p21_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: call(V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r41 [| v0 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:pair/2

   %% clause 0:  pair(V0-V1,V1-V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("-", 2) -> p22_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pair(V0-V1,V1-V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0-V1 *)
  let st, v0, v1 = match pl_deref a0 with
    | `Pair (v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1-V0 *)
  let st = match pl_deref a1 with
    | `Pair (x42, x43) ->
        (match Jit.unify_sync v1 x42 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x43)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "-" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "-" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:arith/2

   %% clause 0:  arith(V1,V0):-V0 is V1*2+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p23_c0 a0 a1 ctx cc alt

(* clause 0:  arith(V1,V0):-V0 is V1*2+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*2+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Z.mul (Jit.int_of v1) (Z.of_int (2))) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o44 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o40 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:same/2

   %% clause 0:  same(V0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p24_c0 a0 a1 ctx cc alt

(* clause 0:  same(V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:nrev/2

   %% clause 0:  nrev([],[]).
   %% clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p25_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p25_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p25_c0_k a0 a1 ctx cc alt)
  | #is_var -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p25_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p25_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p25_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p25_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  nrev([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok45 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok45 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p25_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p25_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify_nil a1 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c1_slow a0 a1 ctx cc alt in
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
  p25_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p25_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p25_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p25_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: nrev(V1,V3) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v1) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: app(V3,[V2],V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) ((Jit.cons v2 Jit.nil)) (v0) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:kind/2

   %% clause 0:  kind(a,atom_a).
   %% clause 1:  kind(b,atom_b).
   %% clause 2:  kind(1,one).
   %% clause 3:  kind(2,two).
   %% clause 4:  kind(f(V0),f1).
   %% clause 5:  kind(g(V1,V0),g2).
   %% clause 6:  kind([],nil).
   %% clause 7:  kind([V1|V0],cons).
   %% clause 8:  kind(V0,any(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c5_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c6_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c7_slow a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p26_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c5 a0 a1 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p26_c7_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p26_c6_k a0 a1 ctx cc alt)) alt)) alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); p26_c3_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p26_c2_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "b" : plTerm); p26_c1_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "a" : plTerm); p26_c0_k a0 a1 ctx cc alt)
  | #is_var -> p26_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p26_c6_k a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p26_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p26_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p26_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt))
  | `Atom s -> (match s with "a" -> p26_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) | "b" -> p26_c1_k a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) | _ -> p26_c8 a0 a1 ctx cc alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (1) -> p26_c2_k a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) | (2) -> p26_c3_k a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) | _ -> p26_c8 a0 a1 ctx cc alt)
    else p26_c8 a0 a1 ctx cc alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 1) -> p26_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) | ("g", 2) -> p26_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c8 a0 a1 ctx cc alt) alt) | _ -> p26_c8 a0 a1 ctx cc alt)
  | _ -> p26_c8 a0 a1 ctx cc alt

(* clause 0:  kind(a,atom_a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c0_slow a0 a1 ctx cc alt in
  (* arg 1: a *)
  let[@local] ok46 () =
  (* arg 2: atom_a *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_a" || Stdlib.String.equal a "atom_a" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "atom_a" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a" || Stdlib.String.equal a "a" then ok46 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "a" : plTerm); ok46 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a *)
and p26_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c0_slow a0 a1 ctx cc alt in
  (* arg 2: atom_a *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_a" || Stdlib.String.equal a "atom_a" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "atom_a" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "a" : plTerm) (fun alt -> Jit.unify a1 (`Atom "atom_a" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  kind(b,atom_b). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c1_slow a0 a1 ctx cc alt in
  (* arg 1: b *)
  let[@local] ok47 () =
  (* arg 2: atom_b *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_b" || Stdlib.String.equal a "atom_b" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "atom_b" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "b" || Stdlib.String.equal a "b" then ok47 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "b" : plTerm); ok47 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: b *)
and p26_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c1_slow a0 a1 ctx cc alt in
  (* arg 2: atom_b *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_b" || Stdlib.String.equal a "atom_b" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "atom_b" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "b" : plTerm) (fun alt -> Jit.unify a1 (`Atom "atom_b" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  kind(1,one). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c2_slow a0 a1 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok48 () =
  (* arg 2: one *)
  (match pl_deref a1 with
   | `Atom a -> if a == "one" || Stdlib.String.equal a "one" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "one" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok48 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok48 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p26_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c2_slow a0 a1 ctx cc alt in
  (* arg 2: one *)
  (match pl_deref a1 with
   | `Atom a -> if a == "one" || Stdlib.String.equal a "one" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "one" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "one" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  kind(2,two). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c3_slow a0 a1 ctx cc alt in
  (* arg 1: 2 *)
  let[@local] ok49 () =
  (* arg 2: two *)
  (match pl_deref a1 with
   | `Atom a -> if a == "two" || Stdlib.String.equal a "two" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "two" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then ok49 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok49 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p26_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c3_slow a0 a1 ctx cc alt in
  (* arg 2: two *)
  (match pl_deref a1 with
   | `Atom a -> if a == "two" || Stdlib.String.equal a "two" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "two" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "two" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  kind(f(V0),f1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c4_slow a0 a1 ctx cc alt in
  (* arg 1: f(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("f", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "f" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: f1 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "f1" || Stdlib.String.equal a "f1" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "f1" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "f1" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  kind(g(V1,V0),g2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c5_slow a0 a1 ctx cc alt in
  (* arg 1: g(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("g", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "g" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: g2 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "g2" || Stdlib.String.equal a "g2" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "g2" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "g" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "g2" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 6:  kind([],nil). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c6_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok50 () =
  (* arg 2: nil *)
  (match pl_deref a1 with
   | `Atom a -> if a == "nil" || Stdlib.String.equal a "nil" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "nil" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok50 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok50 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p26_c6_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p26_c6_slow a0 a1 ctx cc alt in
  (* arg 2: nil *)
  (match pl_deref a1 with
   | `Atom a -> if a == "nil" || Stdlib.String.equal a "nil" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "nil" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 (`Atom "nil" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 7:  kind([V1|V0],cons). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c7_slow a0 a1 ctx cc alt in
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
  (* arg 2: cons *)
  (match pl_deref a1 with
   | `Atom a -> if a == "cons" || Stdlib.String.equal a "cons" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "cons" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [V1|V0] *)
and p26_c7_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p26_c7_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: cons *)
  (match pl_deref a1 with
   | `Atom a -> if a == "cons" || Stdlib.String.equal a "cons" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "cons" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (`Atom "cons" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 8:  kind(V0,any(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c8_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("any", x51) ->
        (Jit.unify_sync v0 x51)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "any" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "any" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "any" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:wk_q/1

   %% clause 0:  wk_q(a):-assertz(wk_log(body_a)).
   %% clause 1:  wk_q(b):-assertz(wk_log(body_b)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 ctx cc (plPushAlt (fun alt -> p27_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "b" : plTerm); p27_c1_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "a" : plTerm); p27_c0_k a0 ctx cc alt)
  | #is_var -> p27_c0 a0 ctx cc (plPushAlt (fun alt -> p27_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "a" -> p27_c0_k a0 ctx cc alt | "b" -> p27_c1_k a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  wk_q(a):-assertz(wk_log(body_a)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c0_slow a0 ctx cc alt in
  (* arg 1: a *)
  (match pl_deref a0 with
   | `Atom a -> if a == "a" || Stdlib.String.equal a "a" then p27_c0_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "a" : plTerm); p27_c0_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a *)
and p27_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      p27_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "a" : plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body (ctx:pl_context) cc alt =
  (* jit: assertz(wk_log(body_a)) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| k52 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  wk_q(b):-assertz(wk_log(body_b)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c1_slow a0 ctx cc alt in
  (* arg 1: b *)
  (match pl_deref a0 with
   | `Atom a -> if a == "b" || Stdlib.String.equal a "b" then p27_c1_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "b" : plTerm); p27_c1_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: b *)
and p27_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      p27_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "b" : plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body (ctx:pl_context) cc alt =
  (* jit: assertz(wk_log(body_b)) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| k53 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:ik/2

   %% clause 0:  ik(0,zero).
   %% clause 1:  ik(-3,minus3).
   %% clause 2:  ik(4611686018427387903,max_int).
   %% clause 3:  ik(-4611686018427387904,min_int).
   %% clause 4:  ik(123456789012345678901234567890,big).
   %% clause 5:  ik(V0,any(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p28_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p28_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p28_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p28_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt) in Jit.bind_plain v (`Int k38 : plTerm); p28_c4_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int k57 : plTerm); p28_c3_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (4611686018427387903)) : plTerm); p28_c2_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (-3)) : plTerm); p28_c1_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p28_c0_k a0 a1 ctx cc alt)
  | #is_var -> p28_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p28_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (-4611686018427387904) -> p28_c3_k a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt) | (-3) -> p28_c1_k a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt) | (0) -> p28_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt) | (4611686018427387903) -> p28_c2_k a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt) | _ -> p28_c5 a0 a1 ctx cc alt)
    else if Z.equal z k38 then p28_c4_k a0 a1 ctx cc (plPushAlt (fun alt -> p28_c5 a0 a1 ctx cc alt) alt) else p28_c5 a0 a1 ctx cc alt)
  | _ -> p28_c5 a0 a1 ctx cc alt

(* clause 0:  ik(0,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c0_slow a0 a1 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok54 () =
  (* arg 2: zero *)
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok54 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok54 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p28_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p28_c0_slow a0 a1 ctx cc alt in
  (* arg 2: zero *)
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  ik(-3,minus3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c1_slow a0 a1 ctx cc alt in
  (* arg 1: -3 *)
  let[@local] ok55 () =
  (* arg 2: minus3 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "minus3" || Stdlib.String.equal a "minus3" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "minus3" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (-3)) then ok55 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (-3)) : plTerm); ok55 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: -3 *)
and p28_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p28_c1_slow a0 a1 ctx cc alt in
  (* arg 2: minus3 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "minus3" || Stdlib.String.equal a "minus3" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "minus3" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (-3)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "minus3" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  ik(4611686018427387903,max_int). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c2_slow a0 a1 ctx cc alt in
  (* arg 1: 4611686018427387903 *)
  let[@local] ok56 () =
  (* arg 2: max_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "max_int" || Stdlib.String.equal a "max_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "max_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4611686018427387903)) then ok56 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4611686018427387903)) : plTerm); ok56 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4611686018427387903 *)
and p28_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p28_c2_slow a0 a1 ctx cc alt in
  (* arg 2: max_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "max_int" || Stdlib.String.equal a "max_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "max_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (4611686018427387903)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "max_int" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  ik(-4611686018427387904,min_int). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c3_slow a0 a1 ctx cc alt in
  (* arg 1: -4611686018427387904 *)
  match Jit.match_atomic a0 (`Int k57 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: min_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "min_int" || Stdlib.String.equal a "min_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "min_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: -4611686018427387904 *)
and p28_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p28_c3_slow a0 a1 ctx cc alt in
  (* arg 2: min_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "min_int" || Stdlib.String.equal a "min_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "min_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int k57 : plTerm) (fun alt -> Jit.unify a1 (`Atom "min_int" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  ik(123456789012345678901234567890,big). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c4_slow a0 a1 ctx cc alt in
  (* arg 1: 123456789012345678901234567890 *)
  match Jit.match_atomic a0 (`Int k38 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: big *)
  (match pl_deref a1 with
   | `Atom a -> if a == "big" || Stdlib.String.equal a "big" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "big" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 123456789012345678901234567890 *)
and p28_c4_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p28_c4_slow a0 a1 ctx cc alt in
  (* arg 2: big *)
  (match pl_deref a1 with
   | `Atom a -> if a == "big" || Stdlib.String.equal a "big" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "big" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int k38 : plTerm) (fun alt -> Jit.unify a1 (`Atom "big" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  ik(V0,any(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c5_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("any", x58) ->
        (Jit.unify_sync v0 x58)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "any" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "any" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "any" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:disj/1

   %% clause 0:  disj(V0):-V0=1;V0=2;V0=3.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p29_c0 a0 ctx cc alt

(* clause 0:  disj(V0):-V0=1;V0=2;V0=3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p29_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p29_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c0_body v0 (ctx:pl_context) cc alt =
  (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> (* jit: V0=3 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (3)) : plTerm) ctx alt then cc alt else plFail alt)) alt in (* jit: V0=2 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (2)) : plTerm) ctx alt then cc alt else plFail alt))) alt in (* jit: V0=1 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (1)) : plTerm) ctx alt then cc alt else plFail alt))

let () = Jit.register "5dc58591735147a419ab13f8361c963f" (fun () ->
  let batch = "5dc58591735147a419ab13f8361c963f" in
  Jit.install batch "user" "deep" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "arith2" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "app" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "flt" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "first" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "wk_p" 0 (fun args ctx cc alt -> p5  ctx cc alt);
  Jit.install batch "user" "cut_disj" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "tak" 4 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "max" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "cut_in_body" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install batch "user" "neg" 1 (fun args ctx cc alt -> p10 args.(0) ctx cc alt);
  Jit.install batch "user" "nested" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "str" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install batch "user" "ite" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "fz" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "it" 2 (fun args ctx cc alt -> p15 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "occ" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "lst" 2 (fun args ctx cc alt -> p17 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "bigint" 1 (fun args ctx cc alt -> p18 args.(0) ctx cc alt);
  Jit.install batch "user" "cmp" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "len" 2 (fun args ctx cc alt -> p20 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "meta" 1 (fun args ctx cc alt -> p21 args.(0) ctx cc alt);
  Jit.install batch "user" "pair" 2 (fun args ctx cc alt -> p22 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "arith" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "same" 2 (fun args ctx cc alt -> p24 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "nrev" 2 (fun args ctx cc alt -> p25 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "kind" 2 (fun args ctx cc alt -> p26 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "wk_q" 1 (fun args ctx cc alt -> p27 args.(0) ctx cc alt);
  Jit.install batch "user" "ik" 2 (fun args ctx cc alt -> p28 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "disj" 1 (fun args ctx cc alt -> p29 args.(0) ctx cc alt);
  ())
