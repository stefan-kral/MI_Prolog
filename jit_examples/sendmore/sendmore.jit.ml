[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
let k4 : Z.t = (Z.of_string "10")
(* 10 *)
let k6 : plTerm = (plIntTerm 10)
let s7 = Jit.find_semidet "user" "<" 2
(* 1 *)
let k8 : plTerm = (plIntTerm 1)
let k9 : Z.t = (Z.of_string "10")
(* 10 *)
let k11 : plTerm = (plIntTerm 10)
let m12 = Jit.module_ "user"
let r13 = Jit.find_ref "user" "is" 2
(* 1 *)
let k15 : plTerm = (plIntTerm 1)
(* 1 *)
let k16 : plTerm = (plIntTerm 1)
(* 2 *)
let k17 : plTerm = (plIntTerm 2)
(* 2 *)
let k18 : plTerm = (plIntTerm 2)
(* 3 *)
let k19 : plTerm = (plIntTerm 3)
(* 3 *)
let k20 : plTerm = (plIntTerm 3)
(* 4 *)
let k21 : plTerm = (plIntTerm 4)
(* 4 *)
let k22 : plTerm = (plIntTerm 4)
(* 5 *)
let k23 : plTerm = (plIntTerm 5)
(* 5 *)
let k24 : plTerm = (plIntTerm 5)
(* 6 *)
let k25 : plTerm = (plIntTerm 6)
(* 6 *)
let k26 : plTerm = (plIntTerm 6)
(* 7 *)
let k27 : plTerm = (plIntTerm 7)
(* 7 *)
let k28 : plTerm = (plIntTerm 7)
(* 8 *)
let k29 : plTerm = (plIntTerm 8)
(* 8 *)
let k30 : plTerm = (plIntTerm 8)
(* 9 *)
let k31 : plTerm = (plIntTerm 9)
(* 9 *)
let k32 : plTerm = (plIntTerm 9)
let k33 : Z.t = (Z.of_string "9")
let k34 : Z.t = (Z.of_string "8")
let k35 : Z.t = (Z.of_string "7")
let k36 : Z.t = (Z.of_string "6")
let k37 : Z.t = (Z.of_string "5")
let k38 : Z.t = (Z.of_string "4")
let k39 : Z.t = (Z.of_string "3")
let k40 : Z.t = (Z.of_string "2")
let k41 : Z.t = (Z.of_string "1")
let s43 = Jit.find_semidet "user" "=\\=" 2
(* 0 *)
let k68 : plTerm = (plIntTerm 0)
(* 0 *)
let k69 : plTerm = (plIntTerm 0)
(* 0 *)
let k71 : plTerm = (plIntTerm 0)
(* 0 *)
let k72 : plTerm = (plIntTerm 0)
(* 1 *)
let k73 : plTerm = (plIntTerm 1)
(* 1 *)
let k74 : plTerm = (plIntTerm 1)
(* 2 *)
let k75 : plTerm = (plIntTerm 2)
(* 2 *)
let k76 : plTerm = (plIntTerm 2)
(* 3 *)
let k77 : plTerm = (plIntTerm 3)
(* 3 *)
let k78 : plTerm = (plIntTerm 3)
(* 4 *)
let k79 : plTerm = (plIntTerm 4)
(* 4 *)
let k80 : plTerm = (plIntTerm 4)
(* 5 *)
let k81 : plTerm = (plIntTerm 5)
(* 5 *)
let k82 : plTerm = (plIntTerm 5)
(* 6 *)
let k83 : plTerm = (plIntTerm 6)
(* 6 *)
let k84 : plTerm = (plIntTerm 6)
(* 7 *)
let k85 : plTerm = (plIntTerm 7)
(* 7 *)
let k86 : plTerm = (plIntTerm 7)
(* 8 *)
let k87 : plTerm = (plIntTerm 8)
(* 8 *)
let k88 : plTerm = (plIntTerm 8)
(* 9 *)
let k89 : plTerm = (plIntTerm 9)
(* 9 *)
let k90 : plTerm = (plIntTerm 9)
let k91 : Z.t = (Z.of_string "9")
let k92 : Z.t = (Z.of_string "8")
let k93 : Z.t = (Z.of_string "7")
let k94 : Z.t = (Z.of_string "6")
let k95 : Z.t = (Z.of_string "5")
let k96 : Z.t = (Z.of_string "4")
let k97 : Z.t = (Z.of_string "3")
let k98 : Z.t = (Z.of_string "2")
let k99 : Z.t = (Z.of_string "1")
let k100 : Z.t = (Z.of_string "0")



(* ==========================================================================
   user:sumdigit/5

   %% clause 0:  sumdigit(V0,V1,V2,V3,V4):-V5isV0+V1+V2,(V5<10->V3=V5,V4=0;V3isV5-10,V4=1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  sumdigit(V0,V1,V2,V3,V4):-V5isV0+V1+V2,(V5<10->V3=V5,V4=0;V3isV5-10,V4=1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk14 = (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> (let kk10 = (fun alt ->
      (if pl_unify v4 k8 ctx alt then cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v5) k9) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt
 | None -> !r13 [| v3; ((pl_callable "-" [| v5; k11 |]) :> plTerm) |] { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk10 alt) alt))) alt1 in (let kk5 = (fun _ -> scc_prune alt1; let alt = alt1 in (let kk3 = (fun alt ->
      (if pl_unify v4 k2 ctx alt then cc alt else plFail alt)) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v5) k4) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk5 alt else plFail alt
 | None -> (if s7 [| v5; k6 |] ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))))) in (match (try Some (Z.add (Z.add (Jit.int_of v0) (Jit.int_of v1)) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk14 alt | _ -> flush_wakeups kk14 alt) else plFail alt
 | None -> !r13 [| v5; ((pl_callable "+" [| ((pl_callable "+" [| v0; v1 |]) :> plTerm); v2 |]) :> plTerm) |] { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk14 alt) alt))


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
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc (plPushAlt (fun alt -> p2_c2 a0 ctx cc (plPushAlt (fun alt -> p2_c3 a0 ctx cc (plPushAlt (fun alt -> p2_c4 a0 ctx cc (plPushAlt (fun alt -> p2_c5 a0 ctx cc (plPushAlt (fun alt -> p2_c6 a0 ctx cc (plPushAlt (fun alt -> p2_c7 a0 ctx cc (plPushAlt (fun alt -> p2_c8 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z k41 then p2_c0 a0 ctx cc alt else if Z.equal z k40 then p2_c1 a0 ctx cc alt else if Z.equal z k39 then p2_c2 a0 ctx cc alt else if Z.equal z k38 then p2_c3 a0 ctx cc alt else if Z.equal z k37 then p2_c4 a0 ctx cc alt else if Z.equal z k36 then p2_c5 a0 ctx cc alt else if Z.equal z k35 then p2_c6 a0 ctx cc alt else if Z.equal z k34 then p2_c7 a0 ctx cc alt else if Z.equal z k33 then p2_c8 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  leftdigit(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k15 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  p2_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k16 (fun alt -> flush_wakeups (fun alt -> p2_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  leftdigit(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k17 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 ctx cc alt | Ok ->
  p2_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k18 (fun alt -> flush_wakeups (fun alt -> p2_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  leftdigit(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k19 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 ctx cc alt | Ok ->
  p2_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k20 (fun alt -> flush_wakeups (fun alt -> p2_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  leftdigit(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k21 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 ctx cc alt | Ok ->
  p2_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k22 (fun alt -> flush_wakeups (fun alt -> p2_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  leftdigit(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: 5 *)
  match Jit.match_atomic a0 k23 with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 ctx cc alt | Ok ->
  p2_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k24 (fun alt -> flush_wakeups (fun alt -> p2_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  leftdigit(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k25 with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 ctx cc alt | Ok ->
  p2_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k26 (fun alt -> flush_wakeups (fun alt -> p2_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  leftdigit(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: 7 *)
  match Jit.match_atomic a0 k27 with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 ctx cc alt | Ok ->
  p2_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k28 (fun alt -> flush_wakeups (fun alt -> p2_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  leftdigit(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k29 with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 ctx cc alt | Ok ->
  p2_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k30 (fun alt -> flush_wakeups (fun alt -> p2_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  leftdigit(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: 9 *)
  match Jit.match_atomic a0 k31 with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 ctx cc alt | Ok ->
  p2_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k32 (fun alt -> flush_wakeups (fun alt -> p2_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c8_body (ctx:pl_context) cc alt =
  cc alt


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
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc (plPushAlt (fun alt -> p5_c1 a0 ctx cc (plPushAlt (fun alt -> p5_c2 a0 ctx cc (plPushAlt (fun alt -> p5_c3 a0 ctx cc (plPushAlt (fun alt -> p5_c4 a0 ctx cc (plPushAlt (fun alt -> p5_c5 a0 ctx cc (plPushAlt (fun alt -> p5_c6 a0 ctx cc (plPushAlt (fun alt -> p5_c7 a0 ctx cc (plPushAlt (fun alt -> p5_c8 a0 ctx cc (plPushAlt (fun alt -> p5_c9 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z k100 then p5_c0 a0 ctx cc alt else if Z.equal z k99 then p5_c1 a0 ctx cc alt else if Z.equal z k98 then p5_c2 a0 ctx cc alt else if Z.equal z k97 then p5_c3 a0 ctx cc alt else if Z.equal z k96 then p5_c4 a0 ctx cc alt else if Z.equal z k95 then p5_c5 a0 ctx cc alt else if Z.equal z k94 then p5_c6 a0 ctx cc alt else if Z.equal z k93 then p5_c7 a0 ctx cc alt else if Z.equal z k92 then p5_c8 a0 ctx cc alt else if Z.equal z k91 then p5_c9 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  digit(0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k71 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 ctx cc alt | Ok ->
  p5_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k72 (fun alt -> flush_wakeups (fun alt -> p5_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  digit(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k73 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 ctx cc alt | Ok ->
  p5_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k74 (fun alt -> flush_wakeups (fun alt -> p5_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  digit(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k75 with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 ctx cc alt | Ok ->
  p5_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k76 (fun alt -> flush_wakeups (fun alt -> p5_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  digit(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k77 with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 ctx cc alt | Ok ->
  p5_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k78 (fun alt -> flush_wakeups (fun alt -> p5_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  digit(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k79 with
  | Fail -> plFail alt | Slow -> p5_c4_slow a0 ctx cc alt | Ok ->
  p5_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k80 (fun alt -> flush_wakeups (fun alt -> p5_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  digit(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: 5 *)
  match Jit.match_atomic a0 k81 with
  | Fail -> plFail alt | Slow -> p5_c5_slow a0 ctx cc alt | Ok ->
  p5_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k82 (fun alt -> flush_wakeups (fun alt -> p5_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  digit(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k83 with
  | Fail -> plFail alt | Slow -> p5_c6_slow a0 ctx cc alt | Ok ->
  p5_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k84 (fun alt -> flush_wakeups (fun alt -> p5_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  digit(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: 7 *)
  match Jit.match_atomic a0 k85 with
  | Fail -> plFail alt | Slow -> p5_c7_slow a0 ctx cc alt | Ok ->
  p5_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k86 (fun alt -> flush_wakeups (fun alt -> p5_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  digit(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k87 with
  | Fail -> plFail alt | Slow -> p5_c8_slow a0 ctx cc alt | Ok ->
  p5_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k88 (fun alt -> flush_wakeups (fun alt -> p5_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  digit(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: 9 *)
  match Jit.match_atomic a0 k89 with
  | Fail -> plFail alt | Slow -> p5_c9_slow a0 ctx cc alt | Ok ->
  p5_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k90 (fun alt -> flush_wakeups (fun alt -> p5_c9_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c9_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:top/0

   %% clause 0:  top:-digit(V4),digit(V5),V4=\=V5,sumdigit(0,V4,V5,V6,V10),digit(V7),V7=\=V6,V7=\=V5,V7=\=V4,digit(V8),V8=\=V7,V8=\=V6,V8=\=V5,V8=\=V4,sumdigit(V10,V7,V8,V5,V9),digit(V3),V3=\=V8,V3=\=V7,V3=\=V6,V3=\=V5,V3=\=V4,sumdigit(V9,V5,V3,V7,V0),leftdigit(V1),V1=\=V3,V1=\=V8,V1=\=V7,V1=\=V6,V1=\=V5,V1=\=V4,leftdigit(V2),V2=\=V1,V2=\=V3,V2=\=V8,V2=\=V7,V2=\=V6,V2=\=V5,V2=\=V4,sumdigit(V0,V1,V2,V3,V2),fail.
   %% clause 1:  top.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3  (ctx:pl_context) cc alt =
  p3_c0  ctx cc (plPushAlt (fun alt -> p3_c1  ctx cc alt) alt)

(* clause 0:  top:-digit(V4),digit(V5),V4=\=V5,sumdigit(0,V4,V5,V6,V10),digit(V7),V7=\=V6,V7=\=V5,V7=\=V4,digit(V8),V8=\=V7,V8=\=V6,V8=\=V5,V8=\=V4,sumdigit(V10,V7,V8,V5,V9),digit(V3),V3=\=V8,V3=\=V7,V3=\=V6,V3=\=V5,V3=\=V4,sumdigit(V9,V5,V3,V7,V0),leftdigit(V1),V1=\=V3,V1=\=V8,V1=\=V7,V1=\=V6,V1=\=V5,V1=\=V4,leftdigit(V2),V2=\=V1,V2=\=V3,V2=\=V8,V2=\=V7,V2=\=V6,V2=\=V5,V2=\=V4,sumdigit(V0,V1,V2,V3,V2),fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow ctx cc alt | [] ->
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk70 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k69) (v4) (v5) (v6) (v10) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk67 = (fun alt ->
      (let kk66 = (fun alt ->
      (let kk65 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v8) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk64 = (fun alt ->
      (let kk63 = (fun alt ->
      (let kk62 = (fun alt ->
      (let kk61 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v10) (v7) (v8) (v5) (v9) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk60 = (fun alt ->
      (let kk59 = (fun alt ->
      (let kk58 = (fun alt ->
      (let kk57 = (fun alt ->
      (let kk56 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v5) (v3) (v7) (v0) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk55 = (fun alt ->
      (let kk54 = (fun alt ->
      (let kk53 = (fun alt ->
      (let kk52 = (fun alt ->
      (let kk51 = (fun alt ->
      (let kk50 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk49 = (fun alt ->
      (let kk48 = (fun alt ->
      (let kk47 = (fun alt ->
      (let kk46 = (fun alt ->
      (let kk45 = (fun alt ->
      (let kk44 = (fun alt ->
      (let kk42 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v2) (v3) (v2) { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk42 alt else plFail alt
 | None -> (if s43 [| v2; v4 |] ctx alt then (match !pending_wakeups with [] -> kk42 alt | _ -> flush_wakeups kk42 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk44 alt else plFail alt
 | None -> (if s43 [| v2; v5 |] ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk45 alt else plFail alt
 | None -> (if s43 [| v2; v6 |] ctx alt then (match !pending_wakeups with [] -> kk45 alt | _ -> flush_wakeups kk45 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk46 alt else plFail alt
 | None -> (if s43 [| v2; v7 |] ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk47 alt else plFail alt
 | None -> (if s43 [| v2; v8 |] ctx alt then (match !pending_wakeups with [] -> kk47 alt | _ -> flush_wakeups kk47 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk48 alt else plFail alt
 | None -> (if s43 [| v2; v3 |] ctx alt then (match !pending_wakeups with [] -> kk48 alt | _ -> flush_wakeups kk48 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk49 alt else plFail alt
 | None -> (if s43 [| v2; v1 |] ctx alt then (match !pending_wakeups with [] -> kk49 alt | _ -> flush_wakeups kk49 alt) else plFail alt)))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk50 alt else plFail alt
 | None -> (if s43 [| v1; v4 |] ctx alt then (match !pending_wakeups with [] -> kk50 alt | _ -> flush_wakeups kk50 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk51 alt else plFail alt
 | None -> (if s43 [| v1; v5 |] ctx alt then (match !pending_wakeups with [] -> kk51 alt | _ -> flush_wakeups kk51 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk52 alt else plFail alt
 | None -> (if s43 [| v1; v6 |] ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk53 alt else plFail alt
 | None -> (if s43 [| v1; v7 |] ctx alt then (match !pending_wakeups with [] -> kk53 alt | _ -> flush_wakeups kk53 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk54 alt else plFail alt
 | None -> (if s43 [| v1; v8 |] ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk55 alt else plFail alt
 | None -> (if s43 [| v1; v3 |] ctx alt then (match !pending_wakeups with [] -> kk55 alt | _ -> flush_wakeups kk55 alt) else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk56 alt else plFail alt
 | None -> (if s43 [| v3; v4 |] ctx alt then (match !pending_wakeups with [] -> kk56 alt | _ -> flush_wakeups kk56 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk57 alt else plFail alt
 | None -> (if s43 [| v3; v5 |] ctx alt then (match !pending_wakeups with [] -> kk57 alt | _ -> flush_wakeups kk57 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk58 alt else plFail alt
 | None -> (if s43 [| v3; v6 |] ctx alt then (match !pending_wakeups with [] -> kk58 alt | _ -> flush_wakeups kk58 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk59 alt else plFail alt
 | None -> (if s43 [| v3; v7 |] ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk60 alt else plFail alt
 | None -> (if s43 [| v3; v8 |] ctx alt then (match !pending_wakeups with [] -> kk60 alt | _ -> flush_wakeups kk60 alt) else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk61 alt else plFail alt
 | None -> (if s43 [| v8; v4 |] ctx alt then (match !pending_wakeups with [] -> kk61 alt | _ -> flush_wakeups kk61 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk62 alt else plFail alt
 | None -> (if s43 [| v8; v5 |] ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk63 alt else plFail alt
 | None -> (if s43 [| v8; v6 |] ctx alt then (match !pending_wakeups with [] -> kk63 alt | _ -> flush_wakeups kk63 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk64 alt else plFail alt
 | None -> (if s43 [| v8; v7 |] ctx alt then (match !pending_wakeups with [] -> kk64 alt | _ -> flush_wakeups kk64 alt) else plFail alt)))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk65 alt else plFail alt
 | None -> (if s43 [| v7; v4 |] ctx alt then (match !pending_wakeups with [] -> kk65 alt | _ -> flush_wakeups kk65 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk66 alt else plFail alt
 | None -> (if s43 [| v7; v5 |] ctx alt then (match !pending_wakeups with [] -> kk66 alt | _ -> flush_wakeups kk66 alt) else plFail alt)))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk67 alt else plFail alt
 | None -> (if s43 [| v7; v6 |] ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk70 alt else plFail alt
 | None -> (if s43 [| v4; v5 |] ctx alt then (match !pending_wakeups with [] -> kk70 alt | _ -> flush_wakeups kk70 alt) else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  top. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow ctx cc alt | [] ->
  p3_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p3_c1_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-top.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-top. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m12; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "fb3ba39a59253abf6c89811a1bd298a1" (fun () ->
  let batch = "fb3ba39a59253abf6c89811a1bd298a1" in
  Jit.install batch "user" "sumdigit" 5 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "leftdigit" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "top" 0 (fun args ctx cc alt -> p3  ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "digit" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
