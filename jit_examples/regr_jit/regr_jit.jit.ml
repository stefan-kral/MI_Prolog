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
let k22 : plTerm = (`List ((`Atom "a" : plTerm), [(`Atom "b" : plTerm); (`Atom "c" : plTerm)]) : plTerm)
(* [b,c] *)
let k23 : plTerm = (`List ((`Atom "b" : plTerm), [(`Atom "c" : plTerm)]) : plTerm)
let r25 = Jit.find_ref "user" "freeze" 2
(* f(1) *)
let k27 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (1)) : plTerm)) : plTerm)
(* f(2) *)
let k33 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (2)) : plTerm)) : plTerm)
(* g(3) *)
let k39 : plTerm = (`Compound1 ("g", (`Int (Z.of_int (3)) : plTerm)) : plTerm)
(* f(4) *)
let k45 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (4)) : plTerm)) : plTerm)
(* [5] *)
let k49 : plTerm = (`List ((`Int (Z.of_int (5)) : plTerm), []) : plTerm)
(* f(7) *)
let k58 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (7)) : plTerm)) : plTerm)
(* g(8) *)
let k64 : plTerm = (`Compound1 ("g", (`Int (Z.of_int (8)) : plTerm)) : plTerm)
(* f(9) *)
let k70 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (9)) : plTerm)) : plTerm)
let k76 : Z.t = (Z.of_string "123456789012345678901234567890")
(* f(10) *)
let k77 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (10)) : plTerm)) : plTerm)
(* [s] *)
let k81 : plTerm = (`List ((`Atom "s" : plTerm), []) : plTerm)
(* f(12) *)
let k87 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (12)) : plTerm)) : plTerm)
(* f(13) *)
let k93 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (13)) : plTerm)) : plTerm)
(* f(15) *)
let k101 : plTerm = (`Compound1 ("f", (`Int (Z.of_int (15)) : plTerm)) : plTerm)
(* user:ma/4: keys of arguments 2..4 *)
let k107 : Jit.clause_index = Jit.clause_index [|
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_int (Z.of_int (1))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "y"); Some (Jit.FK_int (Z.of_int (2))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_int (Z.of_int (3))); Some (Jit.FK_fun ("g", 1)) |];
  [| None; Some (Jit.FK_int (Z.of_int (4))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "z"); Some (Jit.FK_int (Z.of_int (5))); Some Jit.FK_cons |];
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_float (0x1.8p+2)); Some (Jit.FK_atom "h") |];
  [| Some (Jit.FK_atom "y"); Some (Jit.FK_int (Z.of_int (7))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_int (Z.of_int (8))); Some (Jit.FK_fun ("g", 1)) |];
  [| Some (Jit.FK_atom "w"); Some (Jit.FK_int (Z.of_int (-9))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_int k76); Some (Jit.FK_fun ("f", 1)) |];
  [| Some Jit.FK_nil; Some (Jit.FK_int (Z.of_int (11))); Some Jit.FK_cons |];
  [| Some (Jit.FK_atom "y"); Some (Jit.FK_int (Z.of_int (12))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_int (Z.of_int (13))); Some (Jit.FK_fun ("f", 1)) |];
  [| Some (Jit.FK_atom "any"); Some (Jit.FK_int (Z.of_int (14))); None |];
  [| Some (Jit.FK_atom "x"); Some (Jit.FK_int (Z.of_int (15))); Some (Jit.FK_fun ("f", 1)) |];
|]
let k108 : int array = Jit.iota 15
let r110 = Jit.find_ref "user" "length" 2
let o112 = Jit.op2 "+"
let r113 = Jit.find_ref "user" "call" 1
let o116 = Jit.op2 "*"
(* wk_log(body_a) *)
let k124 : plTerm = (`Compound1 ("wk_log", (`Atom "body_a" : plTerm)) : plTerm)
(* wk_log(body_b) *)
let k125 : plTerm = (`Compound1 ("wk_log", (`Atom "body_b" : plTerm)) : plTerm)
let k129 : Z.t = (Z.of_string "-4611686018427387904")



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
              let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "g" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "g" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v0 = match pl_deref x2 with
          | #is_CONS as c ->
              (let h3 = head_of_CONS c and v0 = tail_of_CONS c in
              ((Jit.unify_sync v1 h3), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v0), v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm); (Ok, v1, v0)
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
  if Jit.unify_b a0 ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt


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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V0 is V1//2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.int_of v1) (Z.of_int (2))) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (2)) : plTerm)) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))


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
   | `V _ as v -> Jit.bind_plain v plNIL; ok5 ()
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
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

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
        (let h7 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h7), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v3), v3)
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
        let v3 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 (Jit.cons v1 v3) alt
  then flush_wakeups (fun alt -> p2_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 (`Float (0x1.8p+0) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let v0 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v2 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p4_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt
  else plFail alt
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
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match Jit.z_le (Jit.int_of v0) (Jit.int_of v1) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)
    | false -> p7_c1 a0 a1 a2 a3 ctx cc alt
    | exception Jit.Not_int -> p7_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 a3 ctx cc alt) alt)))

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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk13 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk13 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v0 v1 then kk13 alt else plFail alt)))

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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p7_c1_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in 
  (* jit: V9 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (Jit.z_sub (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o14 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: tak(V9,V1,V2,V4) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v9) (v1) (v2) (v4) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is V1-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (Jit.z_sub (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o14 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: tak(V8,V2,V0,V5) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v8) (v2) (v0) (v5) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V2-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_sub (Jit.int_of v2) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o14 Jit.me_is v2 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups (fun alt -> p8_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let kk15 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V1 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk15 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v1 then kk15 alt else plFail alt)))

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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups cc alt
  else plFail alt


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
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: member(V0,[1,2,3]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r18 [| v0; k17 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk16 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=2 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Z.of_int (2)) with
 | true -> kk16 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 (`Int (Z.of_int (2)) : plTerm) then kk16 alt else plFail alt)))) alt) alt else plFail alt)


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
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: \+ => sync_not -- semidet: no choicepoint *)
      (if (let tm19 = pl_trail_mark () in let r = (pl_unify v0 (`Atom "a" : plTerm) ctx alt && Jit.wakeups_ok alt) in pl_undo_to tm19; not r) then cc alt else plFail alt)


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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let alt20 = alt in let alt = plPushAlt (fun alt -> (* jit: V0=none => inline_unify *)
      (if pl_unify v0 (`Atom "none" : plTerm) ctx alt then cc alt else plFail alt)) alt20 in (* jit: member(V1,[1,2,3]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r18 [| v1; k17 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk21 = (fun _ -> scc_prune alt20; let alt = alt20 in (* jit: -> => sync_ite(test) -- semidet condition: no choicepoint *)
      (if (match Jit.z_eq (Jit.int_of v1) (Z.of_int (2)) with r -> r | exception Jit.Not_int -> Jit.cmp_leaves k__Arith_EQ_2 (=) v1 (`Int (Z.of_int (2)) : plTerm)) then (* jit: V0=two => inline_unify *)
      (if pl_unify v0 (`Atom "two" : plTerm) ctx alt then cc alt else plFail alt)
      else (* jit: V0=other => inline_unify *)
      (if pl_unify v0 (`Atom "other" : plTerm) ctx alt then cc alt else plFail alt))) in (* jit: V1>1 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v1) (Z.of_int (1)) with
 | true -> kk21 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v1 (`Int (Z.of_int (1)) : plTerm) then kk21 alt else plFail alt)))) alt) alt else plFail alt))


(* ==========================================================================
   user:str/1

   %% clause 0:  str([a,b,c]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let ah = (`Atom "a" : plTerm) and at = k23 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p12_c0_k a0 ah at ctx cc alt)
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
  match Jit.match_ground a0 k22 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [a,b,c] *)
and p12_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p12_c0_slow a0 ctx cc alt in
  (* arg 1, head: a *)
  let[@local] ok24 () =
  (* arg 1, tail: [b,c] *)
  match Jit.match_ground at k23 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "a" || Stdlib.String.equal a "a" then ok24 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a" : plTerm); ok24 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 k22 alt
  then flush_wakeups cc alt
  else plFail alt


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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p13_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p13_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: -> => sync_ite(test) -- semidet condition: no choicepoint *)
      (if (match Jit.z_gt (Jit.int_of v1) (Z.of_int (0)) with r -> r | exception Jit.Not_int -> Jit.cmp_leaves k__Arith_GT_2 (>) v1 (`Int (Z.of_int (0)) : plTerm)) then (* jit: V0=pos => inline_unify *)
      (if pl_unify v0 (`Atom "pos" : plTerm) ctx alt then cc alt else plFail alt)
      else (* jit: -> => sync_ite(test) -- semidet condition: no choicepoint *)
      (if (match Jit.z_lt (Jit.int_of v1) (Z.of_int (0)) with r -> r | exception Jit.Not_int -> Jit.cmp_leaves k__Arith_LT_2 (<) v1 (`Int (Z.of_int (0)) : plTerm)) then (* jit: V0=neg => inline_unify *)
      (if pl_unify v0 (`Atom "neg" : plTerm) ctx alt then cc alt else plFail alt)
      else (* jit: V0=zero => inline_unify *)
      (if pl_unify v0 (`Atom "zero" : plTerm) ctx alt then cc alt else plFail alt)))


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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: freeze(V1,V0=woken) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r25 [| v1; ((pl_callable "=" [| v0; (`Atom "woken" : plTerm) |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p15_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p15_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: -> => sync_ite(trail_mark) -- semidet condition: no choicepoint *)
      (let tm26 = pl_trail_mark () in
   if (pl_unify v1 (`Atom "a" : plTerm) ctx alt && Jit.wakeups_ok alt) then (pl_trail_commit tm26; (* jit: V0=yes => inline_unify *)
      (if pl_unify v0 (`Atom "yes" : plTerm) ctx alt then cc alt else plFail alt))
   else (pl_undo_to tm26; plFail alt))


(* ==========================================================================
   user:ma/4

   %% clause 0:  ma(a1,x,1,f(1)).
   %% clause 1:  ma(a2,y,2,f(2)).
   %% clause 2:  ma(a3,x,3,g(3)).
   %% clause 3:  ma(a4,V0,4,f(4)).
   %% clause 4:  ma(a5,z,5,[5]).
   %% clause 5:  ma(a6,x,6.0,h).
   %% clause 6:  ma(a7,y,7,f(7)).
   %% clause 7:  ma(a8,x,8,g(8)).
   %% clause 8:  ma(a9,w,-9,f(9)).
   %% clause 9:  ma(a10,x,123456789012345678901234567890,f(10)).
   %% clause 10:  ma(a11,[],11,[s]).
   %% clause 11:  ma(a12,y,12,f(12)).
   %% clause 12:  ma(a13,x,13,f(13)).
   %% clause 13:  ma(V0,any,14,V0).
   %% clause 14:  ma(a15,x,15,f(15)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_t2 k108 0 a0 a1 a2 a3 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let cands = Jit.clause_candidates k107 [| pl_deref a1; pl_deref a2; pl_deref a3 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p16_t0 cands 0 v a0 a1 a2 a3 ctx cc alt)
  | #is_var -> (let cands = Jit.clause_candidates k107 [| pl_deref a1; pl_deref a2; pl_deref a3 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p16_t1 cands 0 a0 a1 a2 a3 ctx cc alt)
  | `Atom s -> (match s with "a1" -> p16_c0_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a10" -> p16_c9_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a11" -> p16_c10_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a12" -> p16_c11_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a13" -> p16_c12_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a15" -> p16_c13 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c14_k a0 a1 a2 a3 ctx cc alt) alt) | "a2" -> p16_c1_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a3" -> p16_c2_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a4" -> p16_c3_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a5" -> p16_c4_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a6" -> p16_c5_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a7" -> p16_c6_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a8" -> p16_c7_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | "a9" -> p16_c8_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p16_c13 a0 a1 a2 a3 ctx cc alt)
  | _ -> p16_c13 a0 a1 a2 a3 ctx cc alt
(* long candidate lists: one choicepoint closure of constant size per clause *)
and p16_t0 (cands:int array) i v a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p16_t0 cands (i + 1) v a0 a1 a2 a3 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> (Jit.bind_plain v (`Atom "a1" : plTerm); p16_c0_k a0 a1 a2 a3 ctx cc alt)
  | 1 -> (Jit.bind_plain v (`Atom "a2" : plTerm); p16_c1_k a0 a1 a2 a3 ctx cc alt)
  | 2 -> (Jit.bind_plain v (`Atom "a3" : plTerm); p16_c2_k a0 a1 a2 a3 ctx cc alt)
  | 3 -> (Jit.bind_plain v (`Atom "a4" : plTerm); p16_c3_k a0 a1 a2 a3 ctx cc alt)
  | 4 -> (Jit.bind_plain v (`Atom "a5" : plTerm); p16_c4_k a0 a1 a2 a3 ctx cc alt)
  | 5 -> (Jit.bind_plain v (`Atom "a6" : plTerm); p16_c5_k a0 a1 a2 a3 ctx cc alt)
  | 6 -> (Jit.bind_plain v (`Atom "a7" : plTerm); p16_c6_k a0 a1 a2 a3 ctx cc alt)
  | 7 -> (Jit.bind_plain v (`Atom "a8" : plTerm); p16_c7_k a0 a1 a2 a3 ctx cc alt)
  | 8 -> (Jit.bind_plain v (`Atom "a9" : plTerm); p16_c8_k a0 a1 a2 a3 ctx cc alt)
  | 9 -> (Jit.bind_plain v (`Atom "a10" : plTerm); p16_c9_k a0 a1 a2 a3 ctx cc alt)
  | 10 -> (Jit.bind_plain v (`Atom "a11" : plTerm); p16_c10_k a0 a1 a2 a3 ctx cc alt)
  | 11 -> (Jit.bind_plain v (`Atom "a12" : plTerm); p16_c11_k a0 a1 a2 a3 ctx cc alt)
  | 12 -> (Jit.bind_plain v (`Atom "a13" : plTerm); p16_c12_k a0 a1 a2 a3 ctx cc alt)
  | 13 -> p16_c13 a0 a1 a2 a3 ctx cc alt
  | 14 -> (Jit.bind_plain v (`Atom "a15" : plTerm); p16_c14_k a0 a1 a2 a3 ctx cc alt)
  | _ -> assert false
and p16_t1 (cands:int array) i a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p16_t1 cands (i + 1) a0 a1 a2 a3 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p16_c0 a0 a1 a2 a3 ctx cc alt
  | 1 -> p16_c1 a0 a1 a2 a3 ctx cc alt
  | 2 -> p16_c2 a0 a1 a2 a3 ctx cc alt
  | 3 -> p16_c3 a0 a1 a2 a3 ctx cc alt
  | 4 -> p16_c4 a0 a1 a2 a3 ctx cc alt
  | 5 -> p16_c5 a0 a1 a2 a3 ctx cc alt
  | 6 -> p16_c6 a0 a1 a2 a3 ctx cc alt
  | 7 -> p16_c7 a0 a1 a2 a3 ctx cc alt
  | 8 -> p16_c8 a0 a1 a2 a3 ctx cc alt
  | 9 -> p16_c9 a0 a1 a2 a3 ctx cc alt
  | 10 -> p16_c10 a0 a1 a2 a3 ctx cc alt
  | 11 -> p16_c11 a0 a1 a2 a3 ctx cc alt
  | 12 -> p16_c12 a0 a1 a2 a3 ctx cc alt
  | 13 -> p16_c13 a0 a1 a2 a3 ctx cc alt
  | 14 -> p16_c14 a0 a1 a2 a3 ctx cc alt
  | _ -> assert false
and p16_t2 (cands:int array) i a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p16_t2 cands (i + 1) a0 a1 a2 a3 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p16_c0_slow a0 a1 a2 a3 ctx cc alt
  | 1 -> p16_c1_slow a0 a1 a2 a3 ctx cc alt
  | 2 -> p16_c2_slow a0 a1 a2 a3 ctx cc alt
  | 3 -> p16_c3_slow a0 a1 a2 a3 ctx cc alt
  | 4 -> p16_c4_slow a0 a1 a2 a3 ctx cc alt
  | 5 -> p16_c5_slow a0 a1 a2 a3 ctx cc alt
  | 6 -> p16_c6_slow a0 a1 a2 a3 ctx cc alt
  | 7 -> p16_c7_slow a0 a1 a2 a3 ctx cc alt
  | 8 -> p16_c8_slow a0 a1 a2 a3 ctx cc alt
  | 9 -> p16_c9_slow a0 a1 a2 a3 ctx cc alt
  | 10 -> p16_c10_slow a0 a1 a2 a3 ctx cc alt
  | 11 -> p16_c11_slow a0 a1 a2 a3 ctx cc alt
  | 12 -> p16_c12_slow a0 a1 a2 a3 ctx cc alt
  | 13 -> p16_c13_slow a0 a1 a2 a3 ctx cc alt
  | 14 -> p16_c14_slow a0 a1 a2 a3 ctx cc alt
  | _ -> assert false

(* clause 0:  ma(a1,x,1,f(1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a1 *)
  let[@local] ok30 () =
  (* arg 2: x *)
  let[@local] ok29 () =
  (* arg 3: 1 *)
  let[@local] ok28 () =
  (* arg 4: f(1) *)
  match Jit.match_ground a3 k27 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (1)) then ok28 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok28 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok29 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok29 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a1" || Stdlib.String.equal a "a1" then ok30 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a1" : plTerm); ok30 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a1 *)
and p16_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok32 () =
  (* arg 3: 1 *)
  let[@local] ok31 () =
  (* arg 4: f(1) *)
  match Jit.match_ground a3 k27 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (1)) then ok31 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok31 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok32 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok32 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a1" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a3 k27 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  ma(a2,y,2,f(2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a2 *)
  let[@local] ok36 () =
  (* arg 2: y *)
  let[@local] ok35 () =
  (* arg 3: 2 *)
  let[@local] ok34 () =
  (* arg 4: f(2) *)
  match Jit.match_ground a3 k33 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (2)) then ok34 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); ok34 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "y" || Stdlib.String.equal a "y" then ok35 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "y" : plTerm); ok35 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a2" || Stdlib.String.equal a "a2" then ok36 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a2" : plTerm); ok36 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a2 *)
and p16_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: y *)
  let[@local] ok38 () =
  (* arg 3: 2 *)
  let[@local] ok37 () =
  (* arg 4: f(2) *)
  match Jit.match_ground a3 k33 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (2)) then ok37 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); ok37 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "y" || Stdlib.String.equal a "y" then ok38 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "y" : plTerm); ok38 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a2" : plTerm) alt
     && Jit.unify_b a1 (`Atom "y" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (2)) : plTerm) alt
     && Jit.unify_b a3 k33 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  ma(a3,x,3,g(3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a3 *)
  let[@local] ok42 () =
  (* arg 2: x *)
  let[@local] ok41 () =
  (* arg 3: 3 *)
  let[@local] ok40 () =
  (* arg 4: g(3) *)
  match Jit.match_ground a3 k39 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (3)) then ok40 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3)) : plTerm); ok40 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok41 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok41 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a3" || Stdlib.String.equal a "a3" then ok42 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a3" : plTerm); ok42 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a3 *)
and p16_c2_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok44 () =
  (* arg 3: 3 *)
  let[@local] ok43 () =
  (* arg 4: g(3) *)
  match Jit.match_ground a3 k39 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (3)) then ok43 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3)) : plTerm); ok43 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok44 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok44 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a3" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (3)) : plTerm) alt
     && Jit.unify_b a3 k39 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  ma(a4,V0,4,f(4)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c3_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a4 *)
  let[@local] ok47 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 4 *)
  let[@local] ok46 () =
  (* arg 4: f(4) *)
  match Jit.match_ground a3 k45 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (4)) then ok46 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); ok46 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a4" || Stdlib.String.equal a "a4" then ok47 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a4" : plTerm); ok47 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a4 *)
and p16_c3_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c3_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 4 *)
  let[@local] ok48 () =
  (* arg 4: f(4) *)
  match Jit.match_ground a3 k45 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (4)) then ok48 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); ok48 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Atom "a4" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Int (Z.of_int (4)) : plTerm) alt
     && Jit.unify_b a3 k45 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  ma(a5,z,5,[5]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a5 *)
  let[@local] ok52 () =
  (* arg 2: z *)
  let[@local] ok51 () =
  (* arg 3: 5 *)
  let[@local] ok50 () =
  (* arg 4: [5] *)
  match Jit.match_ground a3 k49 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (5)) then ok50 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (5)) : plTerm); ok50 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "z" || Stdlib.String.equal a "z" then ok51 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "z" : plTerm); ok51 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a5" || Stdlib.String.equal a "a5" then ok52 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a5" : plTerm); ok52 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a5 *)
and p16_c4_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: z *)
  let[@local] ok54 () =
  (* arg 3: 5 *)
  let[@local] ok53 () =
  (* arg 4: [5] *)
  match Jit.match_ground a3 k49 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (5)) then ok53 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (5)) : plTerm); ok53 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "z" || Stdlib.String.equal a "z" then ok54 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "z" : plTerm); ok54 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a5" : plTerm) alt
     && Jit.unify_b a1 (`Atom "z" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (5)) : plTerm) alt
     && Jit.unify_b a3 k49 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  ma(a6,x,6.0,h). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c5_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a6 *)
  let[@local] ok56 () =
  (* arg 2: x *)
  let[@local] ok55 () =
  (* arg 3: 6.0 *)
  match Jit.match_atomic a2 (`Float (0x1.8p+2) : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: h *)
  (match pl_deref a3 with
   | `Atom a -> if a == "h" || Stdlib.String.equal a "h" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "h" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok55 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok55 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a6" || Stdlib.String.equal a "a6" then ok56 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a6" : plTerm); ok56 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a6 *)
and p16_c5_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c5_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok57 () =
  (* arg 3: 6.0 *)
  match Jit.match_atomic a2 (`Float (0x1.8p+2) : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: h *)
  (match pl_deref a3 with
   | `Atom a -> if a == "h" || Stdlib.String.equal a "h" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "h" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok57 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok57 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a6" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Float (0x1.8p+2) : plTerm) alt
     && Jit.unify_b a3 (`Atom "h" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  ma(a7,y,7,f(7)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c6_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a7 *)
  let[@local] ok61 () =
  (* arg 2: y *)
  let[@local] ok60 () =
  (* arg 3: 7 *)
  let[@local] ok59 () =
  (* arg 4: f(7) *)
  match Jit.match_ground a3 k58 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (7)) then ok59 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (7)) : plTerm); ok59 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "y" || Stdlib.String.equal a "y" then ok60 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "y" : plTerm); ok60 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a7" || Stdlib.String.equal a "a7" then ok61 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a7" : plTerm); ok61 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a7 *)
and p16_c6_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c6_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: y *)
  let[@local] ok63 () =
  (* arg 3: 7 *)
  let[@local] ok62 () =
  (* arg 4: f(7) *)
  match Jit.match_ground a3 k58 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (7)) then ok62 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (7)) : plTerm); ok62 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "y" || Stdlib.String.equal a "y" then ok63 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "y" : plTerm); ok63 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a7" : plTerm) alt
     && Jit.unify_b a1 (`Atom "y" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (7)) : plTerm) alt
     && Jit.unify_b a3 k58 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 7:  ma(a8,x,8,g(8)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c7_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a8 *)
  let[@local] ok67 () =
  (* arg 2: x *)
  let[@local] ok66 () =
  (* arg 3: 8 *)
  let[@local] ok65 () =
  (* arg 4: g(8) *)
  match Jit.match_ground a3 k64 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (8)) then ok65 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); ok65 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok66 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok66 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a8" || Stdlib.String.equal a "a8" then ok67 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a8" : plTerm); ok67 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a8 *)
and p16_c7_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c7_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok69 () =
  (* arg 3: 8 *)
  let[@local] ok68 () =
  (* arg 4: g(8) *)
  match Jit.match_ground a3 k64 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (8)) then ok68 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); ok68 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok69 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok69 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a8" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (8)) : plTerm) alt
     && Jit.unify_b a3 k64 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 8:  ma(a9,w,-9,f(9)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c8_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a9 *)
  let[@local] ok73 () =
  (* arg 2: w *)
  let[@local] ok72 () =
  (* arg 3: -9 *)
  let[@local] ok71 () =
  (* arg 4: f(9) *)
  match Jit.match_ground a3 k70 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (-9)) then ok71 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (-9)) : plTerm); ok71 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "w" || Stdlib.String.equal a "w" then ok72 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "w" : plTerm); ok72 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a9" || Stdlib.String.equal a "a9" then ok73 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a9" : plTerm); ok73 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a9 *)
and p16_c8_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c8_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: w *)
  let[@local] ok75 () =
  (* arg 3: -9 *)
  let[@local] ok74 () =
  (* arg 4: f(9) *)
  match Jit.match_ground a3 k70 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (-9)) then ok74 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (-9)) : plTerm); ok74 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "w" || Stdlib.String.equal a "w" then ok75 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "w" : plTerm); ok75 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a9" : plTerm) alt
     && Jit.unify_b a1 (`Atom "w" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (-9)) : plTerm) alt
     && Jit.unify_b a3 k70 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 9:  ma(a10,x,123456789012345678901234567890,f(10)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c9 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c9_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a10 *)
  let[@local] ok79 () =
  (* arg 2: x *)
  let[@local] ok78 () =
  (* arg 3: 123456789012345678901234567890 *)
  match Jit.match_atomic a2 (`Int k76 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: f(10) *)
  match Jit.match_ground a3 k77 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok78 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok78 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a10" || Stdlib.String.equal a "a10" then ok79 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a10" : plTerm); ok79 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a10 *)
and p16_c9_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c9_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok80 () =
  (* arg 3: 123456789012345678901234567890 *)
  match Jit.match_atomic a2 (`Int k76 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: f(10) *)
  match Jit.match_ground a3 k77 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok80 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok80 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a10" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Int k76 : plTerm) alt
     && Jit.unify_b a3 k77 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 10:  ma(a11,[],11,[s]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c10 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c10_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a11 *)
  let[@local] ok84 () =
  (* arg 2: [] *)
  let[@local] ok83 () =
  (* arg 3: 11 *)
  let[@local] ok82 () =
  (* arg 4: [s] *)
  match Jit.match_ground a3 k81 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (11)) then ok82 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (11)) : plTerm); ok82 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Nil _ -> ok83 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok83 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a11" || Stdlib.String.equal a "a11" then ok84 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a11" : plTerm); ok84 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a11 *)
and p16_c10_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c10_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: [] *)
  let[@local] ok86 () =
  (* arg 3: 11 *)
  let[@local] ok85 () =
  (* arg 4: [s] *)
  match Jit.match_ground a3 k81 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (11)) then ok85 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (11)) : plTerm); ok85 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Nil _ -> ok86 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok86 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a11" : plTerm) alt
     && Jit.unify_nil_b a1 alt
     && Jit.unify_b a2 (`Int (Z.of_int (11)) : plTerm) alt
     && Jit.unify_b a3 k81 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 11:  ma(a12,y,12,f(12)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c11 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c11_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a12 *)
  let[@local] ok90 () =
  (* arg 2: y *)
  let[@local] ok89 () =
  (* arg 3: 12 *)
  let[@local] ok88 () =
  (* arg 4: f(12) *)
  match Jit.match_ground a3 k87 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (12)) then ok88 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (12)) : plTerm); ok88 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "y" || Stdlib.String.equal a "y" then ok89 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "y" : plTerm); ok89 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a12" || Stdlib.String.equal a "a12" then ok90 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a12" : plTerm); ok90 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a12 *)
and p16_c11_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c11_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: y *)
  let[@local] ok92 () =
  (* arg 3: 12 *)
  let[@local] ok91 () =
  (* arg 4: f(12) *)
  match Jit.match_ground a3 k87 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (12)) then ok91 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (12)) : plTerm); ok91 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "y" || Stdlib.String.equal a "y" then ok92 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "y" : plTerm); ok92 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a12" : plTerm) alt
     && Jit.unify_b a1 (`Atom "y" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (12)) : plTerm) alt
     && Jit.unify_b a3 k87 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 12:  ma(a13,x,13,f(13)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c12 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c12_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a13 *)
  let[@local] ok96 () =
  (* arg 2: x *)
  let[@local] ok95 () =
  (* arg 3: 13 *)
  let[@local] ok94 () =
  (* arg 4: f(13) *)
  match Jit.match_ground a3 k93 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (13)) then ok94 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (13)) : plTerm); ok94 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok95 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok95 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a13" || Stdlib.String.equal a "a13" then ok96 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a13" : plTerm); ok96 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a13 *)
and p16_c12_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c12_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok98 () =
  (* arg 3: 13 *)
  let[@local] ok97 () =
  (* arg 4: f(13) *)
  match Jit.match_ground a3 k93 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (13)) then ok97 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (13)) : plTerm); ok97 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok98 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok98 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a13" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (13)) : plTerm) alt
     && Jit.unify_b a3 k93 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 13:  ma(V0,any,14,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c13 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c13_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any *)
  let[@local] ok100 () =
  (* arg 3: 14 *)
  let[@local] ok99 () =
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (14)) then ok99 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (14)) : plTerm); ok99 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then ok100 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "any" : plTerm); ok100 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (`Atom "any" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (14)) : plTerm) alt
     && Jit.unify_b a3 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 14:  ma(a15,x,15,f(15)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c14 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c14_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: a15 *)
  let[@local] ok104 () =
  (* arg 2: x *)
  let[@local] ok103 () =
  (* arg 3: 15 *)
  let[@local] ok102 () =
  (* arg 4: f(15) *)
  match Jit.match_ground a3 k101 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (15)) then ok102 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (15)) : plTerm); ok102 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok103 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok103 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a15" || Stdlib.String.equal a "a15" then ok104 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a15" : plTerm); ok104 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a15 *)
and p16_c14_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c14_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: x *)
  let[@local] ok106 () =
  (* arg 3: 15 *)
  let[@local] ok105 () =
  (* arg 4: f(15) *)
  match Jit.match_ground a3 k101 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (15)) then ok105 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (15)) : plTerm); ok105 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "x" || Stdlib.String.equal a "x" then ok106 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "x" : plTerm); ok106 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c14_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a15" : plTerm) alt
     && Jit.unify_b a1 (`Atom "x" : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (15)) : plTerm) alt
     && Jit.unify_b a3 k101 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:occ/2

   %% clause 0:  occ(V0,f(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p17_c0 a0 a1 ctx cc alt

(* clause 0:  occ(V0,f(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: f(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("f", x109) ->
        (Jit.unify_sync v0 x109)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "f" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "f" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "f" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:lst/2

   %% clause 0:  lst(V1,V0):-length(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p18_c0 a0 a1 ctx cc alt

(* clause 0:  lst(V1,V0):-length(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p18_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p18_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: length(V1,V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r110 [| v1; v0 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:bigint/1

   %% clause 0:  bigint(123456789012345678901234567890).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Int k76 : plTerm); p19_c0_k a0 ctx cc alt)
  | #is_var -> p19_c0 a0 ctx cc alt
  | `Int z -> if Z.equal z k76 then p19_c0_k a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  bigint(123456789012345678901234567890). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c0_slow a0 ctx cc alt in
  (* arg 1: 123456789012345678901234567890 *)
  match Jit.match_atomic a0 (`Int k76 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: 123456789012345678901234567890 *)
and p19_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int k76 : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:cmp/2

   %% clause 0:  cmp(V1,V0):-V1<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p20_c0 a0 a1 ctx cc alt

(* clause 0:  cmp(V1,V0):-V1<V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p20_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p20_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V1<V0 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v1) (Jit.int_of v0) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v1 v0 then cc alt else plFail alt))


(* ==========================================================================
   user:len/2

   %% clause 0:  len([],0).
   %% clause 1:  len([V2|V1],V0):-len(V1,V3),V0 is V3+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p21_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p21_c0_k a0 a1 ctx cc alt)
  | #is_var -> p21_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p21_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p21_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p21_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p21_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  len([],0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok111 () =
  (* arg 2: 0 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok111 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok111 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p21_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c0_slow a0 a1 ctx cc alt in
  (* arg 2: 0 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  len([V2|V1],V0):-len(V1,V3),V0 is V3+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c1_slow a0 a1 ctx cc alt in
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
  p21_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p21_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 v1) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p21_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: len(V1,V3) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v1) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0 is V3+1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.int_of v3) (Z.of_int (1))) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o112 Jit.me_is v3 (`Int (Z.of_int (1)) : plTerm)) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:meta/1

   %% clause 0:  meta(V0):-call(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p22_c0 a0 ctx cc alt

(* clause 0:  meta(V0):-call(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p22_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p22_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: call(V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:pair/2

   %% clause 0:  pair(V0-V1,V1-V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("-", 2) -> p23_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pair(V0-V1,V1-V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0-V1 *)
  let st, v0, v1 = match pl_deref a0 with
    | `Pair (v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "-" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1-V0 *)
  let st = match pl_deref a1 with
    | `Pair (x114, x115) ->
        (match Jit.unify_sync v1 x114 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x115)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "-" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "-" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "-" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "-" [| v1; v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:arith/2

   %% clause 0:  arith(V1,V0):-V0 is V1*2+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p24_c0 a0 a1 ctx cc alt

(* clause 0:  arith(V1,V0):-V0 is V1*2+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p24_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p24_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*2+1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.z_mul (Jit.int_of v1) (Z.of_int (2))) (Z.of_int (1))) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o116 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o112 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:same/2

   %% clause 0:  same(V0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p25_c0 a0 a1 ctx cc alt

(* clause 0:  same(V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:nrev/2

   %% clause 0:  nrev([],[]).
   %% clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0).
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

(* clause 0:  nrev([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok117 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok117 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok117 ()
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

(* clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0). *)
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
  let v3 = plFreshVar () in 
  (* jit: nrev(V1,V3) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v1) (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
let rec p27 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c5_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c6_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c7_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p27_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c5 a0 a1 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p27_c7_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p27_c6_k a0 a1 ctx cc alt)) alt)) alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); p27_c3_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p27_c2_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "b" : plTerm); p27_c1_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "a" : plTerm); p27_c0_k a0 a1 ctx cc alt)
  | #is_var -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p27_c6_k a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p27_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p27_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p27_c7_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt))
  | `Atom s -> (match s with "a" -> p27_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) | "b" -> p27_c1_k a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) | _ -> p27_c8 a0 a1 ctx cc alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (1) -> p27_c2_k a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) | (2) -> p27_c3_k a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) | _ -> p27_c8 a0 a1 ctx cc alt)
    else p27_c8 a0 a1 ctx cc alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 1) -> p27_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) | ("g", 2) -> p27_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c8 a0 a1 ctx cc alt) alt) | _ -> p27_c8 a0 a1 ctx cc alt)
  | _ -> p27_c8 a0 a1 ctx cc alt

(* clause 0:  kind(a,atom_a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c0_slow a0 a1 ctx cc alt in
  (* arg 1: a *)
  let[@local] ok118 () =
  (* arg 2: atom_a *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_a" || Stdlib.String.equal a "atom_a" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "atom_a" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "a" || Stdlib.String.equal a "a" then ok118 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a" : plTerm); ok118 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a *)
and p27_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c0_slow a0 a1 ctx cc alt in
  (* arg 2: atom_a *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_a" || Stdlib.String.equal a "atom_a" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "atom_a" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a" : plTerm) alt
     && Jit.unify_b a1 (`Atom "atom_a" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  kind(b,atom_b). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c1_slow a0 a1 ctx cc alt in
  (* arg 1: b *)
  let[@local] ok119 () =
  (* arg 2: atom_b *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_b" || Stdlib.String.equal a "atom_b" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "atom_b" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "b" || Stdlib.String.equal a "b" then ok119 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "b" : plTerm); ok119 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: b *)
and p27_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c1_slow a0 a1 ctx cc alt in
  (* arg 2: atom_b *)
  (match pl_deref a1 with
   | `Atom a -> if a == "atom_b" || Stdlib.String.equal a "atom_b" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "atom_b" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "b" : plTerm) alt
     && Jit.unify_b a1 (`Atom "atom_b" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  kind(1,one). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c2_slow a0 a1 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok120 () =
  (* arg 2: one *)
  (match pl_deref a1 with
   | `Atom a -> if a == "one" || Stdlib.String.equal a "one" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "one" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok120 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok120 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p27_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c2_slow a0 a1 ctx cc alt in
  (* arg 2: one *)
  (match pl_deref a1 with
   | `Atom a -> if a == "one" || Stdlib.String.equal a "one" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "one" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a1 (`Atom "one" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  kind(2,two). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c3_slow a0 a1 ctx cc alt in
  (* arg 1: 2 *)
  let[@local] ok121 () =
  (* arg 2: two *)
  (match pl_deref a1 with
   | `Atom a -> if a == "two" || Stdlib.String.equal a "two" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "two" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then ok121 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); ok121 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p27_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c3_slow a0 a1 ctx cc alt in
  (* arg 2: two *)
  (match pl_deref a1 with
   | `Atom a -> if a == "two" || Stdlib.String.equal a "two" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "two" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (2)) : plTerm) alt
     && Jit.unify_b a1 (`Atom "two" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  kind(f(V0),f1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c4_slow a0 a1 ctx cc alt in
  (* arg 1: f(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("f", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "f" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "f" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: f1 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "f1" || Stdlib.String.equal a "f1" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "f1" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "f" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Atom "f1" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  kind(g(V1,V0),g2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c5_slow a0 a1 ctx cc alt in
  (* arg 1: g(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("g", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "g" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "g" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: g2 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "g2" || Stdlib.String.equal a "g2" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "g2" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "g" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Atom "g2" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  kind([],nil). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c6_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok122 () =
  (* arg 2: nil *)
  (match pl_deref a1 with
   | `Atom a -> if a == "nil" || Stdlib.String.equal a "nil" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "nil" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok122 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok122 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p27_c6_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c6_slow a0 a1 ctx cc alt in
  (* arg 2: nil *)
  (match pl_deref a1 with
   | `Atom a -> if a == "nil" || Stdlib.String.equal a "nil" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "nil" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c6_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 (`Atom "nil" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 7:  kind([V1|V0],cons). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c7_slow a0 a1 ctx cc alt in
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
  (* arg 2: cons *)
  (match pl_deref a1 with
   | `Atom a -> if a == "cons" || Stdlib.String.equal a "cons" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "cons" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [V1|V0] *)
and p27_c7_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p27_c7_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: cons *)
  (match pl_deref a1 with
   | `Atom a -> if a == "cons" || Stdlib.String.equal a "cons" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "cons" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 (`Atom "cons" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 8:  kind(V0,any(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c8_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("any", x123) ->
        (Jit.unify_sync v0 x123)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "any" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "any" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "any" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:wk_q/1

   %% clause 0:  wk_q(a):-assertz(wk_log(body_a)).
   %% clause 1:  wk_q(b):-assertz(wk_log(body_b)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 ctx cc (plPushAlt (fun alt -> p28_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "b" : plTerm); p28_c1_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "a" : plTerm); p28_c0_k a0 ctx cc alt)
  | #is_var -> p28_c0 a0 ctx cc (plPushAlt (fun alt -> p28_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "a" -> p28_c0_k a0 ctx cc alt | "b" -> p28_c1_k a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  wk_q(a):-assertz(wk_log(body_a)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c0_slow a0 ctx cc alt in
  (* arg 1: a *)
  (match pl_deref a0 with
   | `Atom a -> if a == "a" || Stdlib.String.equal a "a" then p28_c0_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "a" : plTerm); p28_c0_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: a *)
and p28_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      p28_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "a" : plTerm) alt
  then flush_wakeups (fun alt -> p28_c0_body ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p28_c0_body (ctx:pl_context) cc alt =
  (* jit: assertz(wk_log(body_a)) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| k124 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  wk_q(b):-assertz(wk_log(body_b)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c1_slow a0 ctx cc alt in
  (* arg 1: b *)
  (match pl_deref a0 with
   | `Atom a -> if a == "b" || Stdlib.String.equal a "b" then p28_c1_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "b" : plTerm); p28_c1_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: b *)
and p28_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      p28_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "b" : plTerm) alt
  then flush_wakeups (fun alt -> p28_c1_body ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p28_c1_body (ctx:pl_context) cc alt =
  (* jit: assertz(wk_log(body_b)) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| k125 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p29_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p29_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p29_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p29_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt) in Jit.bind_plain v (`Int k76 : plTerm); p29_c4_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int k129 : plTerm); p29_c3_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (4611686018427387903)) : plTerm); p29_c2_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (-3)) : plTerm); p29_c1_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p29_c0_k a0 a1 ctx cc alt)
  | #is_var -> p29_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (-4611686018427387904) -> p29_c3_k a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt) | (-3) -> p29_c1_k a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt) | (0) -> p29_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt) | (4611686018427387903) -> p29_c2_k a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt) | _ -> p29_c5 a0 a1 ctx cc alt)
    else if Z.equal z k76 then p29_c4_k a0 a1 ctx cc (plPushAlt (fun alt -> p29_c5 a0 a1 ctx cc alt) alt) else p29_c5 a0 a1 ctx cc alt)
  | _ -> p29_c5 a0 a1 ctx cc alt

(* clause 0:  ik(0,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c0_slow a0 a1 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok126 () =
  (* arg 2: zero *)
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok126 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok126 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p29_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p29_c0_slow a0 a1 ctx cc alt in
  (* arg 2: zero *)
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a1 (`Atom "zero" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  ik(-3,minus3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c1_slow a0 a1 ctx cc alt in
  (* arg 1: -3 *)
  let[@local] ok127 () =
  (* arg 2: minus3 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "minus3" || Stdlib.String.equal a "minus3" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "minus3" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (-3)) then ok127 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (-3)) : plTerm); ok127 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: -3 *)
and p29_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p29_c1_slow a0 a1 ctx cc alt in
  (* arg 2: minus3 *)
  (match pl_deref a1 with
   | `Atom a -> if a == "minus3" || Stdlib.String.equal a "minus3" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "minus3" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c1_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (-3)) : plTerm) alt
     && Jit.unify_b a1 (`Atom "minus3" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  ik(4611686018427387903,max_int). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c2_slow a0 a1 ctx cc alt in
  (* arg 1: 4611686018427387903 *)
  let[@local] ok128 () =
  (* arg 2: max_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "max_int" || Stdlib.String.equal a "max_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "max_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4611686018427387903)) then ok128 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (4611686018427387903)) : plTerm); ok128 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4611686018427387903 *)
and p29_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p29_c2_slow a0 a1 ctx cc alt in
  (* arg 2: max_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "max_int" || Stdlib.String.equal a "max_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "max_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c2_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (4611686018427387903)) : plTerm) alt
     && Jit.unify_b a1 (`Atom "max_int" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  ik(-4611686018427387904,min_int). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c3_slow a0 a1 ctx cc alt in
  (* arg 1: -4611686018427387904 *)
  match Jit.match_atomic a0 (`Int k129 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: min_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "min_int" || Stdlib.String.equal a "min_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "min_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: -4611686018427387904 *)
and p29_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p29_c3_slow a0 a1 ctx cc alt in
  (* arg 2: min_int *)
  (match pl_deref a1 with
   | `Atom a -> if a == "min_int" || Stdlib.String.equal a "min_int" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "min_int" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c3_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int k129 : plTerm) alt
     && Jit.unify_b a1 (`Atom "min_int" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  ik(123456789012345678901234567890,big). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c4_slow a0 a1 ctx cc alt in
  (* arg 1: 123456789012345678901234567890 *)
  match Jit.match_atomic a0 (`Int k76 : plTerm) with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: big *)
  (match pl_deref a1 with
   | `Atom a -> if a == "big" || Stdlib.String.equal a "big" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "big" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 123456789012345678901234567890 *)
and p29_c4_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p29_c4_slow a0 a1 ctx cc alt in
  (* arg 2: big *)
  (match pl_deref a1 with
   | `Atom a -> if a == "big" || Stdlib.String.equal a "big" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "big" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c4_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int k76 : plTerm) alt
     && Jit.unify_b a1 (`Atom "big" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  ik(V0,any(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c5_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("any", x130) ->
        (Jit.unify_sync v0 x130)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "any" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "any" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "any" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:disj/1

   %% clause 0:  disj(V0):-V0=1;V0=2;V0=3.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p30_c0 a0 ctx cc alt

(* clause 0:  disj(V0):-V0=1;V0=2;V0=3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p30_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p30_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p30_c0_body v0 (ctx:pl_context) cc alt =
  (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> (* jit: V0=3 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (3)) : plTerm) ctx alt then cc alt else plFail alt)) alt in (* jit: V0=2 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (2)) : plTerm) ctx alt then cc alt else plFail alt))) alt in (* jit: V0=1 => inline_unify *)
      (if pl_unify v0 (`Int (Z.of_int (1)) : plTerm) ctx alt then cc alt else plFail alt))

let () = Jit.register "41d6e3319985922a4a33b120f2f28375" (fun () ->
  let batch = "41d6e3319985922a4a33b120f2f28375" in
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
  Jit.install batch "user" "ma" 4 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "occ" 2 (fun args ctx cc alt -> p17 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "lst" 2 (fun args ctx cc alt -> p18 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "bigint" 1 (fun args ctx cc alt -> p19 args.(0) ctx cc alt);
  Jit.install batch "user" "cmp" 2 (fun args ctx cc alt -> p20 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "len" 2 (fun args ctx cc alt -> p21 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "meta" 1 (fun args ctx cc alt -> p22 args.(0) ctx cc alt);
  Jit.install batch "user" "pair" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "arith" 2 (fun args ctx cc alt -> p24 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "same" 2 (fun args ctx cc alt -> p25 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "nrev" 2 (fun args ctx cc alt -> p26 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "kind" 2 (fun args ctx cc alt -> p27 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "wk_q" 1 (fun args ctx cc alt -> p28 args.(0) ctx cc alt);
  Jit.install batch "user" "ik" 2 (fun args ctx cc alt -> p29 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "disj" 1 (fun args ctx cc alt -> p30 args.(0) ctx cc alt);
  ())
