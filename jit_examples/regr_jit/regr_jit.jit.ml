[@@@warning "-a"]
open MI_Pl
let m2 = Jit.module_ "user"
let r3 = Jit.find_ref "user" "length" 2
let k4 : plTerm = (plIntTerm_of_z (Z.of_string "123456789012345678901234567890"))
let k5 : plTerm = (plIntTerm_of_z (Z.of_string "123456789012345678901234567890"))
let k6 : Z.t = (Z.of_string "123456789012345678901234567890")
let k12 : plTerm = (plIntTerm (2))
let r13 = Jit.find_ref "user" "is" 2
let r14 = Jit.find_ref "user" "<" 2
let k15 : plTerm = (plIntTerm (0))
let k16 : plTerm = (plIntTerm (0))
let k17 : Z.t = (Z.of_string "1")
let k18 : plTerm = (plIntTerm (1))
let r21 = Jit.find_ref "user" "call" 1
let k30 : plTerm = (`Float (Int64.float_of_bits (4609434218613702656L)) : plTerm)
let k31 : plTerm = (`Float (Int64.float_of_bits (4609434218613702656L)) : plTerm)
let k36 : Z.t = (Z.of_string "2")
let k37 : Z.t = (Z.of_string "1")
let k38 : plTerm = (plIntTerm (2))
let k39 : plTerm = (plIntTerm (1))
let k40 : plTerm = (plIntTerm (1))
let k41 : plTerm = (plIntTerm (2))
let k44 : plTerm = (`Atom "a" : plTerm)
let k45 : plTerm = (`Atom "atom_a" : plTerm)
let k46 : plTerm = (`Atom "a" : plTerm)
let k47 : plTerm = (`Atom "atom_a" : plTerm)
let k48 : plTerm = (`Atom "b" : plTerm)
let k49 : plTerm = (`Atom "atom_b" : plTerm)
let k50 : plTerm = (`Atom "b" : plTerm)
let k51 : plTerm = (`Atom "atom_b" : plTerm)
let k52 : plTerm = (plIntTerm (1))
let k53 : plTerm = (`Atom "one" : plTerm)
let k54 : plTerm = (plIntTerm (1))
let k55 : plTerm = (`Atom "one" : plTerm)
let k56 : plTerm = (plIntTerm (2))
let k57 : plTerm = (`Atom "two" : plTerm)
let k58 : plTerm = (plIntTerm (2))
let k59 : plTerm = (`Atom "two" : plTerm)
let k61 : plTerm = (`Atom "f1" : plTerm)
let k62 : plTerm = (`Atom "f1" : plTerm)
let k65 : plTerm = (`Atom "g2" : plTerm)
let k66 : plTerm = (`Atom "g2" : plTerm)
let k67 : plTerm = (`Atom "nil" : plTerm)
let k68 : plTerm = (`Atom "nil" : plTerm)
let k71 : plTerm = (`Atom "cons" : plTerm)
let k72 : plTerm = (`Atom "cons" : plTerm)
let k74 : Z.t = (Z.of_string "2")
let k75 : Z.t = (Z.of_string "1")
let r77 = Jit.find_ref "user" "=<" 2
let k78 : Z.t = (Z.of_string "1")
let k80 : plTerm = (plIntTerm (1))
let k81 : Z.t = (Z.of_string "1")
let k83 : plTerm = (plIntTerm (1))
let k84 : Z.t = (Z.of_string "1")
let k86 : plTerm = (plIntTerm (1))
let r88 = Jit.find_ref "user" ">=" 2
let k89 : Z.t = (Z.of_string "2")
let k91 : plTerm = (plIntTerm (2))
let k92 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let r93 = Jit.find_ref "user" "member" 2
let k96 : plTerm = (`Atom "a" : plTerm)
let k99 : plTerm = (`Atom "two" : plTerm)
let k100 : Z.t = (Z.of_string "2")
let k102 : plTerm = (plIntTerm (2))
let r103 = Jit.find_ref "user" "=:=" 2
let k104 : plTerm = (`Atom "other" : plTerm)
let k105 : Z.t = (Z.of_string "1")
let k107 : plTerm = (plIntTerm (1))
let r108 = Jit.find_ref "user" ">" 2
let k109 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k110 : plTerm = (`Atom "none" : plTerm)
let k111 : plTerm = (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "c" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k112 : plTerm = (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "c" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k114 : plTerm = (`Atom "pos" : plTerm)
let k115 : Z.t = (Z.of_string "0")
let k117 : plTerm = (plIntTerm (0))
let k119 : plTerm = (`Atom "neg" : plTerm)
let k120 : Z.t = (Z.of_string "0")
let k122 : plTerm = (plIntTerm (0))
let k123 : plTerm = (`Atom "zero" : plTerm)
let k124 : plTerm = (plIntTerm (1))
let k125 : plTerm = (plIntTerm (2))
let k126 : plTerm = (plIntTerm (3))
let k127 : plTerm = (`Atom "woken" : plTerm)
let r128 = Jit.find_ref "user" "freeze" 2
let k130 : plTerm = (`Atom "yes" : plTerm)
let k131 : plTerm = (`Atom "a" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:occ/2

   %% clause 0:  occ(V0,f(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | `Nil _ -> p0_c0 a0 a1 ctx cc alt
  | #is_CONS -> p0_c0 a0 a1 ctx cc alt
  | `Atom s -> p0_c0 a0 a1 ctx cc alt
  | `Int z -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p0_c0 a0 a1 ctx cc alt
  | _ -> p0_c0 a0 a1 ctx cc alt

(* clause 0:  occ(V0,f(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("f", x1) -> let s = (Jit.unify_sync !rv0 x1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "f" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "f" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:lst/2

   %% clause 0:  lst(V1,V0):-length(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 ctx cc alt
  | `Nil _ -> p1_c0 a0 a1 ctx cc alt
  | #is_CONS -> p1_c0 a0 a1 ctx cc alt
  | `Atom s -> p1_c0 a0 a1 ctx cc alt
  | `Int z -> p1_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p1_c0 a0 a1 ctx cc alt
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  lst(V1,V0):-length(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:bigint/1

   %% clause 0:  bigint(123456789012345678901234567890).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k6 then p2_c0 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  bigint(123456789012345678901234567890). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k4; 1 | t -> Jit.atomic_status t k4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k5 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:deep/2

   %% clause 0:  deep(f(g(V1),[V1|V0]),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 2) -> p3_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  deep(f(g(V1),[V1|V0]),V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("f", x7, x8) -> let s = (match pl_deref x7 with
  | `Compound1 ("g", x9) -> let s = (rv1 := x9; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "g" 1) in if s <> 1 then s else let s = (match pl_deref x8 with
  | #is_CONS as c -> let h10 = head_of_CONS c and t11 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h10) in if s <> 1 then s else (rv0 := t11; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| ((pl_callable "g" [| !rv1 |]) :> plTerm); (Jit.cons !rv1 !rv0) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "f" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:arith2/2

   %% clause 0:  arith2(V1,V0):-V0isV1//2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc alt
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c0 a0 a1 ctx cc alt
  | `Atom s -> p4_c0 a0 a1 ctx cc alt
  | `Int z -> p4_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p4_c0 a0 a1 ctx cc alt
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  arith2(V1,V0):-V0isV1//2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    !r13 [| v0; ((pl_callable "//" [| v1; k12 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> !r13 [| v0; ((pl_callable "//" [| v1; k12 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt) alt) alt

(* ==========================================================================
   user:cmp/2

   %% clause 0:  cmp(V1,V0):-V1<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 ctx cc alt
  | `Nil _ -> p5_c0 a0 a1 ctx cc alt
  | #is_CONS -> p5_c0 a0 a1 ctx cc alt
  | `Atom s -> p5_c0 a0 a1 ctx cc alt
  | `Int z -> p5_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p5_c0 a0 a1 ctx cc alt
  | _ -> p5_c0 a0 a1 ctx cc alt

(* clause 0:  cmp(V1,V0):-V1<V0. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r14 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r14 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt

(* ==========================================================================
   user:len/2

   %% clause 0:  len([],0).
   %% clause 1:  len([V2|V1],V0):-len(V1,V3),V0isV3+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 a1 ctx cc alt
  | #is_CONS -> p6_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  len([],0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k15; 1 | t -> Jit.atomic_status t k15) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 k16 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  len([V2|V1],V0):-len(V1,V3),V0isV3+1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h19 = head_of_CONS c and t20 = tail_of_CONS c in
                     let s = (rv2 := h19; 1) in if s <> 1 then s else (rv1 := t20; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v3) k17) with Jit.Slow -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r13 [| v0; ((pl_callable "+" [| v3; k18 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v3) k17) with Jit.Slow -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r13 [| v0; ((pl_callable "+" [| v3; k18 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:meta/1

   %% clause 0:  meta(V0):-call(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc alt
  | `Nil _ -> p7_c0 a0 ctx cc alt
  | #is_CONS -> p7_c0 a0 ctx cc alt
  | `Atom s -> p7_c0 a0 ctx cc alt
  | `Int z -> p7_c0 a0 ctx cc alt
  | #is_compound as c -> p7_c0 a0 ctx cc alt
  | _ -> p7_c0 a0 ctx cc alt

(* clause 0:  meta(V0):-call(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

(* ==========================================================================
   user:pair/2

   %% clause 0:  pair(V0-V1,V1-V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("-", 2) -> p8_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pair(V0-V1,V1-V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Pair (x22, x23) -> let s = (rv0 := x22; 1) in if s <> 1 then s else let s = (rv1 := x23; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Pair (x24, x25) -> let s = (Jit.unify_sync !rv1 x24) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x25) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 ((pl_callable "-" [| v0; v1 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:app/3

   %% clause 0:  app([],V0,V0).
   %% clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p9_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p9_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  app([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h26 = head_of_CONS c and t27 = tail_of_CONS c in
                     let s = (rv1 := h26; 1) in if s <> 1 then s else (rv0 := t27; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h28 = head_of_CONS c and t29 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h28) in if s <> 1 then s else (rv3 := t29; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p9_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:flt/1

   %% clause 0:  flt(1.5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 ctx cc alt
  | `Nil _ -> p10_c0 a0 ctx cc alt
  | #is_CONS -> p10_c0 a0 ctx cc alt
  | `Atom s -> p10_c0 a0 ctx cc alt
  | `Int z -> p10_c0 a0 ctx cc alt
  | #is_compound as c -> p10_c0 a0 ctx cc alt
  | _ -> p10_c0 a0 ctx cc alt

(* clause 0:  flt(1.5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k30; 1 | t -> Jit.atomic_status t k30) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k31 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:first/2

   %% clause 0:  first(V1,[V1|V0]):-!.
   %% clause 1:  first(V2,[V1|V0]):-first(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | `Int z -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | _ -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  first(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h32 = head_of_CONS c and t33 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h32) in if s <> 1 then s else (rv0 := t33; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 1:  first(V2,[V1|V0]):-first(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv2 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h34 = head_of_CONS c and t35 = tail_of_CONS c in
                     let s = (rv1 := h34; 1) in if s <> 1 then s else (rv0 := t35; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p11_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v2 (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:arith/2

   %% clause 0:  arith(V1,V0):-V0isV1*2+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 ctx cc alt
  | `Nil _ -> p12_c0 a0 a1 ctx cc alt
  | #is_CONS -> p12_c0 a0 a1 ctx cc alt
  | `Atom s -> p12_c0 a0 a1 ctx cc alt
  | `Int z -> p12_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p12_c0 a0 a1 ctx cc alt
  | _ -> p12_c0 a0 a1 ctx cc alt

(* clause 0:  arith(V1,V0):-V0isV1*2+1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (match (try Some (Z.add (Z.mul (Jit.int_of v1) k36) k37) with Jit.Slow -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r13 [| v0; ((pl_callable "+" [| ((pl_callable "*" [| v1; k38 |]) :> plTerm); k39 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.add (Z.mul (Jit.int_of v1) k36) k37) with Jit.Slow -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r13 [| v0; ((pl_callable "+" [| ((pl_callable "*" [| v1; k38 |]) :> plTerm); k39 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt

(* ==========================================================================
   user:cut_disj/1

   %% clause 0:  cut_disj(V0):-V0=1,!;V0=2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 ctx cc alt
  | `Nil _ -> p13_c0 a0 ctx cc alt
  | #is_CONS -> p13_c0 a0 ctx cc alt
  | `Atom s -> p13_c0 a0 ctx cc alt
  | `Int z -> p13_c0 a0 ctx cc alt
  | #is_compound as c -> p13_c0 a0 ctx cc alt
  | _ -> p13_c0 a0 ctx cc alt

(* clause 0:  cut_disj(V0):-V0=1,!;V0=2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let alt = plPushAlt (fun alt -> plUnify v0 k41 cc alt) alt in plUnify v0 k40 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (let alt = plPushAlt (fun alt -> plUnify v0 k41 cc alt) alt in plUnify v0 k40 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt)) alt) alt

(* ==========================================================================
   user:same/2

   %% clause 0:  same(V0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 ctx cc alt
  | `Nil _ -> p14_c0 a0 a1 ctx cc alt
  | #is_CONS -> p14_c0 a0 a1 ctx cc alt
  | `Atom s -> p14_c0 a0 a1 ctx cc alt
  | `Int z -> p14_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p14_c0 a0 a1 ctx cc alt
  | _ -> p14_c0 a0 a1 ctx cc alt

(* clause 0:  same(V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p14_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:nrev/2

   %% clause 0:  nrev([],[]).
   %% clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p15_c0 a0 a1 ctx cc alt
  | #is_CONS -> p15_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  nrev([],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p15_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h42 = head_of_CONS c and t43 = tail_of_CONS c in
                     let s = (rv2 := h42; 1) in if s <> 1 then s else (rv1 := t43; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) ((Jit.cons v2 Jit.dummy)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p15_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) ((Jit.cons v2 Jit.dummy)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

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
and p16 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p16_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p16_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "a" -> p16_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt) | "b" -> p16_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt) | _ -> p16_c8 a0 a1 ctx cc alt)
  | `Int z -> if Z.equal z k75 then p16_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt) else if Z.equal z k74 then p16_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt) else p16_c8 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 1) -> p16_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt) | ("g", 2) -> p16_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 ctx cc alt) alt) | _ -> p16_c8 a0 a1 ctx cc alt)
  | _ -> p16_c8 a0 a1 ctx cc alt

(* clause 0:  kind(a,atom_a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k44; 1 | t -> Jit.atomic_status t k44) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k45; 1 | t -> Jit.atomic_status t k45) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p16_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 k46 (fun alt -> plUnify a1 k47 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  kind(b,atom_b). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k48; 1 | t -> Jit.atomic_status t k48) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k49; 1 | t -> Jit.atomic_status t k49) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p16_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 k50 (fun alt -> plUnify a1 k51 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 2:  kind(1,one). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k52; 1 | t -> Jit.atomic_status t k52) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k53; 1 | t -> Jit.atomic_status t k53) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p16_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 k54 (fun alt -> plUnify a1 k55 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 3:  kind(2,two). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k56; 1 | t -> Jit.atomic_status t k56) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k57; 1 | t -> Jit.atomic_status t k57) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p16_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 k58 (fun alt -> plUnify a1 k59 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 4:  kind(f(V0),f1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c4_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("f", x60) -> let s = (rv0 := x60; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "f" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k61; 1 | t -> Jit.atomic_status t k61) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p16_c4_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 k62 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 5:  kind(g(V1,V0),g2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c5_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("g", x63, x64) -> let s = (rv1 := x63; 1) in if s <> 1 then s else let s = (rv0 := x64; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "g" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k65; 1 | t -> Jit.atomic_status t k65) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p16_c5_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "g" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 k66 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 6:  kind([],nil). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c6_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k67; 1 | t -> Jit.atomic_status t k67) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p16_c6_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 k68 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 7:  kind([V1|V0],cons). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c7_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h69 = head_of_CONS c and t70 = tail_of_CONS c in
                     let s = (rv1 := h69; 1) in if s <> 1 then s else (rv0 := t70; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k71; 1 | t -> Jit.atomic_status t k71) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p16_c7_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 k72 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 8:  kind(V0,any(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c8_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("any", x73) -> let s = (Jit.unify_sync !rv0 x73) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "any" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "any" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p16_c8_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 ((pl_callable "any" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p17_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (let kk76 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 v3 cc alt), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk76 alt else plFail alt
 | None -> !r77 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk76 alt) alt)) end
  else if st = 0 then plFail alt
  else p17_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk76 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 v3 cc alt), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk76 alt else plFail alt
 | None -> !r77 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk76 alt) alt))) alt) alt) alt) alt) alt

(* clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
    (let kk85 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v9) (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk82 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v8) (v2) (v0) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk79 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v7) (v0) (v1) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v4) (v5) (v6) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k78) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk79 alt) alt
 | None -> !r13 [| v7; ((pl_callable "-" [| v2; k80 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk79 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k81) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk82 alt) alt
 | None -> !r13 [| v8; ((pl_callable "-" [| v1; k83 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk82 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k84) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk85 alt) alt
 | None -> !r13 [| v9; ((pl_callable "-" [| v0; k86 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk85 alt) alt)) end
  else if st = 0 then plFail alt
  else p17_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk85 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v9) (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk82 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v8) (v2) (v0) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk79 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v7) (v0) (v1) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v4) (v5) (v6) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k78) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk79 alt) alt
 | None -> !r13 [| v7; ((pl_callable "-" [| v2; k80 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk79 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k81) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk82 alt) alt
 | None -> !r13 [| v8; ((pl_callable "-" [| v1; k83 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk82 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k84) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk85 alt) alt
 | None -> !r13 [| v9; ((pl_callable "-" [| v0; k86 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk85 alt) alt))) alt) alt) alt) alt) alt

(* ==========================================================================
   user:max/3

   %% clause 0:  max(V0,V1,V0):-V0>=V1,!.
   %% clause 1:  max(V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  max(V0,V1,V0):-V0>=V1,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let kk87 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk87 alt else plFail alt
 | None -> !r88 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk87 alt) alt)) end
  else if st = 0 then plFail alt
  else p18_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let kk87 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk87 alt else plFail alt
 | None -> !r88 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk87 alt) alt))) alt) alt) alt) alt

(* clause 1:  max(V0,V1,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p18_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:cut_in_body/1

   %% clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 ctx cc alt
  | `Nil _ -> p19_c0 a0 ctx cc alt
  | #is_CONS -> p19_c0 a0 ctx cc alt
  | `Atom s -> p19_c0 a0 ctx cc alt
  | `Int z -> p19_c0 a0 ctx cc alt
  | #is_compound as c -> p19_c0 a0 ctx cc alt
  | _ -> p19_c0 a0 ctx cc alt

(* clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r93 [| v0; k92 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk90 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) k89) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk90 alt else plFail alt
 | None -> !r88 [| v0; k91 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk90 alt) alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p19_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r93 [| v0; k92 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk90 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) k89) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk90 alt else plFail alt
 | None -> !r88 [| v0; k91 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk90 alt) alt))) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:neg/1

   %% clause 0:  neg(V0):- \+V0=a.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p20 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 ctx cc alt
  | `Nil _ -> p20_c0 a0 ctx cc alt
  | #is_CONS -> p20_c0 a0 ctx cc alt
  | `Atom s -> p20_c0 a0 ctx cc alt
  | `Int z -> p20_c0 a0 ctx cc alt
  | #is_compound as c -> p20_c0 a0 ctx cc alt
  | _ -> p20_c0 a0 ctx cc alt

(* clause 0:  neg(V0):- \+V0=a. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let alt95 = alt in let alt = plPushAlt cc alt95 in let cut94 = alt in plUnify v0 k96 (fun alt -> flush_wakeups (fun _ -> scc_prune alt95; plFail alt95) alt) alt) end
  else if st = 0 then plFail alt
  else p20_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (let alt95 = alt in let alt = plPushAlt cc alt95 in let cut94 = alt in plUnify v0 k96 (fun alt -> flush_wakeups (fun _ -> scc_prune alt95; plFail alt95) alt) alt)) alt) alt

(* ==========================================================================
   user:nested/2

   %% clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 ctx cc alt
  | `Nil _ -> p21_c0 a0 a1 ctx cc alt
  | #is_CONS -> p21_c0 a0 a1 ctx cc alt
  | `Atom s -> p21_c0 a0 a1 ctx cc alt
  | `Int z -> p21_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p21_c0 a0 a1 ctx cc alt
  | _ -> p21_c0 a0 a1 ctx cc alt

(* clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (let alt97 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k110 cc alt) alt97 in (if not !limits_active || limits_check (ctx.depth + 1) then !r93 [| v1; k109 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk106 = (fun _ -> scc_prune alt97; let alt = alt97 in (let alt98 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k104 cc alt) alt98 in (let kk101 = (fun _ -> scc_prune alt98; let alt = alt98 in plUnify v0 k99 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k100) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk101 alt else plFail alt
 | None -> !r103 [| v1; k102 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk101 alt) alt)))) in (match (try Some (Z.compare (Jit.int_of v1) k105) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk106 alt else plFail alt
 | None -> !r108 [| v1; k107 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk106 alt) alt))) alt) alt else plFail alt)) end
  else if st = 0 then plFail alt
  else p21_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let alt97 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k110 cc alt) alt97 in (if not !limits_active || limits_check (ctx.depth + 1) then !r93 [| v1; k109 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk106 = (fun _ -> scc_prune alt97; let alt = alt97 in (let alt98 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k104 cc alt) alt98 in (let kk101 = (fun _ -> scc_prune alt98; let alt = alt98 in plUnify v0 k99 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k100) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk101 alt else plFail alt
 | None -> !r103 [| v1; k102 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk101 alt) alt)))) in (match (try Some (Z.compare (Jit.int_of v1) k105) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk106 alt else plFail alt
 | None -> !r108 [| v1; k107 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk106 alt) alt))) alt) alt else plFail alt))) alt) alt) alt

(* ==========================================================================
   user:str/1

   %% clause 0:  str([a,b,c]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p22 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p22_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  str([a,b,c]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k111; 1 | t -> Jit.unify_sync t k111) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p22_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k112 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:ite/2

   %% clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc alt
  | `Nil _ -> p23_c0 a0 a1 ctx cc alt
  | #is_CONS -> p23_c0 a0 a1 ctx cc alt
  | `Atom s -> p23_c0 a0 a1 ctx cc alt
  | `Int z -> p23_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p23_c0 a0 a1 ctx cc alt
  | _ -> p23_c0 a0 a1 ctx cc alt

(* clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (let alt113 = alt in let alt = plPushAlt (fun alt -> (let alt118 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k123 cc alt) alt118 in (let kk121 = (fun _ -> scc_prune alt118; let alt = alt118 in plUnify v0 k119 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k120) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk121 alt else plFail alt
 | None -> !r14 [| v1; k122 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt)))) alt113 in (let kk116 = (fun _ -> scc_prune alt113; let alt = alt113 in plUnify v0 k114 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k115) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk116 alt else plFail alt
 | None -> !r108 [| v1; k117 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk116 alt) alt))) end
  else if st = 0 then plFail alt
  else p23_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let alt113 = alt in let alt = plPushAlt (fun alt -> (let alt118 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k123 cc alt) alt118 in (let kk121 = (fun _ -> scc_prune alt118; let alt = alt118 in plUnify v0 k119 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k120) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk121 alt else plFail alt
 | None -> !r14 [| v1; k122 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt)))) alt113 in (let kk116 = (fun _ -> scc_prune alt113; let alt = alt113 in plUnify v0 k114 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k115) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk116 alt else plFail alt
 | None -> !r108 [| v1; k117 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk116 alt) alt)))) alt) alt) alt

(* ==========================================================================
   user:disj/1

   %% clause 0:  disj(V0):-V0=1;V0=2;V0=3.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 ctx cc alt
  | `Nil _ -> p24_c0 a0 ctx cc alt
  | #is_CONS -> p24_c0 a0 ctx cc alt
  | `Atom s -> p24_c0 a0 ctx cc alt
  | `Int z -> p24_c0 a0 ctx cc alt
  | #is_compound as c -> p24_c0 a0 ctx cc alt
  | _ -> p24_c0 a0 ctx cc alt

(* clause 0:  disj(V0):-V0=1;V0=2;V0=3. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> plUnify v0 k126 cc alt) alt in plUnify v0 k125 cc alt)) alt in plUnify v0 k124 cc alt) end
  else if st = 0 then plFail alt
  else p24_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> plUnify v0 k126 cc alt) alt in plUnify v0 k125 cc alt)) alt in plUnify v0 k124 cc alt)) alt) alt

(* ==========================================================================
   user:fz/2

   %% clause 0:  fz(V1,V0):-freeze(V1,V0=woken).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p25 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 ctx cc alt
  | `Nil _ -> p25_c0 a0 a1 ctx cc alt
  | #is_CONS -> p25_c0 a0 a1 ctx cc alt
  | `Atom s -> p25_c0 a0 a1 ctx cc alt
  | `Int z -> p25_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p25_c0 a0 a1 ctx cc alt
  | _ -> p25_c0 a0 a1 ctx cc alt

(* clause 0:  fz(V1,V0):-freeze(V1,V0=woken). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r128 [| v1; ((pl_callable "=" [| v0; k127 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p25_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r128 [| v1; ((pl_callable "=" [| v0; k127 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:it/2

   %% clause 0:  it(V1,V0):-(V1=a->V0=yes),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p26 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p26_c0 a0 a1 ctx cc alt
  | `Nil _ -> p26_c0 a0 a1 ctx cc alt
  | #is_CONS -> p26_c0 a0 a1 ctx cc alt
  | `Atom s -> p26_c0 a0 a1 ctx cc alt
  | `Int z -> p26_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p26_c0 a0 a1 ctx cc alt
  | _ -> p26_c0 a0 a1 ctx cc alt

(* clause 0:  it(V1,V0):-(V1=a->V0=yes),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (let alt129 = alt in plUnify v1 k131 (fun alt -> flush_wakeups (fun _ -> scc_prune alt129; let alt = alt129 in plUnify v0 k130 cc alt) alt) alt) end
  else if st = 0 then plFail alt
  else p26_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let alt129 = alt in plUnify v1 k131 (fun alt -> flush_wakeups (fun _ -> scc_prune alt129; let alt = alt129 in plUnify v0 k130 cc alt) alt) alt)) alt) alt) alt

let () = Jit.register "1ffc8a04c67e5dcace40927c8444c6be" (fun () ->
  Jit.install "user" "occ" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "lst" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "bigint" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install "user" "deep" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "arith2" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "cmp" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "len" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "meta" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install "user" "pair" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "app" 3 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "flt" 1 (fun args ctx cc alt -> p10 args.(0) ctx cc alt);
  Jit.install "user" "first" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "arith" 2 (fun args ctx cc alt -> p12 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "cut_disj" 1 (fun args ctx cc alt -> p13 args.(0) ctx cc alt);
  Jit.install "user" "same" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "nrev" 2 (fun args ctx cc alt -> p15 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "kind" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "tak" 4 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "max" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "cut_in_body" 1 (fun args ctx cc alt -> p19 args.(0) ctx cc alt);
  Jit.install "user" "neg" 1 (fun args ctx cc alt -> p20 args.(0) ctx cc alt);
  Jit.install "user" "nested" 2 (fun args ctx cc alt -> p21 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "str" 1 (fun args ctx cc alt -> p22 args.(0) ctx cc alt);
  Jit.install "user" "ite" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "disj" 1 (fun args ctx cc alt -> p24 args.(0) ctx cc alt);
  Jit.install "user" "fz" 2 (fun args ctx cc alt -> p25 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "it" 2 (fun args ctx cc alt -> p26 args.(0) args.(1) ctx cc alt);
  ())
