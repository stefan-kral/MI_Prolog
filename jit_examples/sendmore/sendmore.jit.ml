[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o5 = Jit.op2 "-"
let o6 = Jit.op2 "+"
let m7 = Jit.module_ "user"



(* ==========================================================================
   user:sumdigit/5

   %% clause 0:  sumdigit(V0,V1,V2,V3,V4):-V5 is V0+V1+V2,(V5<10->V3=V5,V4=0;V3 is V5-10,V4=1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  sumdigit(V0,V1,V2,V3,V4):-V5 is V0+V1+V2,(V5<10->V3=V5,V4=0;V3 is V5-10,V4=1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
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
  p0_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: V5 is V0+V1+V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Z.add (Jit.int_of v0) (Jit.int_of v1)) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o6 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o6 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> (let kk4 = (fun alt ->
      (* jit: V4=1 => inline_unify *)
      (if pl_unify v4 (`Int (Z.of_int (1)) : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V3 is V5-10 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v5) (Z.of_int (10))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (10)) : is_number) in o5 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt) in general ()))) alt1 in (let kk3 = (fun _ -> scc_prune alt1; let alt = alt1 in (let kk2 = (fun alt ->
      (* jit: V4=0 => inline_unify *)
      (if pl_unify v4 (`Int (Z.of_int (0)) : plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk2 alt | _ -> flush_wakeups kk2 alt) else plFail alt))) in (* jit: V5<10 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v5) (Z.of_int (10))) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk3 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (10)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then kk3 alt else plFail alt) in general ())))) alt)


(* ==========================================================================
   user:leftdigit/1

   %% clause 0:  leftdigit(1).
   %% clause 1:  leftdigit(2).
   %% clause 2:  leftdigit(3).
   %% clause 3:  leftdigit(4).
   %% clause 4:  leftdigit(5).
   %% clause 5:  leftdigit(6).
   %% clause 6:  leftdigit(7).
   %% clause 7:  leftdigit(8).
   %% clause 8:  leftdigit(9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc (plPushAlt (fun alt -> p2_c2 a0 ctx cc (plPushAlt (fun alt -> p2_c3 a0 ctx cc (plPushAlt (fun alt -> p2_c4 a0 ctx cc (plPushAlt (fun alt -> p2_c5 a0 ctx cc (plPushAlt (fun alt -> p2_c6 a0 ctx cc (plPushAlt (fun alt -> p2_c7 a0 ctx cc (plPushAlt (fun alt -> p2_c8 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z (Z.of_int (1)) then p2_c0_k a0 ctx cc alt else if Z.equal z (Z.of_int (2)) then p2_c1_k a0 ctx cc alt else if Z.equal z (Z.of_int (3)) then p2_c2_k a0 ctx cc alt else if Z.equal z (Z.of_int (4)) then p2_c3_k a0 ctx cc alt else if Z.equal z (Z.of_int (5)) then p2_c4_k a0 ctx cc alt else if Z.equal z (Z.of_int (6)) then p2_c5_k a0 ctx cc alt else if Z.equal z (Z.of_int (7)) then p2_c6_k a0 ctx cc alt else if Z.equal z (Z.of_int (8)) then p2_c7_k a0 ctx cc alt else if Z.equal z (Z.of_int (9)) then p2_c8_k a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  leftdigit(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 1 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p2_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 1:  leftdigit(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 2 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p2_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c1_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (2)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 2:  leftdigit(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 3 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (3)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (3)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 3 *)
and p2_c2_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c2_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (3)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 3:  leftdigit(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c3_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 4 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4 *)
and p2_c3_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c3_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (4)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 4:  leftdigit(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c4_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 5 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (5)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (5)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 5 *)
and p2_c4_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c4_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (5)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 5:  leftdigit(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c5_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 6 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (6)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (6)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 6 *)
and p2_c5_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c5_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (6)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 6:  leftdigit(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c6 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c6_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 7 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (7)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (7)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 7 *)
and p2_c6_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c6_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (7)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 7:  leftdigit(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c7 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c7_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 8 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (8)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (8)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 8 *)
and p2_c7_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c7_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (8)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 8:  leftdigit(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c8 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c8_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 9 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (9)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (9)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 9 *)
and p2_c8_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c8_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (9)) : plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:digit/1

   %% clause 0:  digit(0).
   %% clause 1:  digit(1).
   %% clause 2:  digit(2).
   %% clause 3:  digit(3).
   %% clause 4:  digit(4).
   %% clause 5:  digit(5).
   %% clause 6:  digit(6).
   %% clause 7:  digit(7).
   %% clause 8:  digit(8).
   %% clause 9:  digit(9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc (plPushAlt (fun alt -> p5_c1 a0 ctx cc (plPushAlt (fun alt -> p5_c2 a0 ctx cc (plPushAlt (fun alt -> p5_c3 a0 ctx cc (plPushAlt (fun alt -> p5_c4 a0 ctx cc (plPushAlt (fun alt -> p5_c5 a0 ctx cc (plPushAlt (fun alt -> p5_c6 a0 ctx cc (plPushAlt (fun alt -> p5_c7 a0 ctx cc (plPushAlt (fun alt -> p5_c8 a0 ctx cc (plPushAlt (fun alt -> p5_c9 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z (Z.of_int (0)) then p5_c0_k a0 ctx cc alt else if Z.equal z (Z.of_int (1)) then p5_c1_k a0 ctx cc alt else if Z.equal z (Z.of_int (2)) then p5_c2_k a0 ctx cc alt else if Z.equal z (Z.of_int (3)) then p5_c3_k a0 ctx cc alt else if Z.equal z (Z.of_int (4)) then p5_c4_k a0 ctx cc alt else if Z.equal z (Z.of_int (5)) then p5_c5_k a0 ctx cc alt else if Z.equal z (Z.of_int (6)) then p5_c6_k a0 ctx cc alt else if Z.equal z (Z.of_int (7)) then p5_c7_k a0 ctx cc alt else if Z.equal z (Z.of_int (8)) then p5_c8_k a0 ctx cc alt else if Z.equal z (Z.of_int (9)) then p5_c9_k a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  digit(0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 0 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p5_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 1:  digit(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 1 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p5_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c1_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 2:  digit(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c2_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 2 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p5_c2_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c2_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (2)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 3:  digit(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c3_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 3 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (3)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (3)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 3 *)
and p5_c3_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c3_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (3)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 4:  digit(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c4_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 4 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4 *)
and p5_c4_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c4_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (4)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 5:  digit(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c5 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c5_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 5 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (5)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (5)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 5 *)
and p5_c5_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c5_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (5)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 6:  digit(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c6 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c6_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 6 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (6)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (6)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 6 *)
and p5_c6_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c6_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (6)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 7:  digit(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c7 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c7_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 7 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (7)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (7)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 7 *)
and p5_c7_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c7_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (7)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 8:  digit(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c8 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c8_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 8 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (8)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (8)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 8 *)
and p5_c8_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c8_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (8)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 9:  digit(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c9 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c9_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: 9 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (9)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (9)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 9 *)
and p5_c9_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c9_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (9)) : plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:top/0

   %% clause 0:  top:-digit(V4),digit(V5),V4=\=V5,sumdigit(0,V4,V5,V6,V10),digit(V7),V7=\=V6,V7=\=V5,V7=\=V4,digit(V8),V8=\=V7,V8=\=V6,V8=\=V5,V8=\=V4,sumdigit(V10,V7,V8,V5,V9),digit(V3),V3=\=V8,V3=\=V7,V3=\=V6,V3=\=V5,V3=\=V4,sumdigit(V9,V5,V3,V7,V0),leftdigit(V1),V1=\=V3,V1=\=V8,V1=\=V7,V1=\=V6,V1=\=V5,V1=\=V4,leftdigit(V2),V2=\=V1,V2=\=V3,V2=\=V8,V2=\=V7,V2=\=V6,V2=\=V5,V2=\=V4,sumdigit(V0,V1,V2,V3,V2),fail.
   %% clause 1:  top.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3  (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- arity 0 *)
      p3_c0  ctx cc (plPushAlt (fun alt -> p3_c1  ctx cc alt) alt)

(* clause 0:  top:-digit(V4),digit(V5),V4=\=V5,sumdigit(0,V4,V5,V6,V10),digit(V7),V7=\=V6,V7=\=V5,V7=\=V4,digit(V8),V8=\=V7,V8=\=V6,V8=\=V5,V8=\=V4,sumdigit(V10,V7,V8,V5,V9),digit(V3),V3=\=V8,V3=\=V7,V3=\=V6,V3=\=V5,V3=\=V4,sumdigit(V9,V5,V3,V7,V0),leftdigit(V1),V1=\=V3,V1=\=V8,V1=\=V7,V1=\=V6,V1=\=V5,V1=\=V4,leftdigit(V2),V2=\=V1,V2=\=V3,V2=\=V8,V2=\=V7,V2=\=V6,V2=\=V5,V2=\=V4,sumdigit(V0,V1,V2,V3,V2),fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v9 = plFreeVarWithID (id + 4) and v8 = plFreeVarWithID (id + 5) and v7 = plFreeVarWithID (id + 6) and v10 = plFreeVarWithID (id + 7) and v6 = plFreeVarWithID (id + 8) and v5 = plFreeVarWithID (id + 9) and v4 = plFreeVarWithID (id + 10) in 
  (* jit: digit(V4) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: digit(V5) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk33 = (fun alt ->
      (* jit: sumdigit(0,V4,V5,V6,V10) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 ((`Int (Z.of_int (0)) : plTerm)) (v4) (v5) (v6) (v10) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: digit(V7) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk32 = (fun alt ->
      (let kk31 = (fun alt ->
      (let kk30 = (fun alt ->
      (* jit: digit(V8) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v8) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk29 = (fun alt ->
      (let kk28 = (fun alt ->
      (let kk27 = (fun alt ->
      (let kk26 = (fun alt ->
      (* jit: sumdigit(V10,V7,V8,V5,V9) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v10) (v7) (v8) (v5) (v9) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: digit(V3) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk25 = (fun alt ->
      (let kk24 = (fun alt ->
      (let kk23 = (fun alt ->
      (let kk22 = (fun alt ->
      (let kk21 = (fun alt ->
      (* jit: sumdigit(V9,V5,V3,V7,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v5) (v3) (v7) (v0) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: leftdigit(V1) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      (let kk18 = (fun alt ->
      (let kk17 = (fun alt ->
      (let kk16 = (fun alt ->
      (let kk15 = (fun alt ->
      (* jit: leftdigit(V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk14 = (fun alt ->
      (let kk13 = (fun alt ->
      (let kk12 = (fun alt ->
      (let kk11 = (fun alt ->
      (let kk10 = (fun alt ->
      (let kk9 = (fun alt ->
      (let kk8 = (fun alt ->
      (* jit: sumdigit(V0,V1,V2,V3,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v2) (v3) (v2) { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) in (* jit: V2=\=V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk8 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk8 alt else plFail alt) in general ()))) in (* jit: V2=\=V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk9 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk9 alt else plFail alt) in general ()))) in (* jit: V2=\=V6 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk10 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v6) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk10 alt else plFail alt) in general ()))) in (* jit: V2=\=V7 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk11 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk11 alt else plFail alt) in general ()))) in (* jit: V2=\=V8 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk12 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk12 alt else plFail alt) in general ()))) in (* jit: V2=\=V3 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk13 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk13 alt else plFail alt) in general ()))) in (* jit: V2=\=V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk14 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk14 alt else plFail alt) in general ()))) alt) alt else plFail alt)) in (* jit: V1=\=V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk15 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk15 alt else plFail alt) in general ()))) in (* jit: V1=\=V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk16 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk16 alt else plFail alt) in general ()))) in (* jit: V1=\=V6 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk17 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v6) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk17 alt else plFail alt) in general ()))) in (* jit: V1=\=V7 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk18 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk18 alt else plFail alt) in general ()))) in (* jit: V1=\=V8 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk19 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk19 alt else plFail alt) in general ()))) in (* jit: V1=\=V3 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk20 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk20 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V3=\=V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk21 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk21 alt else plFail alt) in general ()))) in (* jit: V3=\=V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk22 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk22 alt else plFail alt) in general ()))) in (* jit: V3=\=V6 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk23 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v6) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk23 alt else plFail alt) in general ()))) in (* jit: V3=\=V7 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk24 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk24 alt else plFail alt) in general ()))) in (* jit: V3=\=V8 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk25 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk25 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V8=\=V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk26 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk26 alt else plFail alt) in general ()))) in (* jit: V8=\=V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk27 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk27 alt else plFail alt) in general ()))) in (* jit: V8=\=V6 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk28 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v6) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk28 alt else plFail alt) in general ()))) in (* jit: V8=\=V7 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk29 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk29 alt else plFail alt) in general ()))) alt) alt else plFail alt)) in (* jit: V7=\=V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk30 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk30 alt else plFail alt) in general ()))) in (* jit: V7=\=V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk31 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk31 alt else plFail alt) in general ()))) in (* jit: V7=\=V6 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk32 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v6) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v7) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk32 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V4=\=V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk33 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v4) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk33 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  top. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow (ctx:pl_context) cc alt =
  flush_wakeups cc alt


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-top.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-top. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: top => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m7; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "ee881c93d17d36c3549b063df5cf03b2" (fun () ->
  let batch = "ee881c93d17d36c3549b063df5cf03b2" in
  Jit.install batch "user" "sumdigit" 5 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "leftdigit" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "top" 0 (fun args ctx cc alt -> p3  ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "digit" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
