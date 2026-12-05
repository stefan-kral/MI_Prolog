[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "same_length" 2
let k11 : plTerm = (plIntTerm (1))
let k12 : plTerm = (plIntTerm (1))
let k15 : Z.t = (Z.of_string "1")
let k17 : plTerm = (plIntTerm (1))
let r18 = Jit.find_ref "user" "is" 2
let k21 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (5)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (8)), (`Cons ((plIntTerm (9)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k22 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (5)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (8)), (`Cons ((plIntTerm (9)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let r24 = Jit.find_ref "user" "freeze" 2
let r25 = Jit.find_ref "user" "var" 1
let r27 = Jit.find_ref "user" "=\\=" 2

let rec jit_dummy () = ()

(* ==========================================================================
   user:queen/2

   %% clause 0:  queen(V1,V0):-same_length(V1,V0),safe(V0),qperm(V1,V0).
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

(* clause 0:  queen(V1,V0):-same_length(V1,V0),safe(V0),qperm(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| v1; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| v1; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:qdelete/4

   %% clause 0:  qdelete(V0,V0,V1,V1).
   %% clause 1:  qdelete(V0,V1,[V3|V2],[V1|V4]):-qdelete(V0,V3,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  qdelete(V0,V0,V1,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  qdelete(V0,V1,[V3|V2],[V1|V4]):-qdelete(V0,V3,V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h3 = head_of_CONS c and t4 = tail_of_CONS c in
                     let s = (rv3 := h3; 1) in if s <> 1 then s else (rv2 := t4; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h5 = head_of_CONS c and t6 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h5) in if s <> 1 then s else (rv4 := t6; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v3 v2) (fun alt -> plUnify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-queen(V1,V0).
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

(* clause 0:  benchmark(V1,V0):-queen(V1,V0). *)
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
   user:qperm/2

   %% clause 0:  qperm([],[]).
   %% clause 1:  qperm([V3|V2],[V1|V0]):-qdelete(V1,V3,V2,V4),qperm(V4,V0).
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

(* clause 0:  qperm([],[]). *)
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

(* clause 1:  qperm([V3|V2],[V1|V0]):-qdelete(V1,V3,V2,V4),qperm(V4,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h7 = head_of_CONS c and t8 = tail_of_CONS c in
                     let s = (rv3 := h7; 1) in if s <> 1 then s else (rv2 := t8; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h9 = head_of_CONS c and t10 = tail_of_CONS c in
                     let s = (rv1 := h9; 1) in if s <> 1 then s else (rv0 := t10; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v3) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v3 v2) (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v3) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:safe/1

   %% clause 0:  safe([]).
   %% clause 1:  safe([V1|V0]):-nodiag(V0,V1,1),safe(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 ctx cc alt
  | #is_CONS -> p4_c1 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  safe([]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  safe([V1|V0]):-nodiag(V0,V1,1),safe(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h13 = head_of_CONS c and t14 = tail_of_CONS c in
                     let s = (rv1 := h13; 1) in if s <> 1 then s else (rv0 := t14; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (k12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (k12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:nodiag/3

   %% clause 0:  nodiag([],V0,V1).
   %% clause 1:  nodiag([V1|V0],V2,V3):-safe_n_b(V3,V1,V2),V4isV3+1,nodiag(V0,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p5_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  nodiag([],V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  nodiag([V1|V0],V2,V3):-safe_n_b(V3,V1,V2),V4isV3+1,nodiag(V0,V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h19 = head_of_CONS c and t20 = tail_of_CONS c in
                     let s = (rv1 := h19; 1) in if s <> 1 then s else (rv0 := t20; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk16 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k15) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk16 alt) alt
 | None -> !r18 [| v4; ((pl_callable "+" [| v3; k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk16 alt) alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk16 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k15) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk16 alt) alt
 | None -> !r18 [| v4; ((pl_callable "+" [| v3; k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk16 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data([1,2,3,4,5,6,7,8,9]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p6_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data([1,2,3,4,5,6,7,8,9]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k21; 1 | t -> Jit.unify_sync t k21) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k22 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:safe_n_b/3

   %% clause 0:  safe_n_b(V0,V1,V2):-var(V1)->freeze(V1,safe_n_b(V0,V1,V2));var(V2)->freeze(V2,safe_n_b(V0,V1,V2));V0=\=abs(V1-V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p7_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p7_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p7_c0 a0 a1 a2 ctx cc alt
  | _ -> p7_c0 a0 a1 a2 ctx cc alt

(* clause 0:  safe_n_b(V0,V1,V2):-var(V1)->freeze(V1,safe_n_b(V0,V1,V2));var(V2)->freeze(V2,safe_n_b(V0,V1,V2));V0=\=abs(V1-V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let alt23 = alt in let alt = plPushAlt (fun alt -> (let alt26 = alt in let alt = plPushAlt (fun alt -> !r27 [| v0; ((pl_callable "abs" [| ((pl_callable "-" [| v1; v2 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt26 in (if not !limits_active || limits_check (ctx.depth + 1) then !r25 [| v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt26; let alt = alt26 in (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v2; ((pl_callable "safe_n_b" [| v0; v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt))) alt23 in (if not !limits_active || limits_check (ctx.depth + 1) then !r25 [| v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt23; let alt = alt23 in (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v1; ((pl_callable "safe_n_b" [| v0; v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (let alt23 = alt in let alt = plPushAlt (fun alt -> (let alt26 = alt in let alt = plPushAlt (fun alt -> !r27 [| v0; ((pl_callable "abs" [| ((pl_callable "-" [| v1; v2 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt26 in (if not !limits_active || limits_check (ctx.depth + 1) then !r25 [| v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt26; let alt = alt26 in (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v2; ((pl_callable "safe_n_b" [| v0; v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt))) alt23 in (if not !limits_active || limits_check (ctx.depth + 1) then !r25 [| v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt23; let alt = alt23 in (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v1; ((pl_callable "safe_n_b" [| v0; v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt))) alt) alt) alt) alt

let () = Jit.register "13466ec544c0d1ae542458f7badf651b" (fun () ->
  Jit.install "user" "queen" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "qdelete" 4 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "qperm" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "safe" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install "user" "nodiag" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install "user" "safe_n_b" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  ())
