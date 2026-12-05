[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
(* 0 *)
let k3 : plTerm = (plIntTerm 0)
let o20 = Jit.op2 "//"
let k21 : is_number = (Jit.num_const (plIntTerm 10))
let o23 = Jit.op2 "mod"
let k24 : is_number = (Jit.num_const (plIntTerm 10))
let k28 : is_number = (Jit.num_const (plIntTerm 10))
let k30 : is_number = (Jit.num_const (plIntTerm 10))
let o32 = Jit.op2 "+"
let o33 = Jit.op2 "*"
(* 2 *)
let k34 : plTerm = (plIntTerm 2)
(* 2 *)
let k35 : plTerm = (plIntTerm 2)
(* 4 *)
let k36 : plTerm = (plIntTerm 4)
(* 4 *)
let k37 : plTerm = (plIntTerm 4)
(* 6 *)
let k38 : plTerm = (plIntTerm 6)
(* 6 *)
let k39 : plTerm = (plIntTerm 6)
(* 8 *)
let k40 : plTerm = (plIntTerm 8)
(* 8 *)
let k41 : plTerm = (plIntTerm 8)
let k42 : Z.t = (Z.of_string "8")
let k43 : Z.t = (Z.of_string "6")
let k44 : Z.t = (Z.of_string "4")
let k45 : Z.t = (Z.of_string "2")
(* 1 *)
let k46 : plTerm = (plIntTerm 1)
(* 1 *)
let k47 : plTerm = (plIntTerm 1)
(* 3 *)
let k48 : plTerm = (plIntTerm 3)
(* 3 *)
let k49 : plTerm = (plIntTerm 3)
(* 5 *)
let k50 : plTerm = (plIntTerm 5)
(* 5 *)
let k51 : plTerm = (plIntTerm 5)
(* 7 *)
let k52 : plTerm = (plIntTerm 7)
(* 7 *)
let k53 : plTerm = (plIntTerm 7)
(* 9 *)
let k54 : plTerm = (plIntTerm 9)
(* 9 *)
let k55 : plTerm = (plIntTerm 9)
let k56 : Z.t = (Z.of_string "9")
let k57 : Z.t = (Z.of_string "7")
let k58 : Z.t = (Z.of_string "5")
let k59 : Z.t = (Z.of_string "3")
let k60 : Z.t = (Z.of_string "1")
(* 0 *)
let k61 : plTerm = (plIntTerm 0)
(* 0 *)
let k62 : plTerm = (plIntTerm 0)
(* 2 *)
let k63 : plTerm = (plIntTerm 2)
(* 2 *)
let k64 : plTerm = (plIntTerm 2)
(* 4 *)
let k65 : plTerm = (plIntTerm 4)
(* 4 *)
let k66 : plTerm = (plIntTerm 4)
(* 6 *)
let k67 : plTerm = (plIntTerm 6)
(* 6 *)
let k68 : plTerm = (plIntTerm 6)
(* 8 *)
let k69 : plTerm = (plIntTerm 8)
(* 8 *)
let k70 : plTerm = (plIntTerm 8)
let k71 : Z.t = (Z.of_string "8")
let k72 : Z.t = (Z.of_string "6")
let k73 : Z.t = (Z.of_string "4")
let k74 : Z.t = (Z.of_string "2")
let k75 : Z.t = (Z.of_string "0")
(* 0 *)
let k77 : plTerm = (plIntTerm 0)
(* 0 *)
let k78 : plTerm = (plIntTerm 0)
(* 0 *)
let k79 : plTerm = (plIntTerm 0)
(* 0 *)
let k80 : plTerm = (plIntTerm 0)
(* 0 *)
let k81 : plTerm = (plIntTerm 0)
(* 0 *)
let k82 : plTerm = (plIntTerm 0)
(* 0 *)
let k83 : plTerm = (plIntTerm 0)
let k85 : is_number = (Jit.num_const (plIntTerm 10))
let k87 : is_number = (Jit.num_const (plIntTerm 10))
(* 0 *)
let k89 : plTerm = (plIntTerm 0)
(* 0 *)
let k90 : plTerm = (plIntTerm 0)
(* 0 *)
let k91 : plTerm = (plIntTerm 0)
(* 0 *)
let k92 : plTerm = (plIntTerm 0)
let k94 : is_number = (Jit.num_const (plIntTerm 10))
let k96 : is_number = (Jit.num_const (plIntTerm 10))
let k99 : is_number = (Jit.num_const (plIntTerm 10))
let k101 : is_number = (Jit.num_const (plIntTerm 10))



(* ==========================================================================
   user:lefteven/1

   %% clause 0:  lefteven(2).
   %% clause 1:  lefteven(4).
   %% clause 2:  lefteven(6).
   %% clause 3:  lefteven(8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc (plPushAlt (fun alt -> p2_c2 a0 ctx cc (plPushAlt (fun alt -> p2_c3 a0 ctx cc alt) alt)) alt)) alt)
  | `Int z -> if Z.equal z k45 then p2_c0 a0 ctx cc alt else if Z.equal z k44 then p2_c1 a0 ctx cc alt else if Z.equal z k43 then p2_c2 a0 ctx cc alt else if Z.equal z k42 then p2_c3 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  lefteven(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k34 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  p2_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k35 (fun alt -> flush_wakeups (fun alt -> p2_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  lefteven(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k36 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 ctx cc alt | Ok ->
  p2_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k37 (fun alt -> flush_wakeups (fun alt -> p2_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  lefteven(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k38 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 ctx cc alt | Ok ->
  p2_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k39 (fun alt -> flush_wakeups (fun alt -> p2_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  lefteven(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k40 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 ctx cc alt | Ok ->
  p2_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k41 (fun alt -> flush_wakeups (fun alt -> p2_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:odd/1

   %% clause 0:  odd(1).
   %% clause 1:  odd(3).
   %% clause 2:  odd(5).
   %% clause 3:  odd(7).
   %% clause 4:  odd(9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc (plPushAlt (fun alt -> p4_c2 a0 ctx cc (plPushAlt (fun alt -> p4_c3 a0 ctx cc (plPushAlt (fun alt -> p4_c4 a0 ctx cc alt) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z k60 then p4_c0 a0 ctx cc alt else if Z.equal z k59 then p4_c1 a0 ctx cc alt else if Z.equal z k58 then p4_c2 a0 ctx cc alt else if Z.equal z k57 then p4_c3 a0 ctx cc alt else if Z.equal z k56 then p4_c4 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  odd(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k46 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 ctx cc alt | Ok ->
  p4_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k47 (fun alt -> flush_wakeups (fun alt -> p4_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  odd(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k48 with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 ctx cc alt | Ok ->
  p4_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k49 (fun alt -> flush_wakeups (fun alt -> p4_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  odd(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 5 *)
  match Jit.match_atomic a0 k50 with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 ctx cc alt | Ok ->
  p4_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k51 (fun alt -> flush_wakeups (fun alt -> p4_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  odd(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 7 *)
  match Jit.match_atomic a0 k52 with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 ctx cc alt | Ok ->
  p4_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k53 (fun alt -> flush_wakeups (fun alt -> p4_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  odd(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: 9 *)
  match Jit.match_atomic a0 k54 with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 ctx cc alt | Ok ->
  p4_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k55 (fun alt -> flush_wakeups (fun alt -> p4_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:even/1

   %% clause 0:  even(0).
   %% clause 1:  even(2).
   %% clause 2:  even(4).
   %% clause 3:  even(6).
   %% clause 4:  even(8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc (plPushAlt (fun alt -> p5_c1 a0 ctx cc (plPushAlt (fun alt -> p5_c2 a0 ctx cc (plPushAlt (fun alt -> p5_c3 a0 ctx cc (plPushAlt (fun alt -> p5_c4 a0 ctx cc alt) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z k75 then p5_c0 a0 ctx cc alt else if Z.equal z k74 then p5_c1 a0 ctx cc alt else if Z.equal z k73 then p5_c2 a0 ctx cc alt else if Z.equal z k72 then p5_c3 a0 ctx cc alt else if Z.equal z k71 then p5_c4 a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  even(0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k61 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 ctx cc alt | Ok ->
  p5_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k62 (fun alt -> flush_wakeups (fun alt -> p5_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  even(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k63 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 ctx cc alt | Ok ->
  p5_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k64 (fun alt -> flush_wakeups (fun alt -> p5_c1_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  even(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k65 with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 ctx cc alt | Ok ->
  p5_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k66 (fun alt -> flush_wakeups (fun alt -> p5_c2_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  even(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k67 with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 ctx cc alt | Ok ->
  p5_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k68 (fun alt -> flush_wakeups (fun alt -> p5_c3_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  even(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k69 with
  | Fail -> plFail alt | Slow -> p5_c4_slow a0 ctx cc alt | Ok ->
  p5_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k70 (fun alt -> flush_wakeups (fun alt -> p5_c4_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c4_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:zero/1

   %% clause 0:  zero([]).
   %% clause 1:  zero([0|V0]):-zero(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 ctx cc alt
  | #is_CONS -> p6_c1 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  zero([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 ctx cc alt | Ok ->
  p6_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> flush_wakeups (fun alt -> p6_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  zero([0|V0]):-zero(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: [0|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h76 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.match_atomic h76 k77 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k78 v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 ctx cc alt | Ok ->
  p6_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k79 v0) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:mult/4

   %% clause 0:  mult([],V0,V1,[V3,V2]):-V3isV1mod 10,V2isV1//10.
   %% clause 1:  mult([V1|V0],V2,V3,[V5|V4]):-V7isV1*V2+V3,V5isV7mod 10,V6isV7//10,mult(V0,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p1_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  mult([],V0,V1,[V3,V2]):-V3isV1mod 10,V2isV1//10. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V3,V2] *)
  let st, v3, v2 = match pl_deref a3 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t25 = tail_of_CONS c in
        let st, v2 = match pl_deref t25 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t26 = tail_of_CONS c in
              match Jit.match_atomic t26 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p1_c0_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v3 (Jit.cons v2 Jit.nil)) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (let kk22 = (fun alt ->
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k21 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k24 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt))

(* clause 1:  mult([V1|V0],V2,V3,[V5|V4]):-V7isV1*V2+V3,V5isV7mod 10,V6isV7//10,mult(V0,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V5|V4] *)
  let st, v5, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        let v5 = head_of_CONS c and v4 = tail_of_CONS c in
        (Ok, v5, v4)
    | `V _ as v ->
        let v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p1_c1_body v1 v0 v2 v3 v5 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v5 v4) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 v2 v3 v5 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 v2 v3 v5 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (let kk31 = (fun alt ->
      (let kk29 = (fun alt ->
      (let kk27 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v7) in let n2 = k28 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk27 alt | _ -> flush_wakeups kk27 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v7) in let n2 = k30 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt))) in (match (try Some (Z.add (Z.mul (Jit.int_of v1) (Jit.int_of v2)) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o33 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt) in general ()))


(* ==========================================================================
   user:mult/3

   %% clause 0:  mult(V0,V1,V2):-mult(V0,V1,0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p7_c0 a0 a1 a2 ctx cc alt

(* clause 0:  mult(V0,V1,V2):-mult(V0,V1,0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p7_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (k81) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:sum2/4

   %% clause 0:  sum2([V1|V0],[V3|V2],V4,[V6|V5]):-!,V8isV1+V3+V4,V6isV8mod 10,V7isV8//10,sum2(V0,V2,V7,V5).
   %% clause 1:  sum2([],V0,0,V0):-!.
   %% clause 2:  sum2(V0,[],0,V0):-!.
   %% clause 3:  sum2([],[V1|V0],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3).
   %% clause 4:  sum2([V1|V0],[],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3).
   %% clause 5:  sum2([],[],V0,[V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p10_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p10_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | _ -> p10_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  sum2([V1|V0],[V3|V2],V4,[V6|V5]):-!,V8isV1+V3+V4,V6isV8mod 10,V7isV8//10,sum2(V0,V2,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  (* arg 4: [V6|V5] *)
  let st, v6, v5 = match pl_deref a3 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p10_c0_body v1 v0 v3 v2 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 v4 (fun alt -> Jit.unify a3 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 v3 v2 v4 v6 v5 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 v3 v2 v4 v6 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk88 = (fun alt ->
      (let kk86 = (fun alt ->
      (let kk84 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = k85 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk84 alt | _ -> flush_wakeups kk84 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = k87 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk86 alt | _ -> flush_wakeups kk86 alt) else plFail alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o32 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt) in general ()))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk88 = (fun alt ->
      (let kk86 = (fun alt ->
      (let kk84 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = k85 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk84 alt | _ -> flush_wakeups kk84 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = k87 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk86 alt | _ -> flush_wakeups kk86 alt) else plFail alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o32 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt) in general ()))), cp)))

(* clause 1:  sum2([],V0,0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 0 *)
  match Jit.match_atomic a2 k89 with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p10_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k90 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  sum2(V0,[],0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: 0 *)
  match Jit.match_atomic a2 k91 with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p10_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p10_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 k92 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p10_c2_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  sum2([],[V1|V0],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p10_c3_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> p10_c3_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c3_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk97 = (fun alt ->
      (let kk95 = (fun alt ->
      (let kk93 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k94 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk93 alt | _ -> flush_wakeups kk93 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k96 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt) in general ()))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk97 = (fun alt ->
      (let kk95 = (fun alt ->
      (let kk93 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k94 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk93 alt | _ -> flush_wakeups kk93 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k96 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt) in general ()))), cp)))

(* clause 4:  sum2([V1|V0],[],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p10_c4_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> p10_c4_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c4_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk102 = (fun alt ->
      (let kk100 = (fun alt ->
      (let kk98 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k99 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk98 alt | _ -> flush_wakeups kk98 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k101 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk100 alt | _ -> flush_wakeups kk100 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt) in general ()))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk102 = (fun alt ->
      (let kk100 = (fun alt ->
      (let kk98 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k99 in o23 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk98 alt | _ -> flush_wakeups kk98 alt) else plFail alt))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = k101 in o20 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk100 alt | _ -> flush_wakeups kk100 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o32 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt) in general ()))), cp)))

(* clause 5:  sum2([],[],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c5_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h103 = head_of_CONS c and t104 = tail_of_CONS c in
        match Jit.unify_sync v0 h103 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t104 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p10_c5_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p10_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups (fun alt -> p10_c5_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c5_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:sum2/3

   %% clause 0:  sum2(V0,V1,V2):-sum2(V0,V1,0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p8_c0 a0 a1 a2 ctx cc alt

(* clause 0:  sum2(V0,V1,V2):-sum2(V0,V1,0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (k83) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:crypt/1

   %% clause 0:  crypt([V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14]):-odd(V15),even(V0),even(V1),even(V3),mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]),lefteven(V4),odd(V5),even(V6),even(V7),zero(V18),lefteven(V2),mult([V1,V0,V15],V2,[V10,V9,V8|V17]),lefteven(V8),odd(V9),even(V10),zero(V17),sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]),odd(V11),odd(V12),even(V13),even(V14),zero(V16).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 ctx cc alt
  | #is_CONS -> p0_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  crypt([V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14]):-odd(V15),even(V0),even(V1),even(V3),mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]),lefteven(V4),odd(V5),even(V6),even(V7),zero(V18),lefteven(V2),mult([V1,V0,V15],V2,[V10,V9,V8|V17]),lefteven(V8),odd(V9),even(V10),zero(V17),sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]),odd(V11),odd(V12),even(V13),even(V14),zero(V16). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14] *)
  let st, v15, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v15 = head_of_CONS c and t4 = tail_of_CONS c in
        let st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t4 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t5 = tail_of_CONS c in
              let st, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t5 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t6 = tail_of_CONS c in
                    let st, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t6 with
                      | #is_CONS as c ->
                          (let v2 = head_of_CONS c and t7 = tail_of_CONS c in
                          let st, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t7 with
                            | #is_CONS as c ->
                                (let v3 = head_of_CONS c and t8 = tail_of_CONS c in
                                let st, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t8 with
                                  | #is_CONS as c ->
                                      (let v4 = head_of_CONS c and t9 = tail_of_CONS c in
                                      let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t9 with
                                        | #is_CONS as c ->
                                            (let v5 = head_of_CONS c and t10 = tail_of_CONS c in
                                            let st, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t10 with
                                              | #is_CONS as c ->
                                                  (let v6 = head_of_CONS c and t11 = tail_of_CONS c in
                                                  let st, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t11 with
                                                    | #is_CONS as c ->
                                                        (let v7 = head_of_CONS c and t12 = tail_of_CONS c in
                                                        let st, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t12 with
                                                          | #is_CONS as c ->
                                                              (let v8 = head_of_CONS c and t13 = tail_of_CONS c in
                                                              let st, v9, v10, v11, v12, v13, v14 = match pl_deref t13 with
                                                                | #is_CONS as c ->
                                                                    (let v9 = head_of_CONS c and t14 = tail_of_CONS c in
                                                                    let st, v10, v11, v12, v13, v14 = match pl_deref t14 with
                                                                      | #is_CONS as c ->
                                                                          (let v10 = head_of_CONS c and t15 = tail_of_CONS c in
                                                                          let st, v11, v12, v13, v14 = match pl_deref t15 with
                                                                            | #is_CONS as c ->
                                                                                (let v11 = head_of_CONS c and t16 = tail_of_CONS c in
                                                                                let st, v12, v13, v14 = match pl_deref t16 with
                                                                                  | #is_CONS as c ->
                                                                                      (let v12 = head_of_CONS c and t17 = tail_of_CONS c in
                                                                                      let st, v13, v14 = match pl_deref t17 with
                                                                                        | #is_CONS as c ->
                                                                                            (let v13 = head_of_CONS c and t18 = tail_of_CONS c in
                                                                                            let st, v14 = match pl_deref t18 with
                                                                                              | #is_CONS as c ->
                                                                                                  (let v14 = head_of_CONS c and t19 = tail_of_CONS c in
                                                                                                  match Jit.match_atomic t19 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                                                                                  (Ok, v14))
                                                                                              | `V _ as v ->
                                                                                                  let v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v14 Jit.nil); (Ok, v14)
                                                                                              | `AV _ | `Mut _ -> (Slow, Jit.nil)
                                                                                              | _ -> (Fail, Jit.nil) in
                                                                                            match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                                                                                            (Ok, v13, v14))
                                                                                        | `V _ as v ->
                                                                                            let v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v13 (Jit.cons v14 Jit.nil)); (Ok, v13, v14)
                                                                                        | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                                                                                        | _ -> (Fail, Jit.nil, Jit.nil) in
                                                                                      match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                                                      (Ok, v12, v13, v14))
                                                                                  | `V _ as v ->
                                                                                      let v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))); (Ok, v12, v13, v14)
                                                                                  | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                                                                                  | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
                                                                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                                                (Ok, v11, v12, v13, v14))
                                                                            | `V _ as v ->
                                                                                let v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))); (Ok, v11, v12, v13, v14)
                                                                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                                          (Ok, v10, v11, v12, v13, v14))
                                                                      | `V _ as v ->
                                                                          let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))); (Ok, v10, v11, v12, v13, v14)
                                                                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                                    (Ok, v9, v10, v11, v12, v13, v14))
                                                                | `V _ as v ->
                                                                    let v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))); (Ok, v9, v10, v11, v12, v13, v14)
                                                                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                              (Ok, v8, v9, v10, v11, v12, v13, v14))
                                                          | `V _ as v ->
                                                              let v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))); (Ok, v8, v9, v10, v11, v12, v13, v14)
                                                          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                        (Ok, v7, v8, v9, v10, v11, v12, v13, v14))
                                                    | `V _ as v ->
                                                        let v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))); (Ok, v7, v8, v9, v10, v11, v12, v13, v14)
                                                    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                  match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                                  (Ok, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                              | `V _ as v ->
                                                  let v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))); (Ok, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                              | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                              | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                            match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                            (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                        | `V _ as v ->
                                            let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))); (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                        | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                        | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                      match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                      (Ok, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                  | `V _ as v ->
                                      let v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))); (Ok, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                  | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                  | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                (Ok, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                            | `V _ as v ->
                                let v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))); (Ok, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                      | `V _ as v ->
                          let v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))); (Ok, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                | `V _ as v ->
                    let v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))); (Ok, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))))); (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v15, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
    | `V _ as v ->
        let v15 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v15 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))))); (Ok, v15, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 ctx cc alt | Ok ->
  p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v15 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v15 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))))) (fun alt -> flush_wakeups (fun alt -> p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 (ctx:pl_context) cc alt =
  let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.nil)))) (v3) ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 v18))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.nil)))) (v2) ((Jit.cons v10 (Jit.cons v9 (Jit.cons v8 v17)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 Jit.nil))))) ((Jit.cons k3 (Jit.cons v10 (Jit.cons v9 (Jit.cons v8 Jit.nil))))) ((Jit.cons v14 (Jit.cons v13 (Jit.cons v12 (Jit.cons v11 v16))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-crypt(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-crypt(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p9_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "096307377af6b94af006a551a6e380d9" (fun () ->
  let batch = "096307377af6b94af006a551a6e380d9" in
  Jit.install batch "user" "crypt" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "mult" 4 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "lefteven" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "odd" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "even" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "zero" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "mult" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "sum2" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install batch "user" "sum2" 4 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
