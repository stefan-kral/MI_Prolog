[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let k2 : plTerm = (plIntTerm (2))
let k3 : plTerm = (plIntTerm (2))
let k4 : Z.t = (Z.of_string "0")
let k5 : plTerm = (plIntTerm (0))
let r6 = Jit.find_ref "user" "=\\=" 2
let k15 : plTerm = (plIntTerm (98))
let k16 : plTerm = (plIntTerm (98))
let k17 : Z.t = (Z.of_string "98")
let k18 : Z.t = (Z.of_string "1")
let k20 : plTerm = (plIntTerm (1))
let r21 = Jit.find_ref "user" "is" 2
let r23 = Jit.find_ref "user" "=<" 2

let rec jit_dummy () = ()

(* ==========================================================================
   user:primes/2

   %% clause 0:  primes(V1,V0):-integers(2,V1,V2),sift(V2,V0).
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

(* clause 0:  primes(V1,V0):-integers(2,V1,V2),sift(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (k3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (k3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:remove/3

   %% clause 0:  remove(V0,[],[]).
   %% clause 1:  remove(V0,[V2|V1],V3):-V2modV0=\=0,!,V3=[V2|V4],remove(V0,V1,V4).
   %% clause 2:  remove(V0,[V2|V1],V3):-remove(V0,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  remove(V0,[],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  remove(V0,[V2|V1],V3):-V2modV0=\=0,!,V3=[V2|V4],remove(V0,V1,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h7 = head_of_CONS c and t8 = tail_of_CONS c in
                     let s = (rv2 := h7; 1) in if s <> 1 then s else (rv1 := t8; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = plFreshVar () in 
    !r6 [| ((pl_callable "mod" [| v2; v0 |]) :> plTerm); k5 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v2 v1) (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> !r6 [| ((pl_callable "mod" [| v2; v0 |]) :> plTerm); k5 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt) alt) alt

(* clause 2:  remove(V0,[V2|V1],V3):-remove(V0,V1,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h9 = head_of_CONS c and t10 = tail_of_CONS c in
                     let s = (rv2 := h9; 1) in if s <> 1 then s else (rv1 := t10; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v2 v1) (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-primes(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc alt
  | `Nil _ -> p2_c0 a0 a1 ctx cc alt
  | #is_CONS -> p2_c0 a0 a1 ctx cc alt
  | `Atom s -> p2_c0 a0 a1 ctx cc alt
  | `Int z -> p2_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p2_c0 a0 a1 ctx cc alt
  | _ -> p2_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-primes(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:sift/2

   %% clause 0:  sift([],[]).
   %% clause 1:  sift([V1|V2],[V1|V0]):-remove(V1,V2,V3),sift(V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  sift([],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  sift([V1|V2],[V1|V0]):-remove(V1,V2,V3),sift(V3,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h11 = head_of_CONS c and t12 = tail_of_CONS c in
                     let s = (rv1 := h11; 1) in if s <> 1 then s else (rv2 := t12; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h13 = head_of_CONS c and t14 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h13) in if s <> 1 then s else (rv0 := t14; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v2) (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(98).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k17 then p4_c0 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data(98). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k15; 1 | t -> Jit.atomic_status t k15) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k16 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:integers/3

   %% clause 0:  integers(V0,V1,[V0|V2]):-V0=<V1,!,V3isV0+1,integers(V3,V1,V2).
   %% clause 1:  integers(V0,V1,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  integers(V0,V1,[V0|V2]):-V0=<V1,!,V3isV0+1,integers(V3,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h24 = head_of_CONS c and t25 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h24) in if s <> 1 then s else (rv2 := t25; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in 
    (let kk22 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk19 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k18) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk19 alt) alt
 | None -> !r21 [| v3; ((pl_callable "+" [| v0; k20 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk19 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k18) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk19 alt) alt
 | None -> !r21 [| v3; ((pl_callable "+" [| v0; k20 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk22 alt else plFail alt
 | None -> !r23 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk22 alt) alt)) end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v0 v2) (fun alt -> flush_wakeups (fun alt -> (let kk22 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk19 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k18) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk19 alt) alt
 | None -> !r21 [| v3; ((pl_callable "+" [| v0; k20 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk19 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k18) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk19 alt) alt
 | None -> !r21 [| v3; ((pl_callable "+" [| v0; k20 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk22 alt else plFail alt
 | None -> !r23 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk22 alt) alt))) alt) alt) alt) alt

(* clause 1:  integers(V0,V1,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

let () = Jit.register "55f5711277f5dc3bdb55384ad401c14f" (fun () ->
  Jit.install "user" "primes" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "remove" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "sift" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install "user" "integers" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  ())
