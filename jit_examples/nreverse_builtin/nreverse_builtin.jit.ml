[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "append" 3
let k5 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (5)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (8)), (`Cons ((plIntTerm (9)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (12)), (`Cons ((plIntTerm (13)), (`Cons ((plIntTerm (14)), (`Cons ((plIntTerm (15)), (`Cons ((plIntTerm (16)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (19)), (`Cons ((plIntTerm (20)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (22)), (`Cons ((plIntTerm (23)), (`Cons ((plIntTerm (24)), (`Cons ((plIntTerm (25)), (`Cons ((plIntTerm (26)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (30)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k6 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (3)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (5)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (8)), (`Cons ((plIntTerm (9)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (12)), (`Cons ((plIntTerm (13)), (`Cons ((plIntTerm (14)), (`Cons ((plIntTerm (15)), (`Cons ((plIntTerm (16)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (19)), (`Cons ((plIntTerm (20)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (22)), (`Cons ((plIntTerm (23)), (`Cons ((plIntTerm (24)), (`Cons ((plIntTerm (25)), (`Cons ((plIntTerm (26)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (30)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)


let rec jit_group0 () = ()

(* ==========================================================================
   user:nreverse/2

   %% clause 0:  nreverse([],[]).
   %% clause 1:  nreverse([V2|V1],V0):-nreverse(V1,V3),append(V3,[V2],V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p0_c0 a0 a1 ctx cc alt
  | #is_CONS -> p0_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  nreverse([],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p0_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> p0_c0_body  ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  nreverse([V2|V1],V0):-nreverse(V1,V3),append(V3,[V2],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h3 = head_of_CONS c and t4 = tail_of_CONS c in
                     let s = (rv2 := h3; 1) in if s <> 1 then s else (rv1 := t4; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p0_c1_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| v3; (Jit.cons v2 Jit.dummy); v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let rec jit_group1 () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-nreverse(V1,V0).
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

(* clause 0:  benchmark(V1,V0):-nreverse(V1,V0). *)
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
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group2 () = ()

(* ==========================================================================
   user:data/1

   %% clause 0:  data([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p2_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k5; 1 | t -> Jit.unify_sync t k5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    p2_c0_body  ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  
  Jit.unify a0 k6 (fun alt -> flush_wakeups (fun alt -> p2_c0_body  ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body  (ctx:pl_context) cc alt =
  
  cc alt

let () = Jit.register "47c2401cce9c874a2d4c1fb48a65a866" (fun () ->
  let batch = "47c2401cce9c874a2d4c1fb48a65a866" in
  Jit.install batch "user" "nreverse" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  ())
