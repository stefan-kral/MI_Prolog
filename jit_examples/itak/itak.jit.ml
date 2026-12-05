[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "call" 1
let k6 : plTerm = ((pl_callable "triple" [| (plIntTerm (18)); (plIntTerm (12)); (plIntTerm (6)) |]) :> plTerm)
let k7 : plTerm = ((pl_callable "triple" [| (plIntTerm (18)); (plIntTerm (12)); (plIntTerm (6)) |]) :> plTerm)
let k8 : plTerm = (plIntTerm (1))
let k9 : plTerm = (plIntTerm (1))
let k10 : plTerm = (plIntTerm (1))

let rec jit_dummy () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(triple(V1,V2,V3),V0):-call(tak(V1,V2,V3,V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(triple(V1,V2,V3),V0):-call(tak(V1,V2,V3,V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("triple", xs) when Array.length xs = 3 -> let x3 = xs.(0) in let x4 = xs.(1) in let x5 = xs.(2) in let s = (rv1 := x3; 1) in if s <> 1 then s else let s = (rv2 := x4; 1) in if s <> 1 then s else let s = (rv3 := x5; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "triple" [| !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "triple" 3) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v1; v2; v3; v0 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "triple" [| v1; v2; v3 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v1; v2; v3; v0 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(triple(18,12,6)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p1_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(triple(18,12,6)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k6; 1 | t -> Jit.unify_sync t k6) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k7 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-call(V0=<V1),!,call(V2=V3).
   %% clause 1:  tak(V0,V1,V2,V3):-call(V9isV0-1),call(tak(V9,V1,V2,V4)),call(V8isV1-1),call(tak(V8,V2,V0,V5)),call(V7isV2-1),call(tak(V7,V0,V1,V6)),call(tak(V4,V5,V6,V3)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  tak(V0,V1,V2,V3):-call(V0=<V1),!,call(V2=V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=<" [| v0; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=" [| v2; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=" [| v2; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=<" [| v0; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=" [| v2; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=" [| v2; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* clause 1:  tak(V0,V1,V2,V3):-call(V9isV0-1),call(tak(V9,V1,V2,V4)),call(V8isV1-1),call(tak(V8,V2,V0,V5)),call(V7isV2-1),call(tak(V7,V0,V1,V6)),call(tak(V4,V5,V6,V3)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v9; ((pl_callable "-" [| v0; k10 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v9; v1; v2; v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v8; ((pl_callable "-" [| v1; k9 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v8; v2; v0; v5 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v7; ((pl_callable "-" [| v2; k8 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v7; v0; v1; v6 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v4; v5; v6; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v9; ((pl_callable "-" [| v0; k10 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v9; v1; v2; v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v8; ((pl_callable "-" [| v1; k9 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v8; v2; v0; v5 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v7; ((pl_callable "-" [| v2; k8 |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v7; v0; v1; v6 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v4; v5; v6; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

let () = Jit.register "93b8acf81f47a62e9c37c4eb78e68051" (fun () ->
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install "user" "tak" 4 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
