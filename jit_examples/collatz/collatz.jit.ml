[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let o3 = Jit.op2 "//"
let o4 = Jit.op2 "+"
let o6 = Jit.op2 "mod"
let o7 = Jit.op2 "*"



(* ==========================================================================
   user:steps/3

   %% clause 0:  steps(1,V0,V0):-!.
   %% clause 1:  steps(V0,V1,V2):-V0 mod 2=:=0,!,V4 is V1+1,V3 is V0//2,steps(V3,V4,V2).
   %% clause 2:  steps(V0,V1,V2):-V4 is V1+1,V3 is 3*V0+1,steps(V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_eq (Jit.z_floormod (Jit.int_of v0) (Z.of_int (2))) (Z.of_int (0)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)
    | false -> p0_c2 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)))) alt) in Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p0_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_eq (Jit.z_floormod (Jit.int_of v0) (Z.of_int (2))) (Z.of_int (0)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)
    | false -> p0_c2 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)))) alt)
  | `Int z -> (let[@local] dflt () = (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_eq (Jit.z_floormod (Jit.int_of v0) (Z.of_int (2))) (Z.of_int (0)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)
    | false -> p0_c2 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt))) in if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (1) -> p0_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_eq (Jit.z_floormod (Jit.int_of v0) (Z.of_int (2))) (Z.of_int (0)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)
    | false -> p0_c2 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)))) alt) | _ -> dflt ())
    else dflt ())
  | _ -> (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_eq (Jit.z_floormod (Jit.int_of v0) (Z.of_int (2))) (Z.of_int (0)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)
    | false -> p0_c2 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  steps(1,V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok1 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok1 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p0_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  steps(V0,V1,V2):-V0 mod 2=:=0,!,V4 is V1+1,V3 is V0//2,steps(V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk5 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is V0//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (2)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)), cp)))) in (* jit: V0 mod 2=:=0 => inline_compare(int_fast_path) *)
      (match Jit.z_eq (Jit.z_floormod (Jit.int_of v0) (Z.of_int (2))) (Z.of_int (0)) with
 | true -> kk5 alt | false -> plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v0) in let n2 = (`Int (Z.of_int (2)) : is_number) in o6 ~me:k__Arith_EQ_2 n1 n2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then kk5 alt else plFail alt) in general ()))

(* clause 2:  steps(V0,V1,V2):-V4 is V1+1,V3 is 3*V0+1,steps(V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p0_c2_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V4 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v1) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v1 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: V3 is 3*V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_add (Jit.z_mul (Z.of_int (3)) (Jit.int_of v0)) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (`Int (Z.of_int (3)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o7 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: steps(V3,V4,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)


(* ==========================================================================
   user:better/6

   %% clause 0:  better(V0,V1,V2,V3,V0,V2):-V0>V1,!.
   %% clause 1:  better(V0,V1,V2,V3,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  better(V0,V1,V2,V3,V0,V2):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V0 *)
  match Jit.unify_sync v0 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v0 alt
     && Jit.unify_b a5 v2 alt
  then flush_wakeups (fun alt -> p1_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk8 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk8 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v0 v1 then kk8 alt else plFail alt)))

(* clause 1:  better(V0,V1,V2,V3,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v1 alt
     && Jit.unify_b a5 v3 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:longest/6

   %% clause 0:  longest(V0,V1,V2,V3,V2,V3):-V0>V1,!.
   %% clause 1:  longest(V0,V1,V2,V3,V4,V5):-steps(V0,0,V9),V6 is V0+1,better(V9,V3,V0,V2,V8,V7),longest(V6,V1,V7,V8,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  longest(V0,V1,V2,V3,V2,V3):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v2 alt
     && Jit.unify_b a5 v3 alt
  then flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk9 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v0 v1 then kk9 alt else plFail alt)))

(* clause 1:  longest(V0,V1,V2,V3,V4,V5):-steps(V0,0,V9),V6 is V0+1,better(V9,V3,V0,V2,V8,V7),longest(V6,V1,V7,V8,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p2_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
  then flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) in 
  (* jit: steps(V0,0,V9) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) ((`Int (Z.of_int (0)) : plTerm)) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o4 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: better(V9,V3,V0,V2,V8,V7) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v9) (v3) (v0) (v2) (v8) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: longest(V6,V1,V7,V8,V4,V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v6) (v1) (v7) (v8) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V2,best(V1,V0)):-longest(1,V2,1,0,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V2,best(V1,V0)):-longest(1,V2,1,0,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: best(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("best", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "best" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "best" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v2 alt
     && Jit.unify_b a1 ((pl_callable "best" [| v1; v0 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p3_c0_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: longest(1,V2,1,0,V1,V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 ((`Int (Z.of_int (1)) : plTerm)) (v2) ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (0)) : plTerm)) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(100000).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Int (Z.of_int (100000)) : plTerm); p4_c0_k a0 ctx cc alt)
  | #is_var -> p4_c0 a0 ctx cc alt
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (100000) -> p4_c0_k a0 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  data(100000). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 ctx cc alt in
  (* arg 1: 100000 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (100000)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (100000)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 100000 *)
and p4_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (100000)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

let () = Jit.register "68b849d5a0d08462593410d519c26583" (fun () ->
  let batch = "68b849d5a0d08462593410d519c26583" in
  Jit.install batch "user" "steps" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "better" 6 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "longest" 6 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  ())
