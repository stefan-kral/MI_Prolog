[@@@warning "-a"]
open MI_Pl
let k6 : plTerm = (plIntTerm (2))
let m7 = Jit.module_ "user"
let r8 = Jit.find_ref "user" "is" 2
let k13 : plTerm = (`Float (Int64.float_of_bits (4609434218613702656L)) : plTerm)
let k14 : plTerm = (`Float (Int64.float_of_bits (4609434218613702656L)) : plTerm)
let k19 : plTerm = (plIntTerm (1))
let k20 : plTerm = (plIntTerm (2))
let r22 = Jit.find_ref "user" "=<" 2
let k23 : Z.t = (Z.of_string "1")
let k25 : plTerm = (plIntTerm (1))
let k26 : Z.t = (Z.of_string "1")
let k28 : plTerm = (plIntTerm (1))
let k29 : Z.t = (Z.of_string "1")
let k31 : plTerm = (plIntTerm (1))
let r33 = Jit.find_ref "user" ">=" 2
let k34 : Z.t = (Z.of_string "2")
let k36 : plTerm = (plIntTerm (2))
let k37 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let r38 = Jit.find_ref "user" "member" 2
let k41 : plTerm = (`Atom "a" : plTerm)
let k44 : plTerm = (`Atom "two" : plTerm)
let k45 : Z.t = (Z.of_string "2")
let k47 : plTerm = (plIntTerm (2))
let r48 = Jit.find_ref "user" "=:=" 2
let k49 : plTerm = (`Atom "other" : plTerm)
let k50 : Z.t = (Z.of_string "1")
let k52 : plTerm = (plIntTerm (1))
let r53 = Jit.find_ref "user" ">" 2
let k54 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k55 : plTerm = (`Atom "none" : plTerm)
let k56 : plTerm = (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "c" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k57 : plTerm = (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "c" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k59 : plTerm = (`Atom "pos" : plTerm)
let k60 : Z.t = (Z.of_string "0")
let k62 : plTerm = (plIntTerm (0))
let k64 : plTerm = (`Atom "neg" : plTerm)
let k65 : Z.t = (Z.of_string "0")
let k67 : plTerm = (plIntTerm (0))
let r68 = Jit.find_ref "user" "<" 2
let k69 : plTerm = (`Atom "zero" : plTerm)
let k70 : plTerm = (`Atom "woken" : plTerm)
let r71 = Jit.find_ref "user" "freeze" 2
let k73 : plTerm = (`Atom "yes" : plTerm)
let k74 : plTerm = (`Atom "a" : plTerm)
let r76 = Jit.find_ref "user" "length" 2
let k77 : plTerm = (plIntTerm_of_z (Z.of_string "123456789012345678901234567890"))
let k78 : plTerm = (plIntTerm_of_z (Z.of_string "123456789012345678901234567890"))
let k79 : Z.t = (Z.of_string "123456789012345678901234567890")
let k80 : plTerm = (plIntTerm (0))
let k81 : plTerm = (plIntTerm (0))
let k82 : Z.t = (Z.of_string "1")
let k83 : plTerm = (plIntTerm (1))
let r86 = Jit.find_ref "user" "call" 1
let k91 : Z.t = (Z.of_string "2")
let k92 : Z.t = (Z.of_string "1")
let k93 : plTerm = (plIntTerm (2))
let k94 : plTerm = (plIntTerm (1))
let k97 : plTerm = (`Atom "a" : plTerm)
let k98 : plTerm = (`Atom "atom_a" : plTerm)
let k99 : plTerm = (`Atom "a" : plTerm)
let k100 : plTerm = (`Atom "atom_a" : plTerm)
let k101 : plTerm = (`Atom "b" : plTerm)
let k102 : plTerm = (`Atom "atom_b" : plTerm)
let k103 : plTerm = (`Atom "b" : plTerm)
let k104 : plTerm = (`Atom "atom_b" : plTerm)
let k105 : plTerm = (plIntTerm (1))
let k106 : plTerm = (`Atom "one" : plTerm)
let k107 : plTerm = (plIntTerm (1))
let k108 : plTerm = (`Atom "one" : plTerm)
let k109 : plTerm = (plIntTerm (2))
let k110 : plTerm = (`Atom "two" : plTerm)
let k111 : plTerm = (plIntTerm (2))
let k112 : plTerm = (`Atom "two" : plTerm)
let k114 : plTerm = (`Atom "f1" : plTerm)
let k115 : plTerm = (`Atom "f1" : plTerm)
let k118 : plTerm = (`Atom "g2" : plTerm)
let k119 : plTerm = (`Atom "g2" : plTerm)
let k120 : plTerm = (`Atom "nil" : plTerm)
let k121 : plTerm = (`Atom "nil" : plTerm)
let k124 : plTerm = (`Atom "cons" : plTerm)
let k125 : plTerm = (`Atom "cons" : plTerm)
let k127 : Z.t = (Z.of_string "2")
let k128 : Z.t = (Z.of_string "1")
let k129 : plTerm = (plIntTerm (1))
let k130 : plTerm = (plIntTerm (2))
let k131 : plTerm = (plIntTerm (3))


let rec jit_group0 () = ()

(* ==========================================================================
   user:deep/2

   %% clause 0:  deep(f(g(V1),[V1|V0]),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 2) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  deep(f(g(V1),[V1|V0]),V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("f", x1, x2) -> let s = (match pl_deref x1 with
  | `Compound1 ("g", x3) -> let s = (rv1 := x3; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "g" 1) in if s <> 1 then s else let s = (match pl_deref x2 with
  | #is_CONS as c -> let h4 = head_of_CONS c and t5 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h4) in if s <> 1 then s else (rv0 := t5; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| ((pl_callable "g" [| !rv1 |]) :> plTerm); (Jit.cons !rv1 !rv0) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "f" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p0_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "f" [| ((pl_callable "g" [| v1 |]) :> plTerm); (Jit.cons v1 v0) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group1 () = ()

(* ==========================================================================
   user:arith2/2

   %% clause 0:  arith2(V1,V0):-V0isV1//2.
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

(* clause 0:  arith2(V1,V0):-V0isV1//2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p1_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  !r8 [| v0; ((pl_callable "//" [| v1; k6 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt

let rec jit_group2 () = ()

(* ==========================================================================
   user:app/3

   %% clause 0:  app([],V0,V0).
   %% clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p2_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  app([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p2_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  app([V1|V0],V2,[V1|V3]):-app(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h9 = head_of_CONS c and t10 = tail_of_CONS c in
                     let s = (rv1 := h9; 1) in if s <> 1 then s else (rv0 := t10; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h11 = head_of_CONS c and t12 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h11) in if s <> 1 then s else (rv3 := t12; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    p2_c1_body v1 v0 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group3 () = ()

(* ==========================================================================
   user:flt/1

   %% clause 0:  flt(1.5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 ctx cc alt
  | `Nil _ -> p3_c0 a0 ctx cc alt
  | #is_CONS -> p3_c0 a0 ctx cc alt
  | `Atom s -> p3_c0 a0 ctx cc alt
  | `Int z -> p3_c0 a0 ctx cc alt
  | #is_compound as c -> p3_c0 a0 ctx cc alt
  | _ -> p3_c0 a0 ctx cc alt

(* clause 0:  flt(1.5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k13; 1 | t -> Jit.atomic_status t k13) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p3_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k14 (fun alt -> flush_wakeups (fun alt -> p3_c0_body  ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group4 () = ()

(* ==========================================================================
   user:first/2

   %% clause 0:  first(V1,[V1|V0]):-!.
   %% clause 1:  first(V2,[V1|V0]):-first(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Int z -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | _ -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  first(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h15 = head_of_CONS c and t16 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h15) in if s <> 1 then s else (rv0 := t16; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p4_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  first(V2,[V1|V0]):-first(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv2 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h17 = head_of_CONS c and t18 = tail_of_CONS c in
                     let s = (rv1 := h17; 1) in if s <> 1 then s else (rv0 := t18; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p4_c1_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v2) (v0) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group5 () = ()

(* ==========================================================================
   user:cut_disj/1

   %% clause 0:  cut_disj(V0):-V0=1,!;V0=2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc alt
  | `Nil _ -> p5_c0 a0 ctx cc alt
  | #is_CONS -> p5_c0 a0 ctx cc alt
  | `Atom s -> p5_c0 a0 ctx cc alt
  | `Int z -> p5_c0 a0 ctx cc alt
  | #is_compound as c -> p5_c0 a0 ctx cc alt
  | _ -> p5_c0 a0 ctx cc alt

(* clause 0:  cut_disj(V0):-V0=1,!;V0=2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p5_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  
  (let alt = plPushAlt (fun alt -> plUnify v0 k20 cc alt) alt in plUnify v0 k19 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt)

let rec jit_group6 () = ()

(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p6_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p6_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    p6_c0_body v0 v1 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  
  (let kk21 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 v3 cc alt), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk21 alt else plFail alt
 | None -> !r22 [| v0; v1 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk21 alt) alt))

(* clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    p6_c1_body v0 v1 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
  (let kk30 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v9) (v1) (v2) (v4) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk27 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v8) (v2) (v0) (v5) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk24 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v7) (v0) (v1) (v6) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v4) (v5) (v6) (v3) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k23) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk24 alt) alt
 | None -> !r8 [| v7; ((pl_callable "-" [| v2; k25 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk24 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k26) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk27 alt) alt
 | None -> !r8 [| v8; ((pl_callable "-" [| v1; k28 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk27 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k29) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk30 alt) alt
 | None -> !r8 [| v9; ((pl_callable "-" [| v0; k31 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk30 alt) alt))

let rec jit_group7 () = ()

(* ==========================================================================
   user:max/3

   %% clause 0:  max(V0,V1,V0):-V0>=V1,!.
   %% clause 1:  max(V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  max(V0,V1,V0):-V0>=V1,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p7_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  (let kk32 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk32 alt else plFail alt
 | None -> !r33 [| v0; v1 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk32 alt) alt))

(* clause 1:  max(V0,V1,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p7_c1_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group8 () = ()

(* ==========================================================================
   user:cut_in_body/1

   %% clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 ctx cc alt
  | `Nil _ -> p8_c0 a0 ctx cc alt
  | #is_CONS -> p8_c0 a0 ctx cc alt
  | `Atom s -> p8_c0 a0 ctx cc alt
  | `Int z -> p8_c0 a0 ctx cc alt
  | #is_compound as c -> p8_c0 a0 ctx cc alt
  | _ -> p8_c0 a0 ctx cc alt

(* clause 0:  cut_in_body(V0):-member(V0,[1,2,3]),V0>=2,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p8_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then !r38 [| v0; k37 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk35 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) k34) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk35 alt else plFail alt
 | None -> !r33 [| v0; k36 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk35 alt) alt))) alt) alt else plFail alt)

let rec jit_group9 () = ()

(* ==========================================================================
   user:neg/1

   %% clause 0:  neg(V0):- \+V0=a.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 ctx cc alt
  | `Nil _ -> p9_c0 a0 ctx cc alt
  | #is_CONS -> p9_c0 a0 ctx cc alt
  | `Atom s -> p9_c0 a0 ctx cc alt
  | `Int z -> p9_c0 a0 ctx cc alt
  | #is_compound as c -> p9_c0 a0 ctx cc alt
  | _ -> p9_c0 a0 ctx cc alt

(* clause 0:  neg(V0):- \+V0=a. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p9_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  
  (let alt40 = alt in let alt = plPushAlt cc alt40 in let cut39 = alt in plUnify v0 k41 (fun alt -> flush_wakeups (fun _ -> scc_prune alt40; plFail alt40) alt) alt)

let rec jit_group10 () = ()

(* ==========================================================================
   user:nested/2

   %% clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 ctx cc alt
  | `Nil _ -> p10_c0 a0 a1 ctx cc alt
  | #is_CONS -> p10_c0 a0 a1 ctx cc alt
  | `Atom s -> p10_c0 a0 a1 ctx cc alt
  | `Int z -> p10_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p10_c0 a0 a1 ctx cc alt
  | _ -> p10_c0 a0 a1 ctx cc alt

(* clause 0:  nested(V1,V0):-member(V1,[1,2,3]),V1>1->(V1=:=2->V0=two;V0=other);V0=none. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p10_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let alt42 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k55 cc alt) alt42 in (if not !limits_active || limits_check (ctx.depth + 1) then !r38 [| v1; k54 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk51 = (fun _ -> scc_prune alt42; let alt = alt42 in (let alt43 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k49 cc alt) alt43 in (let kk46 = (fun _ -> scc_prune alt43; let alt = alt43 in plUnify v0 k44 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k45) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk46 alt else plFail alt
 | None -> !r48 [| v1; k47 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk46 alt) alt)))) in (match (try Some (Z.compare (Jit.int_of v1) k50) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk51 alt else plFail alt
 | None -> !r53 [| v1; k52 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk51 alt) alt))) alt) alt else plFail alt))

let rec jit_group11 () = ()

(* ==========================================================================
   user:str/1

   %% clause 0:  str([a,b,c]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p11_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  str([a,b,c]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k56; 1 | t -> Jit.unify_sync t k56) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p11_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k57 (fun alt -> flush_wakeups (fun alt -> p11_c0_body  ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group12 () = ()

(* ==========================================================================
   user:ite/2

   %% clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero.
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

(* clause 0:  ite(V1,V0):-V1>0->V0=pos;V1<0->V0=neg;V0=zero. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p12_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let alt58 = alt in let alt = plPushAlt (fun alt -> (let alt63 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k69 cc alt) alt63 in (let kk66 = (fun _ -> scc_prune alt63; let alt = alt63 in plUnify v0 k64 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k65) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk66 alt else plFail alt
 | None -> !r68 [| v1; k67 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk66 alt) alt)))) alt58 in (let kk61 = (fun _ -> scc_prune alt58; let alt = alt58 in plUnify v0 k59 cc alt) in (match (try Some (Z.compare (Jit.int_of v1) k60) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk61 alt else plFail alt
 | None -> !r53 [| v1; k62 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk61 alt) alt)))

let rec jit_group13 () = ()

(* ==========================================================================
   user:fz/2

   %% clause 0:  fz(V1,V0):-freeze(V1,V0=woken).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 ctx cc alt
  | `Nil _ -> p13_c0 a0 a1 ctx cc alt
  | #is_CONS -> p13_c0 a0 a1 ctx cc alt
  | `Atom s -> p13_c0 a0 a1 ctx cc alt
  | `Int z -> p13_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p13_c0 a0 a1 ctx cc alt
  | _ -> p13_c0 a0 a1 ctx cc alt

(* clause 0:  fz(V1,V0):-freeze(V1,V0=woken). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p13_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then !r71 [| v1; ((pl_callable "=" [| v0; k70 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group14 () = ()

(* ==========================================================================
   user:it/2

   %% clause 0:  it(V1,V0):-(V1=a->V0=yes),true.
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

(* clause 0:  it(V1,V0):-(V1=a->V0=yes),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p14_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p14_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let alt72 = alt in plUnify v1 k74 (fun alt -> flush_wakeups (fun _ -> scc_prune alt72; let alt = alt72 in plUnify v0 k73 cc alt) alt) alt)

let rec jit_group15 () = ()

(* ==========================================================================
   user:occ/2

   %% clause 0:  occ(V0,f(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 ctx cc alt
  | `Nil _ -> p15_c0 a0 a1 ctx cc alt
  | #is_CONS -> p15_c0 a0 a1 ctx cc alt
  | `Atom s -> p15_c0 a0 a1 ctx cc alt
  | `Int z -> p15_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p15_c0 a0 a1 ctx cc alt
  | _ -> p15_c0 a0 a1 ctx cc alt

(* clause 0:  occ(V0,f(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("f", x75) -> let s = (Jit.unify_sync !rv0 x75) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "f" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "f" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p15_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p15_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group16 () = ()

(* ==========================================================================
   user:lst/2

   %% clause 0:  lst(V1,V0):-length(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 ctx cc alt
  | `Nil _ -> p16_c0 a0 a1 ctx cc alt
  | #is_CONS -> p16_c0 a0 a1 ctx cc alt
  | `Atom s -> p16_c0 a0 a1 ctx cc alt
  | `Int z -> p16_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p16_c0 a0 a1 ctx cc alt
  | _ -> p16_c0 a0 a1 ctx cc alt

(* clause 0:  lst(V1,V0):-length(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then !r76 [| v1; v0 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group17 () = ()

(* ==========================================================================
   user:bigint/1

   %% clause 0:  bigint(123456789012345678901234567890).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k79 then p17_c0 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  bigint(123456789012345678901234567890). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k77; 1 | t -> Jit.atomic_status t k77) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p17_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p17_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k78 (fun alt -> flush_wakeups (fun alt -> p17_c0_body  ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group18 () = ()

(* ==========================================================================
   user:cmp/2

   %% clause 0:  cmp(V1,V0):-V1<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p18 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 ctx cc alt
  | `Nil _ -> p18_c0 a0 a1 ctx cc alt
  | #is_CONS -> p18_c0 a0 a1 ctx cc alt
  | `Atom s -> p18_c0 a0 a1 ctx cc alt
  | `Int z -> p18_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p18_c0 a0 a1 ctx cc alt
  | _ -> p18_c0 a0 a1 ctx cc alt

(* clause 0:  cmp(V1,V0):-V1<V0. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p18_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p18_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r68 [| v1; v0 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

let rec jit_group19 () = ()

(* ==========================================================================
   user:len/2

   %% clause 0:  len([],0).
   %% clause 1:  len([V2|V1],V0):-len(V1,V3),V0isV3+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p19_c0 a0 a1 ctx cc alt
  | #is_CONS -> p19_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  len([],0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k80; 1 | t -> Jit.atomic_status t k80) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p19_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 k81 (fun alt -> flush_wakeups (fun alt -> p19_c0_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  len([V2|V1],V0):-len(V1,V3),V0isV3+1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h84 = head_of_CONS c and t85 = tail_of_CONS c in
                     let s = (rv2 := h84; 1) in if s <> 1 then s else (rv1 := t85; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c1_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v3) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v3) k82) with Jit.Slow -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r8 [| v0; ((pl_callable "+" [| v3; k83 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt)

let rec jit_group20 () = ()

(* ==========================================================================
   user:meta/1

   %% clause 0:  meta(V0):-call(V0).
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

(* clause 0:  meta(V0):-call(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p20_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then !r86 [| v0 |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group21 () = ()

(* ==========================================================================
   user:pair/2

   %% clause 0:  pair(V0-V1,V1-V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("-", 2) -> p21_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pair(V0-V1,V1-V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Pair (x87, x88) -> let s = (rv0 := x87; 1) in if s <> 1 then s else let s = (rv1 := x88; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Pair (x89, x90) -> let s = (Jit.unify_sync !rv1 x89) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x90) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p21_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p21_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group22 () = ()

(* ==========================================================================
   user:arith/2

   %% clause 0:  arith(V1,V0):-V0isV1*2+1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p22 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 ctx cc alt
  | `Nil _ -> p22_c0 a0 a1 ctx cc alt
  | #is_CONS -> p22_c0 a0 a1 ctx cc alt
  | `Atom s -> p22_c0 a0 a1 ctx cc alt
  | `Int z -> p22_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p22_c0 a0 a1 ctx cc alt
  | _ -> p22_c0 a0 a1 ctx cc alt

(* clause 0:  arith(V1,V0):-V0isV1*2+1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p22_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p22_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (match (try Some (Z.add (Z.mul (Jit.int_of v1) k91) k92) with Jit.Slow -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r8 [| v0; ((pl_callable "+" [| ((pl_callable "*" [| v1; k93 |]) :> plTerm); k94 |]) :> plTerm) |] { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

let rec jit_group23 () = ()

(* ==========================================================================
   user:same/2

   %% clause 0:  same(V0,V0).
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

(* clause 0:  same(V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p23_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p23_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group24 () = ()

(* ==========================================================================
   user:nrev/2

   %% clause 0:  nrev([],[]).
   %% clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p24_c0 a0 a1 ctx cc alt
  | #is_CONS -> p24_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  nrev([],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p24_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p24_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> p24_c0_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  nrev([V2|V1],V0):-nrev(V1,V3),app(V3,[V2],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h95 = head_of_CONS c and t96 = tail_of_CONS c in
                     let s = (rv2 := h95; 1) in if s <> 1 then s else (rv1 := t96; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p24_c1_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p24_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v1) (v3) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) ((Jit.cons v2 Jit.dummy)) (v0) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let rec jit_group25 () = ()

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
and p25 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p25_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p25_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "a" -> p25_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | "b" -> p25_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | _ -> p25_c8 a0 a1 ctx cc alt)
  | `Int z -> if Z.equal z k128 then p25_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) else if Z.equal z k127 then p25_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) else p25_c8 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("f", 1) -> p25_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | ("g", 2) -> p25_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p25_c8 a0 a1 ctx cc alt) alt) | _ -> p25_c8 a0 a1 ctx cc alt)
  | _ -> p25_c8 a0 a1 ctx cc alt

(* clause 0:  kind(a,atom_a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k97; 1 | t -> Jit.atomic_status t k97) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k98; 1 | t -> Jit.atomic_status t k98) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p25_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k99 (fun alt -> Jit.unify a1 k100 (fun alt -> flush_wakeups (fun alt -> p25_c0_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  kind(b,atom_b). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k101; 1 | t -> Jit.atomic_status t k101) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k102; 1 | t -> Jit.atomic_status t k102) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p25_c1_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k103 (fun alt -> Jit.unify a1 k104 (fun alt -> flush_wakeups (fun alt -> p25_c1_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 2:  kind(1,one). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c2_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k105; 1 | t -> Jit.atomic_status t k105) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k106; 1 | t -> Jit.atomic_status t k106) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p25_c2_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c2_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k107 (fun alt -> Jit.unify a1 k108 (fun alt -> flush_wakeups (fun alt -> p25_c2_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c2_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 3:  kind(2,two). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c3_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k109; 1 | t -> Jit.atomic_status t k109) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k110; 1 | t -> Jit.atomic_status t k110) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p25_c3_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c3_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k111 (fun alt -> Jit.unify a1 k112 (fun alt -> flush_wakeups (fun alt -> p25_c3_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c3_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 4:  kind(f(V0),f1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c4_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("f", x113) -> let s = (rv0 := x113; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "f" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "f" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k114; 1 | t -> Jit.atomic_status t k114) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p25_c4_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c4_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "f" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k115 (fun alt -> flush_wakeups (fun alt -> p25_c4_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c4_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 5:  kind(g(V1,V0),g2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c5_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("g", x116, x117) -> let s = (rv1 := x116; 1) in if s <> 1 then s else let s = (rv0 := x117; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "g" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "g" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k118; 1 | t -> Jit.atomic_status t k118) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p25_c5_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c5_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "g" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k119 (fun alt -> flush_wakeups (fun alt -> p25_c5_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c5_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 6:  kind([],nil). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c6_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k120; 1 | t -> Jit.atomic_status t k120) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p25_c6_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c6_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c6_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 k121 (fun alt -> flush_wakeups (fun alt -> p25_c6_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c6_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 7:  kind([V1|V0],cons). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c7_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h122 = head_of_CONS c and t123 = tail_of_CONS c in
                     let s = (rv1 := h122; 1) in if s <> 1 then s else (rv0 := t123; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k124; 1 | t -> Jit.atomic_status t k124) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p25_c7_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c7_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 k125 (fun alt -> flush_wakeups (fun alt -> p25_c7_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c7_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 8:  kind(V0,any(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c8_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("any", x126) -> let s = (Jit.unify_sync !rv0 x126) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "any" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "any" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p25_c8_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p25_c8_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "any" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p25_c8_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c8_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group26 () = ()

(* ==========================================================================
   user:disj/1

   %% clause 0:  disj(V0):-V0=1;V0=2;V0=3.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p26 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p26_c0 a0 ctx cc alt
  | `Nil _ -> p26_c0 a0 ctx cc alt
  | #is_CONS -> p26_c0 a0 ctx cc alt
  | `Atom s -> p26_c0 a0 ctx cc alt
  | `Int z -> p26_c0 a0 ctx cc alt
  | #is_compound as c -> p26_c0 a0 ctx cc alt
  | _ -> p26_c0 a0 ctx cc alt

(* clause 0:  disj(V0):-V0=1;V0=2;V0=3. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p26_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p26_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 (ctx:pl_context) cc alt =
  
  (let alt = plPushAlt (fun alt -> (let alt = plPushAlt (fun alt -> plUnify v0 k131 cc alt) alt in plUnify v0 k130 cc alt)) alt in plUnify v0 k129 cc alt)

let () = Jit.register "4cfde51b4d9a4a94913a8eab65f4160e" (fun () ->
  let batch = "4cfde51b4d9a4a94913a8eab65f4160e" in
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
