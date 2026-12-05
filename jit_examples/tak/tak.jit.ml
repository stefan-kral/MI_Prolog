[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let k5 : plTerm = ((pl_callable "triple" [| (plIntTerm (18)); (plIntTerm (12)); (plIntTerm (6)) |]) :> plTerm)
let k6 : plTerm = ((pl_callable "triple" [| (plIntTerm (18)); (plIntTerm (12)); (plIntTerm (6)) |]) :> plTerm)
let r8 = Jit.find_ref "user" "=<" 2
let k9 : Z.t = (Z.of_string "1")
let k11 : plTerm = (plIntTerm (1))
let r12 = Jit.find_ref "user" "is" 2
let k13 : Z.t = (Z.of_string "1")
let k15 : plTerm = (plIntTerm (1))
let k16 : Z.t = (Z.of_string "1")
let k18 : plTerm = (plIntTerm (1))

let rec jit_dummy () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(triple(V1,V2,V3),V0):-tak(V1,V2,V3,V0).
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

(* clause 0:  benchmark(triple(V1,V2,V3),V0):-tak(V1,V2,V3,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("triple", xs) when Array.length xs = 3 -> let x2 = xs.(0) in let x3 = xs.(1) in let x4 = xs.(2) in let s = (rv1 := x2; 1) in if s <> 1 then s else let s = (rv2 := x3; 1) in if s <> 1 then s else let s = (rv3 := x4; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "triple" [| !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "triple" 3) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "triple" [| v1; v2; v3 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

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
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k5; 1 | t -> Jit.unify_sync t k5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k6 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Slow -> None) with
    | Some true -> plUnify v2 v3 cc alt
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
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
    (let kk7 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 v3 cc alt), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk7 alt else plFail alt
 | None -> !r8 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk7 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk7 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 v3 cc alt), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk7 alt else plFail alt
 | None -> !r8 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk7 alt) alt))) alt) alt) alt) alt) alt

(* clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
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
    (let kk17 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk14 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) (v2) (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk10 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v0) (v1) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) (v5) (v6) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k9) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk10 alt) alt
 | None -> !r12 [| v7; ((pl_callable "-" [| v2; k11 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk10 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k13) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk14 alt) alt
 | None -> !r12 [| v8; ((pl_callable "-" [| v1; k15 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk14 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k16) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk17 alt) alt
 | None -> !r12 [| v9; ((pl_callable "-" [| v0; k18 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk17 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk17 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk14 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) (v2) (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk10 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v0) (v1) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) (v5) (v6) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k9) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk10 alt) alt
 | None -> !r12 [| v7; ((pl_callable "-" [| v2; k11 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk10 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k13) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk14 alt) alt
 | None -> !r12 [| v8; ((pl_callable "-" [| v1; k15 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk14 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k16) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk17 alt) alt
 | None -> !r12 [| v9; ((pl_callable "-" [| v0; k18 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk17 alt) alt))) alt) alt) alt) alt) alt

let () = Jit.register "baa35ec9ce857e22496e18093a3e9409" (fun () ->
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install "user" "tak" 4 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
