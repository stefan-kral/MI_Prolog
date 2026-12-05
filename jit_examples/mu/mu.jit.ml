[@@@warning "-a"]
open MI_Pl
let k3 : plTerm = (`Atom "i" : plTerm)
let k6 : plTerm = (`Atom "i" : plTerm)
let k9 : plTerm = (`Atom "i" : plTerm)
let k10 : plTerm = (`Atom "i" : plTerm)
let k11 : plTerm = (`Atom "i" : plTerm)
let k12 : plTerm = (`Atom "i" : plTerm)
let k13 : plTerm = (`Atom "i" : plTerm)
let k14 : plTerm = (`Atom "i" : plTerm)
let k15 : plTerm = (`Atom "i" : plTerm)
let k18 : plTerm = (`Atom "u" : plTerm)
let k19 : plTerm = (`Atom "u" : plTerm)
let k20 : plTerm = (`Atom "i" : plTerm)
let k21 : plTerm = (`Atom "i" : plTerm)
let k22 : plTerm = (`Atom "i" : plTerm)
let k23 : plTerm = (`Atom "u" : plTerm)
let m24 = Jit.module_ "user"
let k29 : plTerm = (plIntTerm (1))
let k30 : plTerm = (plIntTerm (1))
let k31 : plTerm = (plIntTerm (2))
let k32 : plTerm = (plIntTerm (2))
let k33 : plTerm = (plIntTerm (3))
let k34 : plTerm = (plIntTerm (3))
let k35 : plTerm = (plIntTerm (4))
let k36 : plTerm = (plIntTerm (4))
let k37 : Z.t = (Z.of_string "4")
let k38 : Z.t = (Z.of_string "3")
let k39 : Z.t = (Z.of_string "2")
let k40 : Z.t = (Z.of_string "1")
let k43 : plTerm = (`Atom "u" : plTerm)
let k46 : plTerm = (`Atom "u" : plTerm)
let k47 : plTerm = (`Atom "u" : plTerm)
let k48 : plTerm = (`Atom "u" : plTerm)
let k49 : plTerm = (`Atom "u" : plTerm)
let k50 : plTerm = (`Atom "u" : plTerm)
let k51 : plTerm = (`Atom "u" : plTerm)
let r60 = Jit.find_ref "user" "length" 2
let k61 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)
let k62 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k63 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)
let k64 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k69 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k70 : plTerm = (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)
let k71 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k72 : plTerm = (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)
let k73 : Z.t = (Z.of_string "1")
let k75 : plTerm = (plIntTerm (1))
let r76 = Jit.find_ref "user" "is" 2
let k77 : Z.t = (Z.of_string "0")
let k79 : plTerm = (plIntTerm (0))
let r80 = Jit.find_ref "user" ">" 2
let k85 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k86 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k89 : plTerm = (`Atom "m" : plTerm)
let k90 : plTerm = (`Atom "m" : plTerm)
let k93 : plTerm = (`Atom "m" : plTerm)
let k94 : plTerm = (`Atom "m" : plTerm)
let k95 : plTerm = (`Atom "m" : plTerm)
let k96 : plTerm = (`Atom "m" : plTerm)


let rec jit_group0 () = ()

(* ==========================================================================
   user:rule3/2

   %% clause 0:  rule3([i,i,i|V0],[u|V0]).
   %% clause 1:  rule3([V1|V2],[V1|V0]):-rule3(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule3([i,i,i|V0],[u|V0]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h1 = head_of_CONS c and t2 = tail_of_CONS c in
                     let s = (match pl_deref h1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k3; 1 | t -> Jit.atomic_status t k3) in if s <> 1 then s else (match pl_deref t2 with
  | #is_CONS as c -> let h4 = head_of_CONS c and t5 = tail_of_CONS c in
                     let s = (match pl_deref h4 with `V _ as v -> Jit.bind_plain (v :> plTerm) k6; 1 | t -> Jit.atomic_status t k6) in if s <> 1 then s else (match pl_deref t5 with
  | #is_CONS as c -> let h7 = head_of_CONS c and t8 = tail_of_CONS c in
                     let s = (match pl_deref h7 with `V _ as v -> Jit.bind_plain (v :> plTerm) k9; 1 | t -> Jit.atomic_status t k9) in if s <> 1 then s else (rv0 := t8; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k10 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k12 (Jit.cons k11 !rv0)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k15 (Jit.cons k14 (Jit.cons k13 !rv0))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h16 = head_of_CONS c and t17 = tail_of_CONS c in
                     let s = (match pl_deref h16 with `V _ as v -> Jit.bind_plain (v :> plTerm) k18; 1 | t -> Jit.atomic_status t k18) in if s <> 1 then s else (Jit.unify_sync !rv0 t17)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons k19 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p0_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k22 (Jit.cons k21 (Jit.cons k20 v0))) (fun alt -> Jit.unify a1 (Jit.cons k23 v0) (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  rule3([V1|V2],[V1|V0]):-rule3(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h25 = head_of_CONS c and t26 = tail_of_CONS c in
                     let s = (rv1 := h25; 1) in if s <> 1 then s else (rv2 := t26; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h27 = head_of_CONS c and t28 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h27) in if s <> 1 then s else (rv0 := t28; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v0 = !rv0 in 
    p0_c1_body v1 v2 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v0) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group1 () = ()

(* ==========================================================================
   user:rule4/2

   %% clause 0:  rule4([u,u|V0],V0).
   %% clause 1:  rule4([V1|V2],[V1|V0]):-rule4(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule4([u,u|V0],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h41 = head_of_CONS c and t42 = tail_of_CONS c in
                     let s = (match pl_deref h41 with `V _ as v -> Jit.bind_plain (v :> plTerm) k43; 1 | t -> Jit.atomic_status t k43) in if s <> 1 then s else (match pl_deref t42 with
  | #is_CONS as c -> let h44 = head_of_CONS c and t45 = tail_of_CONS c in
                     let s = (match pl_deref h44 with `V _ as v -> Jit.bind_plain (v :> plTerm) k46; 1 | t -> Jit.atomic_status t k46) in if s <> 1 then s else (rv0 := t45; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k47 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k49 (Jit.cons k48 !rv0)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p2_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k51 (Jit.cons k50 v0)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  rule4([V1|V2],[V1|V0]):-rule4(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h52 = head_of_CONS c and t53 = tail_of_CONS c in
                     let s = (rv1 := h52; 1) in if s <> 1 then s else (rv2 := t53; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h54 = head_of_CONS c and t55 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h54) in if s <> 1 then s else (rv0 := t55; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v0 = !rv0 in 
    p2_c1_body v1 v2 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v0) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group2 () = ()

(* ==========================================================================
   user:rule1/2

   %% clause 0:  rule1([i],[i,u]).
   %% clause 1:  rule1([V1|V2],[V1|V0]):-rule1(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> p5_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule1([i],[i,u]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k61; 1 | t -> Jit.unify_sync t k61) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k62; 1 | t -> Jit.unify_sync t k62) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p5_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k63 (fun alt -> Jit.unify a1 k64 (fun alt -> flush_wakeups (fun alt -> p5_c0_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  rule1([V1|V2],[V1|V0]):-rule1(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h65 = head_of_CONS c and t66 = tail_of_CONS c in
                     let s = (rv1 := h65; 1) in if s <> 1 then s else (rv2 := t66; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h67 = head_of_CONS c and t68 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h67) in if s <> 1 then s else (rv0 := t68; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v0 = !rv0 in 
    p5_c1_body v1 v2 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v0) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group3 () = ()

(* ==========================================================================
   user:concatenate/3

   %% clause 0:  concatenate([],V0,V0).
   %% clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  concatenate([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p3_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h56 = head_of_CONS c and t57 = tail_of_CONS c in
                     let s = (rv1 := h56; 1) in if s <> 1 then s else (rv0 := t57; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h58 = head_of_CONS c and t59 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h58) in if s <> 1 then s else (rv3 := t59; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    p3_c1_body v1 v0 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group4 () = ()

(* ==========================================================================
   user:rule2/2

   %% clause 0:  rule2([m|V1],[m|V0]):-concatenate(V1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p8_c0 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule2([m|V1],[m|V0]):-concatenate(V1,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h87 = head_of_CONS c and t88 = tail_of_CONS c in
                     let s = (match pl_deref h87 with `V _ as v -> Jit.bind_plain (v :> plTerm) k89; 1 | t -> Jit.atomic_status t k89) in if s <> 1 then s else (rv1 := t88; 1)
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k90 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h91 = head_of_CONS c and t92 = tail_of_CONS c in
                     let s = (match pl_deref h91 with `V _ as v -> Jit.bind_plain (v :> plTerm) k93; 1 | t -> Jit.atomic_status t k93) in if s <> 1 then s else (rv0 := t92; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k94 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p8_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k95 v1) (fun alt -> Jit.unify a1 (Jit.cons k96 v0) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v1) (v0) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group5 () = ()

(* ==========================================================================
   user:rule/3

   %% clause 0:  rule(1,V0,V1):-rule1(V0,V1).
   %% clause 1:  rule(2,V0,V1):-rule2(V0,V1).
   %% clause 2:  rule(3,V0,V1):-rule3(V0,V1).
   %% clause 3:  rule(4,V0,V1):-rule4(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k40 then p1_c0 a0 a1 a2 ctx cc alt else if Z.equal z k39 then p1_c1 a0 a1 a2 ctx cc alt else if Z.equal z k38 then p1_c2 a0 a1 a2 ctx cc alt else if Z.equal z k37 then p1_c3 a0 a1 a2 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule(1,V0,V1):-rule1(V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k29; 1 | t -> Jit.atomic_status t k29) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p1_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k30 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  rule(2,V0,V1):-rule2(V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k31; 1 | t -> Jit.atomic_status t k31) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p1_c1_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k32 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v1) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  rule(3,V0,V1):-rule3(V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k33; 1 | t -> Jit.atomic_status t k33) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p1_c2_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k34 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  rule(4,V0,V1):-rule4(V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k35; 1 | t -> Jit.atomic_status t k35) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p1_c3_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k36 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v0 v1 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group6 () = ()

(* ==========================================================================
   user:theorem/3

   %% clause 0:  theorem([m,i],V0,[[a,m,i]]).
   %% clause 1:  theorem(V0,V1,[[V3|V0]|V2]):-V1>0,V5isV1-1,theorem(V4,V5,V2),rule(V3,V4,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p6_c1 a0 a1 a2 ctx cc alt
  | #is_CONS -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p6_c1 a0 a1 a2 ctx cc alt
  | `Int z -> p6_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p6_c1 a0 a1 a2 ctx cc alt
  | _ -> p6_c1 a0 a1 a2 ctx cc alt

(* clause 0:  theorem([m,i],V0,[[a,m,i]]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k69; 1 | t -> Jit.unify_sync t k69) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k70; 1 | t -> Jit.unify_sync t k70) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p6_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k71 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k72 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  theorem(V0,V1,[[V3|V0]|V2]):-V1>0,V5isV1-1,theorem(V4,V5,V2),rule(V3,V4,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h81 = head_of_CONS c and t82 = tail_of_CONS c in
                     let s = (match pl_deref h81 with
  | #is_CONS as c -> let h83 = head_of_CONS c and t84 = tail_of_CONS c in
                     let s = (rv3 := h83; 1) in if s <> 1 then s else (Jit.unify_sync !rv0 t84)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv3 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else (rv2 := t82; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons !rv3 !rv0) !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v3 = !rv3 in let v2 = !rv2 in 
    p6_c1_body v0 v1 v3 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons (Jit.cons v3 v0) v2) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk78 = (fun alt ->
      (let kk74 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v4) (v5) (v2) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v3) (v4) (v0) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k73) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk74 alt) alt
 | None -> !r76 [| v5; ((pl_callable "-" [| v1; k75 |]) :> plTerm) |] { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk74 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) k77) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk78 alt else plFail alt
 | None -> !r80 [| v1; k79 |] { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk78 alt) alt))

let rec jit_group7 () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-length(V1,V2),theorem(V1,V2,V0).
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

(* clause 0:  benchmark(V1,V0):-length(V1,V2),theorem(V1,V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p4_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r60 [| v1; v2 |] { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v2) (v0) { source_module = m24; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let rec jit_group8 () = ()

(* ==========================================================================
   user:data/1

   %% clause 0:  data([m,u,i,i,u]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p7_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data([m,u,i,i,u]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k85; 1 | t -> Jit.unify_sync t k85) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p7_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k86 (fun alt -> flush_wakeups (fun alt -> p7_c0_body  ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

let () = Jit.register "ab618edcd0db77b058d353d99541f231" (fun () ->
  let batch = "ab618edcd0db77b058d353d99541f231" in
  Jit.install batch "user" "rule3" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "rule4" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "concatenate" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule1" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "theorem" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install batch "user" "rule2" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  ())
