[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* triple(18,12,6) *)
let k2 : plTerm = ((pl_callable "triple" [| (plIntTerm 18); (plIntTerm 12); (plIntTerm 6) |]) :> plTerm)
(* triple(18,12,6) *)
let k3 : plTerm = ((pl_callable "triple" [| (plIntTerm 18); (plIntTerm 12); (plIntTerm 6) |]) :> plTerm)
let k5 : plTerm = (Jit.me_cmp "=<")
let o7 = Jit.op2 "-"
let k8 : is_number = (Jit.num_const (plIntTerm 1))
let k9 : Z.t = (Z.of_string "1")
let k11 : is_number = (Jit.num_const (plIntTerm 1))
let k12 : Z.t = (Z.of_string "1")
let k14 : is_number = (Jit.num_const (plIntTerm 1))
let k15 : Z.t = (Z.of_string "1")



(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Not_int -> None) with
    | Some true -> (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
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
  (let kk4 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk4 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k5 v1) in let n1 = (BasicArithmetic.num ~me:k5 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k5 n1 (<=) n2 then kk4 alt else plFail alt) in general ()))

(* clause 1:  tak(V0,V1,V2,V3):-V9isV0-1,tak(V9,V1,V2,V4),V8isV1-1,tak(V8,V2,V0,V5),V7isV2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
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
  (let kk13 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk10 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) (v2) (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk6 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v0) (v1) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) (v5) (v6) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) k9) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = k8 in o7 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k12) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k11 in o7 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k15) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk13 alt | _ -> flush_wakeups kk13 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k14 in o7 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk13 alt | _ -> flush_wakeups kk13 alt) else plFail alt) in general ()))


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(triple(V1,V2,V3),V0):-tak(V1,V2,V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(triple(V1,V2,V3),V0):-tak(V1,V2,V3,V0). *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(triple(18,12,6)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p1_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(triple(18,12,6)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: triple(18,12,6) *)
  match Jit.match_ground a0 k2 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 ctx cc alt | Ok ->
  p1_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k3 (fun alt -> flush_wakeups (fun alt -> p1_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "7aa89d163e1080df5d637fb7094e3085" (fun () ->
  let batch = "7aa89d163e1080df5d637fb7094e3085" in
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install batch "user" "tak" 4 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
