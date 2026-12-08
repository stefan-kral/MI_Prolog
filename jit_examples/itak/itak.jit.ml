[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "call" 1
(* triple(18,12,6) *)
let k3 : plTerm = (`CompoundN ("triple", (Obj.magic ((`Int (Z.of_int (18)) : plTerm), (`Int (Z.of_int (12)) : plTerm), (`Int (Z.of_int (6)) : plTerm)) : plTerm array)) : plTerm)



(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(triple(V1,V2,V3),V0):-call(tak(V1,V2,V3,V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(triple(V1,V2,V3),V0):-call(tak(V1,V2,V3,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: triple(V1,V2,V3) *)
  let st, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("triple", xs) when Array.length xs = 3 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        (Ok, v1, v2, v3)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "triple" [| v1; v2; v3 |]) :> plTerm); (Ok, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "triple" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v2 v3 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "triple" [| v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v2 v3 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v2 v3 v0 (ctx:pl_context) cc alt =
  (* jit: call(tak(V1,V2,V3,V0)) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v1; v2; v3; v0 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(triple(18,12,6)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p1_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p1_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(triple(18,12,6)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: triple(18,12,6) *)
  match Jit.match_ground a0 k3 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 ctx cc alt | Ok ->
  p1_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k3 (fun alt -> flush_wakeups (fun alt -> p1_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-call(V0=<V1),!,call(V2=V3).
   %% clause 1:  tak(V0,V1,V2,V3):-call(V9 is V0-1),call(tak(V9,V1,V2,V4)),call(V8 is V1-1),call(tak(V8,V2,V0,V5)),call(V7 is V2-1),call(tak(V7,V0,V1,V6)),call(tak(V4,V5,V6,V3)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  tak(V0,V1,V2,V3):-call(V0=<V1),!,call(V2=V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p2_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: call(V0=<V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=<" [| v0; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: call(V2=V3) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=" [| v2; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: call(V2=V3) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "=" [| v2; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 1:  tak(V0,V1,V2,V3):-call(V9 is V0-1),call(tak(V9,V1,V2,V4)),call(V8 is V1-1),call(tak(V8,V2,V0,V5)),call(V7 is V2-1),call(tak(V7,V0,V1,V6)),call(tak(V4,V5,V6,V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p2_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: call(V9 is V0-1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v9; ((pl_callable "-" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: call(tak(V9,V1,V2,V4)) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v9; v1; v2; v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: call(V8 is V1-1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v8; ((pl_callable "-" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: call(tak(V8,V2,V0,V5)) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v8; v2; v0; v5 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: call(V7 is V2-1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "is" [| v7; ((pl_callable "-" [| v2; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: call(tak(V7,V0,V1,V6)) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v7; v0; v1; v6 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: call(tak(V4,V5,V6,V3)) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "tak" [| v4; v5; v6; v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

let () = Jit.register "e2213f4f87538e3904c8f74f898af687" (fun () ->
  let batch = "e2213f4f87538e3904c8f74f898af687" in
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install batch "user" "tak" 4 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
