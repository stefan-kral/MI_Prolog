[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* triple(18,12,6) *)
let k2 : plTerm = (`CompoundN ("triple", (Obj.magic ((`Int (Z.of_int (18)) : plTerm), (`Int (Z.of_int (12)) : plTerm), (`Int (Z.of_int (6)) : plTerm)) : plTerm array)) : plTerm)
let o4 = Jit.op2 "-"



(* ==========================================================================
   user:tak/4

   %% clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3.
   %% clause 1:  tak(V0,V1,V2,V3):-V9 is V0-1,tak(V9,V1,V2,V4),V8 is V1-1,tak(V8,V2,V0,V5),V7 is V2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (match !pending_wakeups with _ :: _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c <= 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)
    | Some false -> p2_c1 a0 a1 a2 a3 ctx cc alt
    | None -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  tak(V0,V1,V2,V3):-V0=<V1,!,V2=V3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 a3 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk3 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V2=V3 => inline_unify *)
      (if pl_unify v2 v3 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk3 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk3 alt else plFail alt) in general ()))

(* clause 1:  tak(V0,V1,V2,V3):-V9 is V0-1,tak(V9,V1,V2,V4),V8 is V1-1,tak(V8,V2,V0,V5),V7 is V2-1,tak(V7,V0,V1,V6),tak(V4,V5,V6,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 a3 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in 
  (* jit: V9 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V9,V1,V2,V4) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is V1-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V8,V2,V0,V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) (v2) (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V2-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.sub (Jit.int_of v2) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tak(V7,V0,V1,V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v0) (v1) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tak(V4,V5,V6,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) (v5) (v6) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(triple(V1,V2,V3),V0):-tak(V1,V2,V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("triple", 3) -> p0_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(triple(V1,V2,V3),V0):-tak(V1,V2,V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: triple(V1,V2,V3) *)
  let st, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("triple", xs) when Array.length xs = 3 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        (Ok, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "triple" [| v1; v2; v3 |]) :> plTerm); (Ok, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "triple" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v2 v3 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "triple" [| v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v2 v3 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v2 v3 v0 (ctx:pl_context) cc alt =
  (* jit: tak(V1,V2,V3,V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
  let[@local] slow () = p1_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: triple(18,12,6) *)
  match Jit.match_ground a0 k2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k2 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "b69de930226bfa0d1708fe517196a472" (fun () ->
  let batch = "b69de930226bfa0d1708fe517196a472" in
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install batch "user" "tak" 4 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
