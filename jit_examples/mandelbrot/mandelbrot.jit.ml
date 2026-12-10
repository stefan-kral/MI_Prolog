[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let o2 = Jit.op2 "+"
let o3 = Jit.op2 "//"
let o4 = Jit.op2 "*"
let o8 = Jit.op2 "-"
let r10 = Jit.find_ref "user" "sub_atom" 5
let o11 = Jit.op2 "min"
(* grid(78,36,200) *)
let k12 : plTerm = (`CompoundN ("grid", (Obj.magic ((`Int (Z.of_int (78)) : plTerm), (`Int (Z.of_int (36)) : plTerm), (`Int (Z.of_int (200)) : plTerm)) : plTerm array)) : plTerm)



(* ==========================================================================
   user:iter/7

   %% clause 0:  iter(V0,V1,V2,V3,V4,V4,V4):-!.
   %% clause 1:  iter(V0,V1,V2,V3,V4,V5,V6):-V11 is V0*V0//4096,V10 is V1*V1//4096,(V11+V10>16384->V6=V4;V8 is 2*V0*V1//4096+V3,V7 is V11-V10+V2,V9 is V4+1,iter(V7,V8,V2,V3,V9,V5,V6)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  iter(V0,V1,V2,V3,V4,V4,V4):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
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
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V4 *)
  match Jit.unify_sync v4 a6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v4 alt
  then flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  iter(V0,V1,V2,V3,V4,V5,V6):-V11 is V0*V0//4096,V10 is V1*V1//4096,(V11+V10>16384->V6=V4;V8 is 2*V0*V1//4096+V3,V7 is V11-V10+V2,V9 is V4+1,iter(V7,V8,V2,V3,V9,V5,V6)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p4_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
  then flush_wakeups (fun alt -> p4_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v9 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (* jit: V11 is V0*V0//4096 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Jit.int_of v0)) (Z.of_int (4096))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o4 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (4096)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V10 is V1*V1//4096 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v1) (Jit.int_of v1)) (Z.of_int (4096))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o4 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (4096)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: -> => sync_ite(test) -- semidet condition: no choicepoint *)
      (if (match Jit.z_gt (Jit.z_add (Jit.int_of v11) (Jit.int_of v10)) (Z.of_int (16384)) with r -> r | exception Jit.Not_int -> (let n2 = (`Int (Z.of_int (16384)) : is_number) in let n1 = (let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v11) in let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v10) in o2 ~me:k__Arith_GT_2 n1 n2) in BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2)) then (* jit: V6=V4 => inline_unify *)
      (if pl_unify v6 v4 ctx alt then cc alt else plFail alt)
      else (let kk9 = (fun alt ->
      (let kk7 = (fun alt ->
      (let kk6 = (fun alt ->
      (* jit: iter(V7,V8,V2,V3,V9,V5,V6) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v7) (v8) (v2) (v3) (v9) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9 is V4+1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.int_of v4) (Z.of_int (1))) with
 | z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o2 Jit.me_is v4 (`Int (Z.of_int (1)) : plTerm)) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt)))) in (* jit: V7 is V11-V10+V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.z_sub (Jit.int_of v11) (Jit.int_of v10)) (Jit.int_of v2)) with
 | z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk7 alt | _ -> flush_wakeups kk7 alt) else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v11) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v10) in o8 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk7 alt | _ -> flush_wakeups kk7 alt) else plFail alt) in general ()))) in (* jit: V8 is 2*V0*V1//4096+V3 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.z_tdiv (Jit.z_mul (Jit.z_mul (Z.of_int (2)) (Jit.int_of v0)) (Jit.int_of v1)) (Z.of_int (4096))) (Jit.int_of v3)) with
 | z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (let n1 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o4 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o4 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (4096)) : is_number) in o3 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt) in general ())))) alt)) alt)


(* ==========================================================================
   user:cols/7

   %% clause 0:  cols(V0,V0,V1,V2,V3,V4,V4):-!.
   %% clause 1:  cols(V0,V1,V2,V3,V4,V5,V6):-V10 is -8602+12288*V0//V2,iter(0,0,V10,V3,0,V4,V9),V8 is V5+V9,V7 is V0+1,cols(V7,V1,V2,V3,V4,V8,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  cols(V0,V0,V1,V2,V3,V4,V4):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V4 *)
  match Jit.unify_sync v4 a6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v4 alt
  then flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  cols(V0,V1,V2,V3,V4,V5,V6):-V10 is -8602+12288*V0//V2,iter(0,0,V10,V3,0,V4,V9),V8 is V5+V9,V7 is V0+1,cols(V7,V1,V2,V3,V4,V8,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
  then flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (* jit: V10 is -8602+12288*V0//V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (Jit.z_add (Z.of_int (-8602)) (Jit.z_tdiv (Jit.z_mul (Z.of_int (12288)) (Jit.int_of v0)) (Jit.int_of v2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (-8602)) : is_number) in let n2 = (let n1 = (let n1 = (`Int (Z.of_int (12288)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o4 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o3 ~me:Jit.me_is n1 n2) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: iter(0,0,V10,V3,0,V4,V9) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 ((`Int (Z.of_int (0)) : plTerm)) ((`Int (Z.of_int (0)) : plTerm)) (v10) (v3) ((`Int (Z.of_int (0)) : plTerm)) (v4) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is V5+V9 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (Jit.z_add (Jit.int_of v5) (Jit.int_of v9)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is v5 v9)) :> plTerm)) in
      (fun alt ->
      (* jit: V7 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: cols(V7,V1,V2,V3,V4,V8,V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v1) (v2) (v3) (v4) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:rows/7

   %% clause 0:  rows(V0,V0,V1,V2,V3,V4,V4):-!.
   %% clause 1:  rows(V0,V1,V2,V3,V4,V5,V6):-V9 is -4915+9830*V0//V3,cols(0,V2,V2,V9,V4,V5,V8),V7 is V0+1,rows(V7,V1,V2,V3,V4,V8,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  rows(V0,V0,V1,V2,V3,V4,V4):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V4 *)
  match Jit.unify_sync v4 a6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v4 alt
  then flush_wakeups (fun alt -> p0_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  rows(V0,V1,V2,V3,V4,V5,V6):-V9 is -4915+9830*V0//V3,cols(0,V2,V2,V9,V4,V5,V8),V7 is V0+1,rows(V7,V1,V2,V3,V4,V8,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p0_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
  then flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: V9 is -4915+9830*V0//V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (Jit.z_add (Z.of_int (-4915)) (Jit.z_tdiv (Jit.z_mul (Z.of_int (9830)) (Jit.int_of v0)) (Jit.int_of v3))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (-4915)) : is_number) in let n2 = (let n1 = (let n1 = (`Int (Z.of_int (9830)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o4 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o3 ~me:Jit.me_is n1 n2) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: cols(0,V2,V2,V9,V4,V5,V8) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 ((`Int (Z.of_int (0)) : plTerm)) (v2) (v2) (v9) (v4) (v5) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: rows(V7,V1,V2,V3,V4,V8,V6) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v7) (v1) (v2) (v3) (v4) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(grid(V1,V2,V3),V0):-rows(0,V2,V1,V2,V3,0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("grid", 3) -> p1_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(grid(V1,V2,V3),V0):-rows(0,V2,V1,V2,V3,0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 ctx cc alt in
  (* arg 1: grid(V1,V2,V3) *)
  let st, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("grid", xs) when Array.length xs = 3 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        (Ok, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "grid" [| v1; v2; v3 |]) :> plTerm); (Ok, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "grid" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v2 v3 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 ((pl_callable "grid" [| v1; v2; v3 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p1_c0_body v1 v2 v3 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v2 v3 v0 (ctx:pl_context) cc alt =
  (* jit: rows(0,V2,V1,V2,V3,0,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 ((`Int (Z.of_int (0)) : plTerm)) (v2) (v1) (v2) (v3) ((`Int (Z.of_int (0)) : plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:shade/3

   %% clause 0:  shade(V0,V0,@):-!.
   %% clause 1:  shade(V0,V1,V2):-V3 is min(V0//2,9),sub_atom(' .:-=+*#%$',V3,1,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  shade(V0,V0,@):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: @ *)
  (match pl_deref a2 with
   | `Atom a -> if a == "@" || Stdlib.String.equal a "@" then p5_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "@" : plTerm); p5_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Atom "@" : plTerm) alt
  then flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  shade(V0,V1,V2):-V3 is min(V0//2,9),sub_atom(' .:-=+*#%$',V3,1,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p5_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: V3 is min(V0//2,9) => inline_is(general,let_bound) -- result is a first occurrence *)
      (let v3 = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (2)) : is_number) in o3 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (9)) : is_number) in o11 ~me:Jit.me_is n1 n2)) :> plTerm) in
      (fun alt ->
      (* jit: sub_atom(' .:-=+*#%$',V3,1,V4,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| (`Atom " .:-=+*#%$" : plTerm); v3; (`Int (Z.of_int (1)) : plTerm); v4; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:show_cols/4

   %% clause 0:  show_cols(V0,V0,V1,V2):-!.
   %% clause 1:  show_cols(V0,V1,V2,V3):-V7 is -8602+12288*V0//V1,iter(0,0,V7,V2,0,V3,V6),shade(V6,V3,V5),put_char(V5),V4 is V0+1,show_cols(V4,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  show_cols(V0,V0,V1,V2):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  show_cols(V0,V1,V2,V3):-V7 is -8602+12288*V0//V1,iter(0,0,V7,V2,0,V3,V6),shade(V6,V3,V5),put_char(V5),V4 is V0+1,show_cols(V4,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p8_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p8_c1_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in 
  (* jit: V7 is -8602+12288*V0//V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_add (Z.of_int (-8602)) (Jit.z_tdiv (Jit.z_mul (Z.of_int (12288)) (Jit.int_of v0)) (Jit.int_of v1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (-8602)) : is_number) in let n2 = (let n1 = (let n1 = (`Int (Z.of_int (12288)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o4 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o3 ~me:Jit.me_is n1 n2) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: iter(0,0,V7,V2,0,V3,V6) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 ((`Int (Z.of_int (0)) : plTerm)) ((`Int (Z.of_int (0)) : plTerm)) (v7) (v2) ((`Int (Z.of_int (0)) : plTerm)) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: shade(V6,V3,V5) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk13 = (fun alt ->
      (* jit: V4 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: show_cols(V4,V1,V2,V3) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v4) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: put_char(V5) => positional_det(plDx__put_char_1) *)
      (plDx__put_char_1 (v5) (ctx_in m1 ctx) alt; (match !pending_wakeups with [] -> kk13 alt | _ -> flush_wakeups kk13 alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:show_rows/4

   %% clause 0:  show_rows(V0,V0,V1,V2):-!.
   %% clause 1:  show_rows(V0,V1,V2,V3):-V5 is -4915+9830*V0//V1,show_cols(0,V2,V5,V3),nl,V4 is V0+1,show_rows(V4,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  show_rows(V0,V0,V1,V2):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p3_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
  then flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  show_rows(V0,V1,V2,V3):-V5 is -4915+9830*V0//V1,show_cols(0,V2,V5,V3),nl,V4 is V0+1,show_rows(V4,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p3_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p3_c1_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: V5 is -4915+9830*V0//V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_add (Z.of_int (-4915)) (Jit.z_tdiv (Jit.z_mul (Z.of_int (9830)) (Jit.int_of v0)) (Jit.int_of v1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (-4915)) : is_number) in let n2 = (let n1 = (let n1 = (`Int (Z.of_int (9830)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o4 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o3 ~me:Jit.me_is n1 n2) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: show_cols(0,V2,V5,V3) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((`Int (Z.of_int (0)) : plTerm)) (v2) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (* jit: V4 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: show_rows(V4,V1,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: nl => positional_det(plDx__nl_0) *)
      (plDx__nl_0  (ctx_in m1 ctx) alt; (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt)))) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(grid(78,36,200)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("grid", 3) -> p6_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(grid(78,36,200)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 ctx cc alt in
  (* arg 1: grid(78,36,200) *)
  match Jit.match_ground a0 k12 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 k12 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:mandel_show/0

   %% clause 0:  mandel_show:-data(grid(V1,V0,V2)),show_rows(0,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow  ctx cc alt | [] ->
  (* jit: entry => no_indexing -- arity 0 *)
      p7_c0  ctx cc alt

(* clause 0:  mandel_show:-data(grid(V1,V0,V2)),show_rows(0,V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 (ctx:pl_context) cc alt =
  p7_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p7_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  (* jit: data(grid(V1,V0,V2)) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "grid" [| v1; v0; v2 |]) :> plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: show_rows(0,V0,V1,V2) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 ((`Int (Z.of_int (0)) : plTerm)) (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let () = Jit.register "2af5aa2a78f7da7bd2428daa48ad32b6" (fun () ->
  let batch = "2af5aa2a78f7da7bd2428daa48ad32b6" in
  Jit.install batch "user" "rows" 7 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "cols" 7 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "show_rows" 4 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "iter" 7 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "shade" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "mandel_show" 0 (fun args ctx cc alt -> p7  ctx cc alt);
  Jit.install batch "user" "show_cols" 4 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
