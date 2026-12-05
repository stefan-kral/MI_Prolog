[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
let k5 : plTerm = (Jit.me_cmp "<")
let k6 : is_number = (Jit.num_const (plIntTerm 10))
let k7 : Z.t = (Z.of_string "10")
(* 1 *)
let k8 : plTerm = (plIntTerm 1)
let o10 = Jit.op2 "-"
let k11 : is_number = (Jit.num_const (plIntTerm 10))
let k12 : Z.t = (Z.of_string "10")
let o14 = Jit.op2 "+"
let m15 = Jit.module_ "user"
(* 1 *)
let k16 : plTerm = (plIntTerm 1)
(* 1 *)
let k17 : plTerm = (plIntTerm 1)
(* 2 *)
let k18 : plTerm = (plIntTerm 2)
(* 2 *)
let k19 : plTerm = (plIntTerm 2)
(* 3 *)
let k20 : plTerm = (plIntTerm 3)
(* 3 *)
let k21 : plTerm = (plIntTerm 3)
(* 4 *)
let k22 : plTerm = (plIntTerm 4)
(* 4 *)
let k23 : plTerm = (plIntTerm 4)
(* 5 *)
let k24 : plTerm = (plIntTerm 5)
(* 5 *)
let k25 : plTerm = (plIntTerm 5)
(* 6 *)
let k26 : plTerm = (plIntTerm 6)
(* 6 *)
let k27 : plTerm = (plIntTerm 6)
(* 7 *)
let k28 : plTerm = (plIntTerm 7)
(* 7 *)
let k29 : plTerm = (plIntTerm 7)
(* 8 *)
let k30 : plTerm = (plIntTerm 8)
(* 8 *)
let k31 : plTerm = (plIntTerm 8)
(* 9 *)
let k32 : plTerm = (plIntTerm 9)
(* 9 *)
let k33 : plTerm = (plIntTerm 9)
let k34 : Z.t = (Z.of_string "9")
let k35 : Z.t = (Z.of_string "8")
let k36 : Z.t = (Z.of_string "7")
let k37 : Z.t = (Z.of_string "6")
let k38 : Z.t = (Z.of_string "5")
let k39 : Z.t = (Z.of_string "4")
let k40 : Z.t = (Z.of_string "3")
let k41 : Z.t = (Z.of_string "2")
let k42 : Z.t = (Z.of_string "1")
let k44 : plTerm = (Jit.me_cmp "=\\=")
let k46 : plTerm = (Jit.me_cmp "=\\=")
let k48 : plTerm = (Jit.me_cmp "=\\=")
let k50 : plTerm = (Jit.me_cmp "=\\=")
let k52 : plTerm = (Jit.me_cmp "=\\=")
let k54 : plTerm = (Jit.me_cmp "=\\=")
let k56 : plTerm = (Jit.me_cmp "=\\=")
let k58 : plTerm = (Jit.me_cmp "=\\=")
let k60 : plTerm = (Jit.me_cmp "=\\=")
let k62 : plTerm = (Jit.me_cmp "=\\=")
let k64 : plTerm = (Jit.me_cmp "=\\=")
let k66 : plTerm = (Jit.me_cmp "=\\=")
let k68 : plTerm = (Jit.me_cmp "=\\=")
let k70 : plTerm = (Jit.me_cmp "=\\=")
let k72 : plTerm = (Jit.me_cmp "=\\=")
let k74 : plTerm = (Jit.me_cmp "=\\=")
let k76 : plTerm = (Jit.me_cmp "=\\=")
let k78 : plTerm = (Jit.me_cmp "=\\=")
let k80 : plTerm = (Jit.me_cmp "=\\=")
let k82 : plTerm = (Jit.me_cmp "=\\=")
let k84 : plTerm = (Jit.me_cmp "=\\=")
let k86 : plTerm = (Jit.me_cmp "=\\=")
let k88 : plTerm = (Jit.me_cmp "=\\=")
let k90 : plTerm = (Jit.me_cmp "=\\=")
let k92 : plTerm = (Jit.me_cmp "=\\=")
(* 0 *)
let k93 : plTerm = (plIntTerm 0)
(* 0 *)
let k94 : plTerm = (plIntTerm 0)
let k96 : plTerm = (Jit.me_cmp "=\\=")
(* 0 *)
let k97 : plTerm = (plIntTerm 0)
(* 0 *)
let k98 : plTerm = (plIntTerm 0)
(* 1 *)
let k99 : plTerm = (plIntTerm 1)
(* 1 *)
let k100 : plTerm = (plIntTerm 1)
(* 2 *)
let k101 : plTerm = (plIntTerm 2)
(* 2 *)
let k102 : plTerm = (plIntTerm 2)
(* 3 *)
let k103 : plTerm = (plIntTerm 3)
(* 3 *)
let k104 : plTerm = (plIntTerm 3)
(* 4 *)
let k105 : plTerm = (plIntTerm 4)
(* 4 *)
let k106 : plTerm = (plIntTerm 4)
(* 5 *)
let k107 : plTerm = (plIntTerm 5)
(* 5 *)
let k108 : plTerm = (plIntTerm 5)
(* 6 *)
let k109 : plTerm = (plIntTerm 6)
(* 6 *)
let k110 : plTerm = (plIntTerm 6)
(* 7 *)
let k111 : plTerm = (plIntTerm 7)
(* 7 *)
let k112 : plTerm = (plIntTerm 7)
(* 8 *)
let k113 : plTerm = (plIntTerm 8)
(* 8 *)
let k114 : plTerm = (plIntTerm 8)
(* 9 *)
let k115 : plTerm = (plIntTerm 9)
(* 9 *)
let k116 : plTerm = (plIntTerm 9)
let k117 : Z.t = (Z.of_string "9")
let k118 : Z.t = (Z.of_string "8")
let k119 : Z.t = (Z.of_string "7")
let k120 : Z.t = (Z.of_string "6")
let k121 : Z.t = (Z.of_string "5")
let k122 : Z.t = (Z.of_string "4")
let k123 : Z.t = (Z.of_string "3")
let k124 : Z.t = (Z.of_string "2")
let k125 : Z.t = (Z.of_string "1")
let k126 : Z.t = (Z.of_string "0")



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
  (let kk13 = (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> (let kk9 = (fun alt ->
      (if pl_unify v4 k8 ctx alt then cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v5) k12) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = k11 in o10 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt) in general ()))) alt1 in (let kk4 = (fun _ -> scc_prune alt1; let alt = alt1 in (let kk3 = (fun alt ->
      (if pl_unify v4 k2 ctx alt then cc alt else plFail alt)) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v5) k7) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk4 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k6 in let n1 = (BasicArithmetic.num ~me:k5 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k5 n1 (<) n2 then kk4 alt else plFail alt) in general ())))) in (match (try Some (Z.add (Z.add (Jit.int_of v0) (Jit.int_of v1)) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk13 alt | _ -> flush_wakeups kk13 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o14 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o14 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk13 alt | _ -> flush_wakeups kk13 alt) else plFail alt) in general ()))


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
  | `Int z -> if Z.equal z k42 then p2_c0 a0 ctx cc alt else if Z.equal z k41 then p2_c1 a0 ctx cc alt else if Z.equal z k40 then p2_c2 a0 ctx cc alt else if Z.equal z k39 then p2_c3 a0 ctx cc alt else if Z.equal z k38 then p2_c4 a0 ctx cc alt else if Z.equal z k37 then p2_c5 a0 ctx cc alt else if Z.equal z k36 then p2_c6 a0 ctx cc alt else if Z.equal z k35 then p2_c7 a0 ctx cc alt else if Z.equal z k34 then p2_c8 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  leftdigit(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k16 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  p2_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k17 (fun alt -> flush_wakeups (fun alt -> p2_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  leftdigit(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k18 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 ctx cc alt | Ok ->
  p2_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k19 (fun alt -> flush_wakeups (fun alt -> p2_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  leftdigit(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k20 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 ctx cc alt | Ok ->
  p2_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k21 (fun alt -> flush_wakeups (fun alt -> p2_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  leftdigit(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k22 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 ctx cc alt | Ok ->
  p2_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k23 (fun alt -> flush_wakeups (fun alt -> p2_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  leftdigit(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: 5 *)
  match Jit.match_atomic a0 k24 with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 ctx cc alt | Ok ->
  p2_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k25 (fun alt -> flush_wakeups (fun alt -> p2_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  leftdigit(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k26 with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 ctx cc alt | Ok ->
  p2_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k27 (fun alt -> flush_wakeups (fun alt -> p2_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  leftdigit(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: 7 *)
  match Jit.match_atomic a0 k28 with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 ctx cc alt | Ok ->
  p2_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k29 (fun alt -> flush_wakeups (fun alt -> p2_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  leftdigit(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k30 with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 ctx cc alt | Ok ->
  p2_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k31 (fun alt -> flush_wakeups (fun alt -> p2_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  leftdigit(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: 9 *)
  match Jit.match_atomic a0 k32 with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 ctx cc alt | Ok ->
  p2_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k33 (fun alt -> flush_wakeups (fun alt -> p2_c8_body ctx cc alt) alt) alt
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
  | `Int z -> if Z.equal z k126 then p5_c0 a0 ctx cc alt else if Z.equal z k125 then p5_c1 a0 ctx cc alt else if Z.equal z k124 then p5_c2 a0 ctx cc alt else if Z.equal z k123 then p5_c3 a0 ctx cc alt else if Z.equal z k122 then p5_c4 a0 ctx cc alt else if Z.equal z k121 then p5_c5 a0 ctx cc alt else if Z.equal z k120 then p5_c6 a0 ctx cc alt else if Z.equal z k119 then p5_c7 a0 ctx cc alt else if Z.equal z k118 then p5_c8 a0 ctx cc alt else if Z.equal z k117 then p5_c9 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  digit(0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k97 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 ctx cc alt | Ok ->
  p5_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k98 (fun alt -> flush_wakeups (fun alt -> p5_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  digit(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k99 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 ctx cc alt | Ok ->
  p5_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k100 (fun alt -> flush_wakeups (fun alt -> p5_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  digit(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k101 with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 ctx cc alt | Ok ->
  p5_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k102 (fun alt -> flush_wakeups (fun alt -> p5_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  digit(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k103 with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 ctx cc alt | Ok ->
  p5_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k104 (fun alt -> flush_wakeups (fun alt -> p5_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  digit(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k105 with
  | Fail -> plFail alt | Slow -> p5_c4_slow a0 ctx cc alt | Ok ->
  p5_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k106 (fun alt -> flush_wakeups (fun alt -> p5_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  digit(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c5_slow a0 ctx cc alt | [] ->
  (* arg 1: 5 *)
  match Jit.match_atomic a0 k107 with
  | Fail -> plFail alt | Slow -> p5_c5_slow a0 ctx cc alt | Ok ->
  p5_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k108 (fun alt -> flush_wakeups (fun alt -> p5_c5_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  digit(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c6_slow a0 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k109 with
  | Fail -> plFail alt | Slow -> p5_c6_slow a0 ctx cc alt | Ok ->
  p5_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k110 (fun alt -> flush_wakeups (fun alt -> p5_c6_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  digit(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c7_slow a0 ctx cc alt | [] ->
  (* arg 1: 7 *)
  match Jit.match_atomic a0 k111 with
  | Fail -> plFail alt | Slow -> p5_c7_slow a0 ctx cc alt | Ok ->
  p5_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c7_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k112 (fun alt -> flush_wakeups (fun alt -> p5_c7_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  digit(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c8_slow a0 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k113 with
  | Fail -> plFail alt | Slow -> p5_c8_slow a0 ctx cc alt | Ok ->
  p5_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c8_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k114 (fun alt -> flush_wakeups (fun alt -> p5_c8_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  digit(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c9_slow a0 ctx cc alt | [] ->
  (* arg 1: 9 *)
  match Jit.match_atomic a0 k115 with
  | Fail -> plFail alt | Slow -> p5_c9_slow a0 ctx cc alt | Ok ->
  p5_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c9_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k116 (fun alt -> flush_wakeups (fun alt -> p5_c9_body ctx cc alt) alt) alt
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk95 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k94) (v4) (v5) (v6) (v10) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk91 = (fun alt ->
      (let kk89 = (fun alt ->
      (let kk87 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v8) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk85 = (fun alt ->
      (let kk83 = (fun alt ->
      (let kk81 = (fun alt ->
      (let kk79 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v10) (v7) (v8) (v5) (v9) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk77 = (fun alt ->
      (let kk75 = (fun alt ->
      (let kk73 = (fun alt ->
      (let kk71 = (fun alt ->
      (let kk69 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v5) (v3) (v7) (v0) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk67 = (fun alt ->
      (let kk65 = (fun alt ->
      (let kk63 = (fun alt ->
      (let kk61 = (fun alt ->
      (let kk59 = (fun alt ->
      (let kk57 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk55 = (fun alt ->
      (let kk53 = (fun alt ->
      (let kk51 = (fun alt ->
      (let kk49 = (fun alt ->
      (let kk47 = (fun alt ->
      (let kk45 = (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v2) (v3) (v2) { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk43 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k44 v4) in let n1 = (BasicArithmetic.num ~me:k44 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k44 n1 (<>) n2 then kk43 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk45 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k46 v5) in let n1 = (BasicArithmetic.num ~me:k46 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k46 n1 (<>) n2 then kk45 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk47 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k48 v6) in let n1 = (BasicArithmetic.num ~me:k48 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k48 n1 (<>) n2 then kk47 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk49 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k50 v7) in let n1 = (BasicArithmetic.num ~me:k50 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k50 n1 (<>) n2 then kk49 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk51 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k52 v8) in let n1 = (BasicArithmetic.num ~me:k52 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k52 n1 (<>) n2 then kk51 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk53 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k54 v3) in let n1 = (BasicArithmetic.num ~me:k54 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k54 n1 (<>) n2 then kk53 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk55 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k56 v1) in let n1 = (BasicArithmetic.num ~me:k56 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k56 n1 (<>) n2 then kk55 alt else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk57 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k58 v4) in let n1 = (BasicArithmetic.num ~me:k58 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k58 n1 (<>) n2 then kk57 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk59 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k60 v5) in let n1 = (BasicArithmetic.num ~me:k60 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k60 n1 (<>) n2 then kk59 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk61 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k62 v6) in let n1 = (BasicArithmetic.num ~me:k62 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k62 n1 (<>) n2 then kk61 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk63 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k64 v7) in let n1 = (BasicArithmetic.num ~me:k64 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k64 n1 (<>) n2 then kk63 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk65 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k66 v8) in let n1 = (BasicArithmetic.num ~me:k66 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k66 n1 (<>) n2 then kk65 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk67 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k68 v3) in let n1 = (BasicArithmetic.num ~me:k68 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k68 n1 (<>) n2 then kk67 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk69 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k70 v4) in let n1 = (BasicArithmetic.num ~me:k70 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k70 n1 (<>) n2 then kk69 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk71 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k72 v5) in let n1 = (BasicArithmetic.num ~me:k72 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k72 n1 (<>) n2 then kk71 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk73 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k74 v6) in let n1 = (BasicArithmetic.num ~me:k74 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k74 n1 (<>) n2 then kk73 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk75 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k76 v7) in let n1 = (BasicArithmetic.num ~me:k76 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k76 n1 (<>) n2 then kk75 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v8)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk77 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k78 v8) in let n1 = (BasicArithmetic.num ~me:k78 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k78 n1 (<>) n2 then kk77 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk79 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k80 v4) in let n1 = (BasicArithmetic.num ~me:k80 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k80 n1 (<>) n2 then kk79 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk81 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k82 v5) in let n1 = (BasicArithmetic.num ~me:k82 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k82 n1 (<>) n2 then kk81 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk83 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k84 v6) in let n1 = (BasicArithmetic.num ~me:k84 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k84 n1 (<>) n2 then kk83 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v7)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk85 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k86 v7) in let n1 = (BasicArithmetic.num ~me:k86 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k86 n1 (<>) n2 then kk85 alt else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk87 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k88 v4) in let n1 = (BasicArithmetic.num ~me:k88 v7) in
  if BasicArithmetic.pl0_TEST_2 ~me:k88 n1 (<>) n2 then kk87 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk89 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k90 v5) in let n1 = (BasicArithmetic.num ~me:k90 v7) in
  if BasicArithmetic.pl0_TEST_2 ~me:k90 n1 (<>) n2 then kk89 alt else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v6)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk91 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k92 v6) in let n1 = (BasicArithmetic.num ~me:k92 v7) in
  if BasicArithmetic.pl0_TEST_2 ~me:k92 n1 (<>) n2 then kk91 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then kk95 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k96 v5) in let n1 = (BasicArithmetic.num ~me:k96 v4) in
  if BasicArithmetic.pl0_TEST_2 ~me:k96 n1 (<>) n2 then kk95 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)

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
  (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m15; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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

let () = Jit.register "8a6bad5c436d2578ea3b644f6510c326" (fun () ->
  let batch = "8a6bad5c436d2578ea3b644f6510c326" in
  Jit.install batch "user" "sumdigit" 5 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "leftdigit" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "top" 0 (fun args ctx cc alt -> p3  ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "digit" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
