[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let r3 = Jit.find_ref "user" "=<" 2
let k14 : plTerm = (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (33)), (`Cons ((plIntTerm (94)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (46)), (`Cons ((plIntTerm (83)), (`Cons ((plIntTerm (65)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (32)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (47)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (82)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (55)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (39)), (`Cons ((plIntTerm (81)), (`Cons ((plIntTerm (90)), (`Cons ((plIntTerm (37)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (0)), (`Cons ((plIntTerm (66)), (`Cons ((plIntTerm (51)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (31)), (`Cons ((plIntTerm (63)), (`Cons ((plIntTerm (75)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (95)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (61)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (92)), (`Cons ((plIntTerm (40)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (59)), (`Cons ((plIntTerm (8)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k15 : plTerm = (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (33)), (`Cons ((plIntTerm (94)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (46)), (`Cons ((plIntTerm (83)), (`Cons ((plIntTerm (65)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (32)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (47)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (82)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (55)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (39)), (`Cons ((plIntTerm (81)), (`Cons ((plIntTerm (90)), (`Cons ((plIntTerm (37)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (0)), (`Cons ((plIntTerm (66)), (`Cons ((plIntTerm (51)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (31)), (`Cons ((plIntTerm (63)), (`Cons ((plIntTerm (75)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (95)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (61)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (92)), (`Cons ((plIntTerm (40)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (59)), (`Cons ((plIntTerm (8)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:partition/4

   %% clause 0:  partition([],V0,[],[]).
   %% clause 1:  partition([V1|V0],V2,[V1|V3],V4):-V1=<V2,!,partition(V0,V2,V3,V4).
   %% clause 2:  partition([V1|V0],V2,V3,[V1|V4]):-partition(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Nil _ -> p0_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p0_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  partition([],V0,[],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a3 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> plUnify a3 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  partition([V1|V0],V2,[V1|V3],V4):-V1=<V2,!,partition(V0,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h4 = head_of_CONS c and t5 = tail_of_CONS c in
                     let s = (rv1 := h4; 1) in if s <> 1 then s else (rv0 := t5; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h6 = head_of_CONS c and t7 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h6) in if s <> 1 then s else (rv3 := t7; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (let kk2 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk2 alt else plFail alt
 | None -> !r3 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk2 alt) alt)) end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 (Jit.cons v1 v3) (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (let kk2 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk2 alt else plFail alt
 | None -> !r3 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk2 alt) alt))) alt) alt) alt) alt) alt

(* clause 2:  partition([V1|V0],V2,V3,[V1|V4]):-partition(V0,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h8 = head_of_CONS c and t9 = tail_of_CONS c in
                     let s = (rv1 := h8; 1) in if s <> 1 then s else (rv0 := t9; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h10 = head_of_CONS c and t11 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h10) in if s <> 1 then s else (rv4 := t11; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c2_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:qsort/3

   %% clause 0:  qsort([],V0,V0).
   %% clause 1:  qsort([V1|V0],V2,V3):-partition(V0,V1,V4,V6),qsort(V6,V5,V3),qsort(V4,V2,[V1|V5]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p1_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  qsort([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  qsort([V1|V0],V2,V3):-partition(V0,V1,V4,V6),qsort(V6,V5,V3),qsort(V4,V2,[V1|V5]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h12 = head_of_CONS c and t13 = tail_of_CONS c in
                     let s = (rv1 := h12; 1) in if s <> 1 then s else (rv0 := t13; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v5 = plFreshVar () in let v6 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v4) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v6) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v4) (v2) ((Jit.cons v1 v5)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v4) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v6) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v4) (v2) ((Jit.cons v1 v5)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-qsort(V1,V0,[]).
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

(* clause 0:  benchmark(V1,V0):-qsort(V1,V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p3_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k14; 1 | t -> Jit.unify_sync t k14) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k15 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

let () = Jit.register "a31e569c645eb461b33f43dfe4d43765" (fun () ->
  Jit.install "user" "partition" 4 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "qsort" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  ())
