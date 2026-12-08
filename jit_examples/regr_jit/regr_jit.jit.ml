[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o4 = Jit.op2 "//"
let m5 = Jit.module_ "user"
let o10 = Jit.op2 "-"
(* [1,2,3] *)
let k13 : plTerm = (`Cons ((`Int (Z.of_int (1)) : plTerm), `Cons ((`Int (Z.of_int (2)) : plTerm), `Cons ((`Int (Z.of_int (3)) : plTerm), (`Nil () : plTerm)))) : plTerm)
let r14 = Jit.find_ref "user" "member" 2
(* [a,b,c] *)
let k22 : plTerm = (`Cons ((`Atom "a" : plTerm), `Cons ((`Atom "b" : plTerm), `Cons ((`Atom "c" : plTerm), (`Nil () : plTerm)))) : plTerm)
let r27 = Jit.find_ref "user" "freeze" 2
let r31 = Jit.find_ref "user" "length" 2
let k32 : Z.t = (Z.of_string "123456789012345678901234567890")
let o33 = Jit.op2 "+"
let r34 = Jit.find_ref "user" "call" 1
let o37 = Jit.op2 "*"



(* ==========================================================================
   user:deep/2

   %% clause 0:  deep(f(g(V1),[V1|V0]),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 2) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  deep(f(g(V1),[V1|V0]),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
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
              match Jit.unify_sync v1 h3 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "f" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  p0_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:arith2/2

   %% clause 0:  arith2(V1,V0):-V0 is V1//2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  arith2(V1,V0):-V0 is V1//2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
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
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p2_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  app([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h6 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h6 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: app(V0,V2,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:flt/1

   %% clause 0:  flt(1.5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p3_c0 a0 ctx cc alt

(* clause 0:  flt(1.5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 1.5 *)
  match Jit.match_atomic a0 (`Float (0x1.8p+0) : plTerm) with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 ctx cc alt | Ok ->
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Float (0x1.8p+0) : plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:first/2

   %% clause 0:  first(V1,[V1|V0]):-!.
   %% clause 1:  first(V2,[V1|V0]):-first(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  first(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h7 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h7 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 ctx cc alt | Ok ->
  p4_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  first(V2,[V1|V0]):-first(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 ctx cc alt | Ok ->
  p4_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: first(V2,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v2) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:cut_disj/1

   %% clause 0:  cut_disj(V0):-V0=1,!;V0=2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p5_c0 a0 ctx cc alt

(* clause 0:  cut_disj(V0):-V0=1,!;V0=2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  (let alt = plPushAlt (fun alt -> (* jit: V0=2 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (2)) : plTerm) ctx alt then cc alt else plFail alt)) alt in (let kk8 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0=1 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (1)) : plTerm) ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt)))


(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9 is V0-1,tak(V9,V1,V2,V4),V8 is V1-1,tak(V8,V2,V0,V5),V7 is V2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p6_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk9 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk9 alt else plFail alt) in general ()))

(* clause 1:  tak(V0,V1,V2,V3):-V9 is V0-1,tak(V9,V1,V2,V4),V8 is V1-1,tak(V8,V2,V0,V5),V7 is V2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p6_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: V9 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V9,V1,V2,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v9) (v1) (v2) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is V1-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V8,V2,V0,V5) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v8) (v2) (v0) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V2-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.sub (Jit.int_of v2) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V7,V0,V1,V6) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v7) (v0) (v1) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tak(V4,V5,V6,V3) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v4) (v5) (v6) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:max/3

   %% clause 0:  max(V0,V1,V0):-V0>=V1,!.
   %% clause 1:  max(V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  max(V0,V1,V0):-V0>=V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let kk11 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk11 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk11 alt else plFail alt) in general ()))

(* clause 1:  max(V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:cut_in_body/1

   %% clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p8_c0 a0 ctx cc alt

(* clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p8_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: member(V0,[1,2,3]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r14 [| v0; k13 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk12 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk12 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (2)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk12 alt else plFail alt) in general ()))) alt) alt else plFail alt)


(* ==========================================================================
   user:neg/1

   %% clause 0:  neg(V0):- \+V0=a.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p9_c0 a0 ctx cc alt

(* clause 0:  neg(V0):- \+V0=a. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (let alt16 = alt in let alt = plPushAlt cc alt16 in let cut15 = alt in (let kk17 = (fun _ -> scc_prune alt16; plFail alt16) in (* jit: V0=a => inline_unify *)
      (if pl_unify v0 (`Atom "a" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt)))


(* ==========================================================================
   user:nested/2

   %% clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p10_c0 a0 a1 ctx cc alt

(* clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p10_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt18 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=none => inline_unify *)
      (if pl_unify v0 (`Atom "none" : plTerm) ctx alt then cc alt else plFail alt)) alt18 in (* jit: member(V1,[1,2,3]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r14 [| v1; k13 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk21 = (fun _ -> scc_prune alt18; let alt = alt18 in (let alt19 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=other => inline_unify *)
      (if pl_unify v0 (`Atom "other" : plTerm) ctx alt then cc alt else plFail alt)) alt19 in (let kk20 = (fun _ -> scc_prune alt19; let alt = alt19 in (* jit: V0=two => inline_unify *)
      (if pl_unify v0 (`Atom "two" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1=:=2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk20 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (2)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then kk20 alt else plFail alt) in general ())))) in (* jit: V1>1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk21 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (1)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk21 alt else plFail alt) in general ()))) alt) alt else plFail alt))


(* ==========================================================================
   user:str/1

   %% clause 0:  str([a,b,c]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p11_c0 a0 ctx cc alt
  | #is_CONS -> p11_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  str([a,b,c]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [a,b,c] *)
  match Jit.match_ground a0 k22 with
  | Fail -> plFail alt | Slow -> p11_c0_slow a0 ctx cc alt | Ok ->
  p11_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k22 (fun alt -> flush_wakeups (fun alt -> p11_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:ite/2

   %% clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p12_c0 a0 a1 ctx cc alt

(* clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p12_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt23 = alt in let alt = plPushAlt (fun alt -> (let alt25 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=zero => inline_unify *)
      (if pl_unify v0 (`Atom "zero" : plTerm) ctx alt then cc alt else plFail alt)) alt25 in (let kk26 = (fun _ -> scc_prune alt25; let alt = alt25 in (* jit: V0=neg => inline_unify *)
      (if pl_unify v0 (`Atom "neg" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1<0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk26 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then kk26 alt else plFail alt) in general ())))) alt23 in (let kk24 = (fun _ -> scc_prune alt23; let alt = alt23 in (* jit: V0=pos => inline_unify *)
      (if pl_unify v0 (`Atom "pos" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk24 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk24 alt else plFail alt) in general ())))


(* ==========================================================================
   user:fz/2

   %% clause 0:  fz(V1,V0):-freeze(V1,V0=woken).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p13_c0 a0 a1 ctx cc alt

(* clause 0:  fz(V1,V0):-freeze(V1,V0=woken). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: freeze(V1,V0=woken) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r27 [| v1; ((pl_callable "=" [| v0; (`Atom "woken" : plTerm) |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:it/2

   %% clause 0:  it(V1,V0):-(V1=a->V0=yes),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p14_c0 a0 a1 ctx cc alt

(* clause 0:  it(V1,V0):-(V1=a->V0=yes),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt28 = alt in (let kk29 = (fun _ -> scc_prune alt28; let alt = alt28 in (* jit: V0=yes => inline_unify *)
      (if pl_unify v0 (`Atom "yes" : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V1=a => inline_unify *)
      (if pl_unify v1 (`Atom "a" : plTerm) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt)))


(* ==========================================================================
   user:occ/2

   %% clause 0:  occ(V0,f(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p15_c0 a0 a1 ctx cc alt

(* clause 0:  occ(V0,f(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: f(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("f", x30) ->
        (match Jit.unify_sync v0 x30 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "f" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "f" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 ctx cc alt | Ok ->
  p15_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:lst/2

   %% clause 0:  lst(V1,V0):-length(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p16_c0 a0 a1 ctx cc alt

(* clause 0:  lst(V1,V0):-length(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p16_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: length(V1,V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r31 [| v1; v0 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:bigint/1

   %% clause 0:  bigint(123456789012345678901234567890).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p17_c0 a0 ctx cc alt
  | `Int z -> if Z.equal z k32 then p17_c0 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  bigint(123456789012345678901234567890). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 123456789012345678901234567890 *)
  match Jit.match_atomic a0 (`Int k32 : plTerm) with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 ctx cc alt | Ok ->
  p17_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int k32 : plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:cmp/2

   %% clause 0:  cmp(V1,V0):-V1<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p18_c0 a0 a1 ctx cc alt

(* clause 0:  cmp(V1,V0):-V1<V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p18_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 (ctx:pl_context) cc alt =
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
let rec p19 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p19_c0 a0 a1 ctx cc alt
  | #is_CONS -> p19_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  len([],0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 0 *)
  match Jit.match_atomic a1 (`Int (Z.of_int (0)) : plTerm) with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 (`Int (Z.of_int (0)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  len([V2|V1],V0):-len(V1,V3),V0 is V3+1. *)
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
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: len(V1,V3) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0 is V3+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o33 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)


(* ==========================================================================
   user:meta/1

   %% clause 0:  meta(V0):-call(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p20_c0 a0 ctx cc alt

(* clause 0:  meta(V0):-call(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: call(V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r34 [| v0 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:pair/2

   %% clause 0:  pair(V0-V1,V1-V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("-", 2) -> p21_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pair(V0-V1,V1-V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0-V1 *)
  let st, v0, v1 = match pl_deref a0 with
    | `Pair (v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1-V0 *)
  let st = match pl_deref a1 with
    | `Pair (x35, x36) ->
        (match Jit.unify_sync v1 x35 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x36 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "-" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  p21_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:arith/2

   %% clause 0:  arith(V1,V0):-V0 is V1*2+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p22_c0 a0 a1 ctx cc alt

(* clause 0:  arith(V1,V0):-V0 is V1*2+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p22_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*2+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Z.mul (Jit.int_of v1) (Z.of_int (2))) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o37 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o33 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:same/2

   %% clause 0:  same(V0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p23_c0 a0 a1 ctx cc alt

(* clause 0:  same(V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 ctx cc alt | Ok ->
  p23_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:nrev/2

   %% clause 0:  nrev([],[]).
   %% clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p24_c0 a0 a1 ctx cc alt
  | #is_CONS -> p24_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  nrev([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 ctx cc alt | Ok ->
  p24_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups (fun alt -> p24_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p24_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: nrev(V1,V3) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: app(V3,[V2],V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) ((Jit.cons v2 Jit.nil)) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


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
let rec p25 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p25_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p25_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "a" -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | "b" -> p25_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | _ -> p25_c8 a0 a1 ctx cc alt)
  | `Int z -> if Z.equal z (Z.of_int (1)) then p25_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) else if Z.equal z (Z.of_int (2)) then p25_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) else p25_c8 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 1) -> p25_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | ("g", 2) -> p25_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | _ -> p25_c8 a0 a1 ctx cc alt)
  | _ -> p25_c8 a0 a1 ctx cc alt

(* clause 0:  kind(a,atom_a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: a *)
  match Jit.match_atomic a0 (`Atom "a" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: atom_a *)
  match Jit.match_atomic a1 (`Atom "atom_a" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 ctx cc alt | Ok ->
  p25_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "a" : plTerm) (fun alt -> Jit.unify a1 (`Atom "atom_a" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  kind(b,atom_b). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: b *)
  match Jit.match_atomic a0 (`Atom "b" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: atom_b *)
  match Jit.match_atomic a1 (`Atom "atom_b" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 ctx cc alt | Ok ->
  p25_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "b" : plTerm) (fun alt -> Jit.unify a1 (`Atom "atom_b" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  kind(1,one). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: one *)
  match Jit.match_atomic a1 (`Atom "one" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c2_slow a0 a1 ctx cc alt | Ok ->
  p25_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "one" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  kind(2,two). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (2)) : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: two *)
  match Jit.match_atomic a1 (`Atom "two" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c3_slow a0 a1 ctx cc alt | Ok ->
  p25_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a1 (`Atom "two" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  kind(f(V0),f1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: f(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("f", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "f" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p25_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: f1 *)
  match Jit.match_atomic a1 (`Atom "f1" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c4_slow a0 a1 ctx cc alt | Ok ->
  p25_c4_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "f1" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c4_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c4_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  kind(g(V1,V0),g2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: g(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("g", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "g" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p25_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: g2 *)
  match Jit.match_atomic a1 (`Atom "g2" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c5_slow a0 a1 ctx cc alt | Ok ->
  p25_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "g" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "g2" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c5_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c5_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  kind([],nil). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p25_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: nil *)
  match Jit.match_atomic a1 (`Atom "nil" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c6_slow a0 a1 ctx cc alt | Ok ->
  p25_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 (`Atom "nil" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  kind([V1|V0],cons). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c7_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p25_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons *)
  match Jit.match_atomic a1 (`Atom "cons" : plTerm) with
  | Fail -> plFail alt | Slow -> p25_c7_slow a0 a1 ctx cc alt | Ok ->
  p25_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (`Atom "cons" : plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c7_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c7_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  kind(V0,any(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("any", x38) ->
        (match Jit.unify_sync v0 x38 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "any" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "any" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p25_c8_slow a0 a1 ctx cc alt | Ok ->
  p25_c8_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "any" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c8_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c8_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:disj/1

   %% clause 0:  disj(V0):-V0=1;V0=2;V0=3.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p26_c0 a0 ctx cc alt

(* clause 0:  disj(V0):-V0=1;V0=2;V0=3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p26_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 (ctx:pl_context) cc alt =
  (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> (* jit: V0=3 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (3)) : plTerm) ctx alt then cc alt else plFail alt)) alt in (* jit: V0=2 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (2)) : plTerm) ctx alt then cc alt else plFail alt))) alt in (* jit: V0=1 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (1)) : plTerm) ctx alt then cc alt else plFail alt))

let () = Jit.register "6db7636806d2384159e68e81ff3cbe9e" (fun () ->
  let batch = "6db7636806d2384159e68e81ff3cbe9e" in
  Jit.install batch "user" "deep" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "arith2" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "app" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "flt" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "first" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "cut_disj" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "tak" 4 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "max" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "cut_in_body" 1 (fun args ctx cc alt -> p8 args.(0) ctx cc alt);
  Jit.install batch "user" "neg" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install batch "user" "nested" 2 (fun args ctx cc alt -> p10 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "str" 1 (fun args ctx cc alt -> p11 args.(0) ctx cc alt);
  Jit.install batch "user" "ite" 2 (fun args ctx cc alt -> p12 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "fz" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "it" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "occ" 2 (fun args ctx cc alt -> p15 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "lst" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "bigint" 1 (fun args ctx cc alt -> p17 args.(0) ctx cc alt);
  Jit.install batch "user" "cmp" 2 (fun args ctx cc alt -> p18 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "len" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "meta" 1 (fun args ctx cc alt -> p20 args.(0) ctx cc alt);
  Jit.install batch "user" "pair" 2 (fun args ctx cc alt -> p21 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "arith" 2 (fun args ctx cc alt -> p22 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "same" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "nrev" 2 (fun args ctx cc alt -> p24 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "kind" 2 (fun args ctx cc alt -> p25 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "disj" 1 (fun args ctx cc alt -> p26 args.(0) ctx cc alt);
  ())
