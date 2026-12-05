[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o4 = Jit.op2 "//"
let k5 : is_number = (Jit.num_const (plIntTerm 2))
let m6 = Jit.module_ "user"
(* 1.5 *)
let k8 : plTerm = (`Float (Int64.float_of_bits (4609434218613702656L)) : plTerm)
(* 1.5 *)
let k9 : plTerm = (`Float (Int64.float_of_bits (4609434218613702656L)) : plTerm)
(* 1 *)
let k11 : plTerm = (plIntTerm 1)
(* 2 *)
let k13 : plTerm = (plIntTerm 2)
let k15 : plTerm = (Jit.me_cmp "=<")
let o17 = Jit.op2 "-"
let k18 : is_number = (Jit.num_const (plIntTerm 1))
let k19 : Z.t = (Z.of_string "1")
let k21 : is_number = (Jit.num_const (plIntTerm 1))
let k22 : Z.t = (Z.of_string "1")
let k24 : is_number = (Jit.num_const (plIntTerm 1))
let k25 : Z.t = (Z.of_string "1")
let k27 : plTerm = (Jit.me_cmp ">=")
let k29 : plTerm = (Jit.me_cmp ">=")
let k30 : is_number = (Jit.num_const (plIntTerm 2))
let k31 : Z.t = (Z.of_string "2")
(* [1,2,3] *)
let k32 : plTerm = (Jit.cons_chain [(plIntTerm 1); (plIntTerm 2); (plIntTerm 3)] (`Nil () : plTerm))
let r33 = Jit.find_ref "user" "member" 2
(* a *)
let k36 : plTerm = (`Atom "a" : plTerm)
(* two *)
let k40 : plTerm = (`Atom "two" : plTerm)
let k42 : plTerm = (Jit.me_cmp "=:=")
let k43 : is_number = (Jit.num_const (plIntTerm 2))
let k44 : Z.t = (Z.of_string "2")
(* other *)
let k45 : plTerm = (`Atom "other" : plTerm)
let k47 : plTerm = (Jit.me_cmp ">")
let k48 : is_number = (Jit.num_const (plIntTerm 1))
let k49 : Z.t = (Z.of_string "1")
(* [1,2,3] *)
let k50 : plTerm = (Jit.cons_chain [(plIntTerm 1); (plIntTerm 2); (plIntTerm 3)] (`Nil () : plTerm))
(* none *)
let k51 : plTerm = (`Atom "none" : plTerm)
(* [a,b,c] *)
let k52 : plTerm = (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "c" : plTerm)] (`Nil () : plTerm))
(* [a,b,c] *)
let k53 : plTerm = (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "c" : plTerm)] (`Nil () : plTerm))
(* pos *)
let k55 : plTerm = (`Atom "pos" : plTerm)
let k57 : plTerm = (Jit.me_cmp ">")
let k58 : is_number = (Jit.num_const (plIntTerm 0))
let k59 : Z.t = (Z.of_string "0")
(* neg *)
let k61 : plTerm = (`Atom "neg" : plTerm)
let k63 : plTerm = (Jit.me_cmp "<")
let k64 : is_number = (Jit.num_const (plIntTerm 0))
let k65 : Z.t = (Z.of_string "0")
(* zero *)
let k66 : plTerm = (`Atom "zero" : plTerm)
(* woken *)
let k67 : plTerm = (`Atom "woken" : plTerm)
let r68 = Jit.find_ref "user" "freeze" 2
(* yes *)
let k70 : plTerm = (`Atom "yes" : plTerm)
(* a *)
let k71 : plTerm = (`Atom "a" : plTerm)
let r74 = Jit.find_ref "user" "length" 2
(* 123456789012345678901234567890 *)
let k75 : plTerm = (plIntTerm_of_z (Z.of_string "123456789012345678901234567890"))
(* 123456789012345678901234567890 *)
let k76 : plTerm = (plIntTerm_of_z (Z.of_string "123456789012345678901234567890"))
let k77 : Z.t = (Z.of_string "123456789012345678901234567890")
let k78 : plTerm = (Jit.me_cmp "<")
(* 0 *)
let k79 : plTerm = (plIntTerm 0)
(* 0 *)
let k80 : plTerm = (plIntTerm 0)
let o81 = Jit.op2 "+"
let k82 : is_number = (Jit.num_const (plIntTerm 1))
let k83 : Z.t = (Z.of_string "1")
let r84 = Jit.find_ref "user" "call" 1
let k87 : is_number = (Jit.num_const (plIntTerm 1))
let o88 = Jit.op2 "*"
let k89 : is_number = (Jit.num_const (plIntTerm 2))
let k90 : Z.t = (Z.of_string "2")
let k91 : Z.t = (Z.of_string "1")
(* a *)
let k92 : plTerm = (`Atom "a" : plTerm)
(* atom_a *)
let k93 : plTerm = (`Atom "atom_a" : plTerm)
(* a *)
let k94 : plTerm = (`Atom "a" : plTerm)
(* atom_a *)
let k95 : plTerm = (`Atom "atom_a" : plTerm)
(* b *)
let k96 : plTerm = (`Atom "b" : plTerm)
(* atom_b *)
let k97 : plTerm = (`Atom "atom_b" : plTerm)
(* b *)
let k98 : plTerm = (`Atom "b" : plTerm)
(* atom_b *)
let k99 : plTerm = (`Atom "atom_b" : plTerm)
(* 1 *)
let k100 : plTerm = (plIntTerm 1)
(* one *)
let k101 : plTerm = (`Atom "one" : plTerm)
(* 1 *)
let k102 : plTerm = (plIntTerm 1)
(* one *)
let k103 : plTerm = (`Atom "one" : plTerm)
(* 2 *)
let k104 : plTerm = (plIntTerm 2)
(* two *)
let k105 : plTerm = (`Atom "two" : plTerm)
(* 2 *)
let k106 : plTerm = (plIntTerm 2)
(* two *)
let k107 : plTerm = (`Atom "two" : plTerm)
(* f1 *)
let k108 : plTerm = (`Atom "f1" : plTerm)
(* f1 *)
let k109 : plTerm = (`Atom "f1" : plTerm)
(* g2 *)
let k110 : plTerm = (`Atom "g2" : plTerm)
(* g2 *)
let k111 : plTerm = (`Atom "g2" : plTerm)
(* nil *)
let k112 : plTerm = (`Atom "nil" : plTerm)
(* nil *)
let k113 : plTerm = (`Atom "nil" : plTerm)
(* cons *)
let k114 : plTerm = (`Atom "cons" : plTerm)
(* cons *)
let k115 : plTerm = (`Atom "cons" : plTerm)
let k117 : Z.t = (Z.of_string "2")
let k118 : Z.t = (Z.of_string "1")
(* 1 *)
let k119 : plTerm = (plIntTerm 1)
(* 2 *)
let k120 : plTerm = (plIntTerm 2)
(* 3 *)
let k121 : plTerm = (plIntTerm 3)



(* ==========================================================================
   user:deep/2

   %% clause 0:  deep(f(g(V1),[V1|V0]),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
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

   %% clause 0:  arith2(V1,V0):-V0isV1//2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  arith2(V1,V0):-V0isV1//2. *)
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
  (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k5 in o4 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:app/3

   %% clause 0:  app([],V0,V0).
   %% clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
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
        (let h7 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h7 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:flt/1

   %% clause 0:  flt(1.5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 ctx cc alt

(* clause 0:  flt(1.5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 1.5 *)
  match Jit.match_atomic a0 k8 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 ctx cc alt | Ok ->
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k9 (fun alt -> flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt) alt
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
        (let h10 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h10 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v2) (v0) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:cut_disj/1

   %% clause 0:  cut_disj(V0):-V0=1,!;V0=2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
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
  (let alt = plPushAlt (fun alt -> (if pl_unify v0 k13 ctx alt then cc alt else plFail alt)) alt in (let kk12 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if pl_unify v0 k11 ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt)))


(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Not_int -> None) with
    | Some true -> (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)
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
  (let kk14 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk14 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k15 v1) in let n1 = (BasicArithmetic.num ~me:k15 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k15 n1 (<=) n2 then kk14 alt else plFail alt) in general ()))

(* clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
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
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
  (let kk23 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v9) (v1) (v2) (v4) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk20 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v8) (v2) (v0) (v5) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk16 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v7) (v0) (v1) (v6) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v4) (v5) (v6) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k19) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk16 alt | _ -> flush_wakeups kk16 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = k18 in o17 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk16 alt | _ -> flush_wakeups kk16 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k22) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk20 alt | _ -> flush_wakeups kk20 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k21 in o17 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk20 alt | _ -> flush_wakeups kk20 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k25) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk23 alt | _ -> flush_wakeups kk23 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k24 in o17 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk23 alt | _ -> flush_wakeups kk23 alt) else plFail alt) in general ()))


(* ==========================================================================
   user:max/3

   %% clause 0:  max(V0,V1,V0):-V0>=V1,!.
   %% clause 1:  max(V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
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
  (let kk26 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk26 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k27 v1) in let n1 = (BasicArithmetic.num ~me:k27 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k27 n1 (>=) n2 then kk26 alt else plFail alt) in general ()))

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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v0; k32 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk28 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) k31) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk28 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k30 in let n1 = (BasicArithmetic.num ~me:k29 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k29 n1 (>=) n2 then kk28 alt else plFail alt) in general ()))) alt) alt else plFail alt)


(* ==========================================================================
   user:neg/1

   %% clause 0:  neg(V0):- \+V0=a.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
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
  (let alt35 = alt in let alt = plPushAlt cc alt35 in let cut34 = alt in (let kk37 = (fun _ -> scc_prune alt35; plFail alt35) in (if pl_unify v0 k36 ctx alt then (match !pending_wakeups with [] -> kk37 alt | _ -> flush_wakeups kk37 alt) else plFail alt)))


(* ==========================================================================
   user:nested/2

   %% clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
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
  (let alt38 = alt in let alt = plPushAlt (fun alt -> (if pl_unify v0 k51 ctx alt then cc alt else plFail alt)) alt38 in (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v1; k50 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk46 = (fun _ -> scc_prune alt38; let alt = alt38 in (let alt39 = alt in let alt = plPushAlt (fun alt -> (if pl_unify v0 k45 ctx alt then cc alt else plFail alt)) alt39 in (let kk41 = (fun _ -> scc_prune alt39; let alt = alt39 in (if pl_unify v0 k40 ctx alt then cc alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) k44) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk41 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k43 in let n1 = (BasicArithmetic.num ~me:k42 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k42 n1 (=) n2 then kk41 alt else plFail alt) in general ())))) in (match (try Some (Z.compare (Jit.int_of v1) k49) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk46 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k48 in let n1 = (BasicArithmetic.num ~me:k47 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k47 n1 (>) n2 then kk46 alt else plFail alt) in general ()))) alt) alt else plFail alt))


(* ==========================================================================
   user:str/1

   %% clause 0:  str([a,b,c]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 ctx cc alt
  | #is_CONS -> p11_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  str([a,b,c]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [a,b,c] *)
  match Jit.match_ground a0 k52 with
  | Fail -> plFail alt | Slow -> p11_c0_slow a0 ctx cc alt | Ok ->
  p11_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k53 (fun alt -> flush_wakeups (fun alt -> p11_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:ite/2

   %% clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 (ctx:pl_context) cc alt =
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
  (let alt54 = alt in let alt = plPushAlt (fun alt -> (let alt60 = alt in let alt = plPushAlt (fun alt -> (if pl_unify v0 k66 ctx alt then cc alt else plFail alt)) alt60 in (let kk62 = (fun _ -> scc_prune alt60; let alt = alt60 in (if pl_unify v0 k61 ctx alt then cc alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) k65) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk62 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k64 in let n1 = (BasicArithmetic.num ~me:k63 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k63 n1 (<) n2 then kk62 alt else plFail alt) in general ())))) alt54 in (let kk56 = (fun _ -> scc_prune alt54; let alt = alt54 in (if pl_unify v0 k55 ctx alt then cc alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) k59) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk56 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k58 in let n1 = (BasicArithmetic.num ~me:k57 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k57 n1 (>) n2 then kk56 alt else plFail alt) in general ())))


(* ==========================================================================
   user:fz/2

   %% clause 0:  fz(V1,V0):-freeze(V1,V0=woken).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r68 [| v1; ((pl_callable "=" [| v0; k67 |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:it/2

   %% clause 0:  it(V1,V0):-(V1=a->V0=yes),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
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
  (let alt69 = alt in (let kk72 = (fun _ -> scc_prune alt69; let alt = alt69 in (if pl_unify v0 k70 ctx alt then cc alt else plFail alt)) in (if pl_unify v1 k71 ctx alt then (match !pending_wakeups with [] -> kk72 alt | _ -> flush_wakeups kk72 alt) else plFail alt)))


(* ==========================================================================
   user:occ/2

   %% clause 0:  occ(V0,f(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 (ctx:pl_context) cc alt =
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
    | `Compound1 ("f", x73) ->
        (match Jit.unify_sync v0 x73 with (Fail | Slow) as st -> st | Ok ->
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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r74 [| v1; v0 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:bigint/1

   %% clause 0:  bigint(123456789012345678901234567890).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 ctx cc alt
  | `Int z -> if Z.equal z k77 then p17_c0 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  bigint(123456789012345678901234567890). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 123456789012345678901234567890 *)
  match Jit.match_atomic a0 k75 with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 ctx cc alt | Ok ->
  p17_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k76 (fun alt -> flush_wakeups (fun alt -> p17_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:cmp/2

   %% clause 0:  cmp(V1,V0):-V1<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 (ctx:pl_context) cc alt =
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
  (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k78 v0) in let n1 = (BasicArithmetic.num ~me:k78 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k78 n1 (<) n2 then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:len/2

   %% clause 0:  len([],0).
   %% clause 1:  len([V2|V1],V0):-len(V1,V3),V0isV3+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 (ctx:pl_context) cc alt =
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
  match Jit.match_atomic a1 k79 with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 k80 (fun alt -> flush_wakeups (fun alt -> p19_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  len([V2|V1],V0):-len(V1,V3),V0isV3+1. *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v3) k83) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k82 in o81 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)


(* ==========================================================================
   user:meta/1

   %% clause 0:  meta(V0):-call(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 (ctx:pl_context) cc alt =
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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:pair/2

   %% clause 0:  pair(V0-V1,V1-V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 (ctx:pl_context) cc alt =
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
    | `Pair (x85, x86) ->
        (match Jit.unify_sync v1 x85 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x86 with (Fail | Slow) as st -> st | Ok ->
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

   %% clause 0:  arith(V1,V0):-V0isV1*2+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p22_c0 a0 a1 ctx cc alt

(* clause 0:  arith(V1,V0):-V0isV1*2+1. *)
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
  (match (try Some (Z.add (Z.mul (Jit.int_of v1) k90) k91) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k89 in o88 ~me:Jit.me_is n1 n2) in let n2 = k87 in o81 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:same/2

   %% clause 0:  same(V0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v1) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
let rec p25 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p25_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p25_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "a" -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | "b" -> p25_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | _ -> p25_c8 a0 a1 ctx cc alt)
  | `Int z -> if Z.equal z k118 then p25_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) else if Z.equal z k117 then p25_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) else p25_c8 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 1) -> p25_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | ("g", 2) -> p25_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | _ -> p25_c8 a0 a1 ctx cc alt)
  | _ -> p25_c8 a0 a1 ctx cc alt

(* clause 0:  kind(a,atom_a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: a *)
  match Jit.match_atomic a0 k92 with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: atom_a *)
  match Jit.match_atomic a1 k93 with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 ctx cc alt | Ok ->
  p25_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k94 (fun alt -> Jit.unify a1 k95 (fun alt -> flush_wakeups (fun alt -> p25_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  kind(b,atom_b). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: b *)
  match Jit.match_atomic a0 k96 with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: atom_b *)
  match Jit.match_atomic a1 k97 with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 ctx cc alt | Ok ->
  p25_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k98 (fun alt -> Jit.unify a1 k99 (fun alt -> flush_wakeups (fun alt -> p25_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  kind(1,one). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k100 with
  | Fail -> plFail alt | Slow -> p25_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: one *)
  match Jit.match_atomic a1 k101 with
  | Fail -> plFail alt | Slow -> p25_c2_slow a0 a1 ctx cc alt | Ok ->
  p25_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k102 (fun alt -> Jit.unify a1 k103 (fun alt -> flush_wakeups (fun alt -> p25_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  kind(2,two). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k104 with
  | Fail -> plFail alt | Slow -> p25_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: two *)
  match Jit.match_atomic a1 k105 with
  | Fail -> plFail alt | Slow -> p25_c3_slow a0 a1 ctx cc alt | Ok ->
  p25_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k106 (fun alt -> Jit.unify a1 k107 (fun alt -> flush_wakeups (fun alt -> p25_c3_body ctx cc alt) alt) alt) alt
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
  match Jit.match_atomic a1 k108 with
  | Fail -> plFail alt | Slow -> p25_c4_slow a0 a1 ctx cc alt | Ok ->
  p25_c4_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k109 (fun alt -> flush_wakeups (fun alt -> p25_c4_body v0 ctx cc alt) alt) alt) alt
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
  match Jit.match_atomic a1 k110 with
  | Fail -> plFail alt | Slow -> p25_c5_slow a0 a1 ctx cc alt | Ok ->
  p25_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "g" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k111 (fun alt -> flush_wakeups (fun alt -> p25_c5_body v1 v0 ctx cc alt) alt) alt) alt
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
  match Jit.match_atomic a1 k112 with
  | Fail -> plFail alt | Slow -> p25_c6_slow a0 a1 ctx cc alt | Ok ->
  p25_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 k113 (fun alt -> flush_wakeups (fun alt -> p25_c6_body ctx cc alt) alt) alt) alt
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
  match Jit.match_atomic a1 k114 with
  | Fail -> plFail alt | Slow -> p25_c7_slow a0 a1 ctx cc alt | Ok ->
  p25_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 k115 (fun alt -> flush_wakeups (fun alt -> p25_c7_body v1 v0 ctx cc alt) alt) alt) alt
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
    | `Compound1 ("any", x116) ->
        (match Jit.unify_sync v0 x116 with (Fail | Slow) as st -> st | Ok ->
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
  (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> (if pl_unify v0 k121 ctx alt then cc alt else plFail alt)) alt in (if pl_unify v0 k120 ctx alt then cc alt else plFail alt))) alt in (if pl_unify v0 k119 ctx alt then cc alt else plFail alt))

let () = Jit.register "d2a677e114446377a1b4994dc12153d3" (fun () ->
  let batch = "d2a677e114446377a1b4994dc12153d3" in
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
