[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let o33 = Jit.op2 "//"
let o35 = Jit.op2 "mod"
let o42 = Jit.op2 "+"
let o43 = Jit.op2 "*"



(* ==========================================================================
   user:lefteven/1

   %% clause 0:  lefteven(2).
   %% clause 1:  lefteven(4).
   %% clause 2:  lefteven(6).
   %% clause 3:  lefteven(8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 ctx cc (plPushAlt (fun alt -> p2_c2_slow a0 ctx cc (plPushAlt (fun alt -> p2_c3_slow a0 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); p2_c3_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (6)) : plTerm); p2_c2_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); p2_c1_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); p2_c0_k a0 ctx cc alt)
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc (plPushAlt (fun alt -> p2_c2 a0 ctx cc (plPushAlt (fun alt -> p2_c3 a0 ctx cc alt) alt)) alt)) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (2) -> p2_c0_k a0 ctx cc alt | (4) -> p2_c1_k a0 ctx cc alt | (6) -> p2_c2_k a0 ctx cc alt | (8) -> p2_c3_k a0 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  lefteven(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  (* arg 1: 2 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p2_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (2)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  lefteven(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 ctx cc alt in
  (* arg 1: 4 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4 *)
and p2_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (4)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  lefteven(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 ctx cc alt in
  (* arg 1: 6 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (6)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (6)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 6 *)
and p2_c2_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (6)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  lefteven(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c3_slow a0 ctx cc alt in
  (* arg 1: 8 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (8)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 8 *)
and p2_c3_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (8)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 ctx cc (plPushAlt (fun alt -> p4_c2_slow a0 ctx cc (plPushAlt (fun alt -> p4_c3_slow a0 ctx cc (plPushAlt (fun alt -> p4_c4_slow a0 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (9)) : plTerm); p4_c4_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (7)) : plTerm); p4_c3_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (5)) : plTerm); p4_c2_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (3)) : plTerm); p4_c1_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p4_c0_k a0 ctx cc alt)
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc (plPushAlt (fun alt -> p4_c2 a0 ctx cc (plPushAlt (fun alt -> p4_c3 a0 ctx cc (plPushAlt (fun alt -> p4_c4 a0 ctx cc alt) alt)) alt)) alt)) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (1) -> p4_c0_k a0 ctx cc alt | (3) -> p4_c1_k a0 ctx cc alt | (5) -> p4_c2_k a0 ctx cc alt | (7) -> p4_c3_k a0 ctx cc alt | (9) -> p4_c4_k a0 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  odd(1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 ctx cc alt in
  (* arg 1: 1 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p4_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (1)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  odd(3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 ctx cc alt in
  (* arg 1: 3 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (3)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 3 *)
and p4_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (3)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  odd(5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c2_slow a0 ctx cc alt in
  (* arg 1: 5 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (5)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (5)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 5 *)
and p4_c2_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (5)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  odd(7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c3_slow a0 ctx cc alt in
  (* arg 1: 7 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (7)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (7)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 7 *)
and p4_c3_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (7)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  odd(9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c4_slow a0 ctx cc alt in
  (* arg 1: 9 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (9)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (9)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 9 *)
and p4_c4_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (9)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 ctx cc (plPushAlt (fun alt -> p5_c2_slow a0 ctx cc (plPushAlt (fun alt -> p5_c3_slow a0 ctx cc (plPushAlt (fun alt -> p5_c4_slow a0 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); p5_c4_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (6)) : plTerm); p5_c3_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); p5_c2_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); p5_c1_k a0 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p5_c0_k a0 ctx cc alt)
  | #is_var -> p5_c0 a0 ctx cc (plPushAlt (fun alt -> p5_c1 a0 ctx cc (plPushAlt (fun alt -> p5_c2 a0 ctx cc (plPushAlt (fun alt -> p5_c3 a0 ctx cc (plPushAlt (fun alt -> p5_c4 a0 ctx cc alt) alt)) alt)) alt)) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p5_c0_k a0 ctx cc alt | (2) -> p5_c1_k a0 ctx cc alt | (4) -> p5_c2_k a0 ctx cc alt | (6) -> p5_c3_k a0 ctx cc alt | (8) -> p5_c4_k a0 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  even(0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 ctx cc alt in
  (* arg 1: 0 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p5_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  even(2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 ctx cc alt in
  (* arg 1: 2 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p5_c1_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (2)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  even(4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c2_slow a0 ctx cc alt in
  (* arg 1: 4 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4 *)
and p5_c2_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (4)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  even(6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c3_slow a0 ctx cc alt in
  (* arg 1: 6 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (6)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (6)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 6 *)
and p5_c3_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (6)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  even(8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c4_slow a0 ctx cc alt in
  (* arg 1: 8 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (8)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 8 *)
and p5_c4_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (8)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:zero/1

   %% clause 0:  zero([]).
   %% clause 1:  zero([0|V0]):-zero(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let v0 = plFreshVar () in  let ah = (`Int (Z.of_int (0)) : plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p6_c1_k a0 ah at ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p6_c0_k a0 ctx cc alt)
  | #is_var -> p6_c0 a0 ctx cc (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p6_c0_k a0 ctx cc alt
  | `Cons (ah, at) -> p6_c1_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p6_c1_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p6_c1_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  zero([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 ctx cc alt in
  (* arg 1: [] *)
  (match pl_deref a0 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p6_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  zero([0|V0]):-zero(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 ctx cc alt in
  (* arg 1: [0|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h44 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.match_small_int h44 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0))), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons (`Int (Z.of_int (0)) : plTerm) v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v0 ctx cc alt
(* fast path, the first argument known from the index: [0|V0] *)
and p6_c1_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p6_c1_slow a0 ctx cc alt in
  (* arg 1, head: 0 *)
  let[@local] ok45 () =
  (* arg 1, tail: V0 *)
  let v0 = at in
  p6_c1_body v0 ctx cc alt in
  (match pl_deref ah with
   | `Int y -> if y == (Z.of_int (0)) then ok45 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (Jit.cons (`Int (Z.of_int (0)) : plTerm) v0) alt
  then flush_wakeups (fun alt -> p6_c1_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: zero(V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:mult/4

   %% clause 0:  mult([],V0,V1,[V3,V2]):-V3 is V1 mod 10,V2 is V1//10.
   %% clause 1:  mult([V1|V0],V2,V3,[V5|V4]):-V7 is V1*V2+V3,V5 is V7 mod 10,V6 is V7//10,mult(V0,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p1_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p1_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p1_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p1_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p1_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p1_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  mult([],V0,V1,[V3,V2]):-V3 is V1 mod 10,V2 is V1//10. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok38 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V3,V2] *)
  let st, v3, v2 = match pl_deref a3 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t36 = tail_of_CONS c in
        let st, v2 = match pl_deref t36 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t37 = tail_of_CONS c in
              ((Jit.match_nil t37), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain v (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c0_body v0 v1 v3 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok38 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok38 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p1_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V3,V2] *)
  let st, v3, v2 = match pl_deref a3 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t39 = tail_of_CONS c in
        let st, v2 = match pl_deref t39 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t40 = tail_of_CONS c in
              ((Jit.match_nil t40), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain v (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c0_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 (Jit.cons v3 (Jit.cons v2 Jit.nil)) alt
  then flush_wakeups (fun alt -> p1_c0_body v0 v1 v3 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (let kk34 = (fun alt ->
      (* jit: V2 is V1//10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.int_of v1) (Z.of_int (10))) with
 | z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o33 Jit.me_is v1 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt))) in (* jit: V3 is V1 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v1) (Z.of_int (10))) with
 | z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk34 alt | _ -> flush_wakeups kk34 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v1 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk34 alt | _ -> flush_wakeups kk34 alt) else plFail alt)))

(* clause 1:  mult([V1|V0],V2,V3,[V5|V4]):-V7 is V1*V2+V3,V5 is V7 mod 10,V6 is V7//10,mult(V0,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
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
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c1_body v1 v0 v2 v3 v5 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p1_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p1_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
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
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c1_body v1 v0 v2 v3 v5 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v5 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 (Jit.cons v5 v4) alt
  then flush_wakeups (fun alt -> p1_c1_body v1 v0 v2 v3 v5 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 v2 v3 v5 v4 (ctx:pl_context) cc alt =
  (* jit: V7 is V1*V2+V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_add (Jit.z_mul (Jit.int_of v1) (Jit.int_of v2)) (Jit.int_of v3)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o43 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o42 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk41 = (fun alt ->
      (* jit: V6 is V7//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_tdiv (Jit.int_of v7) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v7 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: mult(V0,V2,V6,V4) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: V5 is V7 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v7) (Z.of_int (10))) with
 | z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk41 alt | _ -> flush_wakeups kk41 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v7 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk41 alt | _ -> flush_wakeups kk41 alt) else plFail alt)))) alt)


(* ==========================================================================
   user:mult/3

   %% clause 0:  mult(V0,V1,V2):-mult(V0,V1,0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p7_c0 a0 a1 a2 ctx cc alt

(* clause 0:  mult(V0,V1,V2):-mult(V0,V1,0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p7_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: mult(V0,V1,0,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) ((`Int (Z.of_int (0)) : plTerm)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:sum2/4

   %% clause 0:  sum2([V1|V0],[V3|V2],V4,[V6|V5]):-!,V8 is V1+V3+V4,V6 is V8 mod 10,V7 is V8//10,sum2(V0,V2,V7,V5).
   %% clause 1:  sum2([],V0,0,V0):-!.
   %% clause 2:  sum2(V0,[],0,V0):-!.
   %% clause 3:  sum2([],[V1|V0],V2,[V4|V3]):-!,V6 is V1+V2,V5 is V6//10,V4 is V6 mod 10,sum2([],V0,V5,V3).
   %% clause 4:  sum2([V1|V0],[],V2,[V4|V3]):-!,V6 is V1+V2,V5 is V6//10,V4 is V6 mod 10,sum2([],V0,V5,V3).
   %% clause 5:  sum2([],[],V0,[V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c1_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5_slow a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v Jit.nil; p10_c5_k a0 a1 a2 a3 ctx cc alt)) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p10_c4_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p10_c3_k a0 a1 a2 a3 ctx cc alt)) alt)) alt) in Jit.bind_plain v Jit.nil; p10_c1_k a0 a1 a2 a3 ctx cc alt)) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p10_c0_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_var -> p10_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p10_c1_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5_k a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)
  | `Cons (ah, at) -> p10_c0_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4_k a0 ah at a1 a2 a3 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p10_c0_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4_k a0 ah at a1 a2 a3 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p10_c0_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4_k a0 ah at a1 a2 a3 ctx cc alt) alt)) alt))
  | _ -> p10_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  sum2([V1|V0],[V3|V2],V4,[V6|V5]):-!,V8 is V1+V3+V4,V6 is V8 mod 10,V7 is V8//10,sum2(V0,V2,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  (* arg 4: [V6|V5] *)
  let st, v6, v5 = match pl_deref a3 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c0_body v1 v0 v3 v2 v4 v6 v5 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p10_c0_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p10_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  (* arg 4: [V6|V5] *)
  let st, v6, v5 = match pl_deref a3 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c0_body v1 v0 v3 v2 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 (Jit.cons v3 v2) alt
     && Jit.unify_b a2 v4 alt
     && Jit.unify_b a3 (Jit.cons v6 v5) alt
  then flush_wakeups (fun alt -> p10_c0_body v1 v0 v3 v2 v4 v6 v5 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 v3 v2 v4 v6 v5 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V8 is V1+V3+V4 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (Jit.z_add (Jit.z_add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o42 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o42 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk46 = (fun alt ->
      (* jit: V7 is V8//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_tdiv (Jit.int_of v8) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v8 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: sum2(V0,V2,V7,V5) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: V6 is V8 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v8) (Z.of_int (10))) with
 | z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v8 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt)))) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V8 is V1+V3+V4 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (Jit.z_add (Jit.z_add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o42 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o42 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk46 = (fun alt ->
      (* jit: V7 is V8//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_tdiv (Jit.int_of v8) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v8 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: sum2(V0,V2,V7,V5) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: V6 is V8 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v8) (Z.of_int (10))) with
 | z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v8 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt)))) alt)), cp)))

(* clause 1:  sum2([],V0,0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok48 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 0 *)
  let[@local] ok47 () =
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c1_body v0 ctx cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then ok47 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok47 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok48 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok48 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p10_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p10_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 0 *)
  let[@local] ok49 () =
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c1_body v0 ctx cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then ok49 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok49 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a3 v0 alt
  then flush_wakeups (fun alt -> p10_c1_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  sum2(V0,[],0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  let[@local] ok51 () =
  (* arg 3: 0 *)
  let[@local] ok50 () =
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c2_body v0 ctx cc alt in
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then ok50 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok50 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Nil _ -> ok51 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok51 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_nil_b a1 alt
     && Jit.unify_b a2 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a3 v0 alt
  then flush_wakeups (fun alt -> p10_c2_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  sum2([],[V1|V0],V2,[V4|V3]):-!,V6 is V1+V2,V5 is V6//10,V4 is V6 mod 10,sum2([],V0,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c3_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok53 () =
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c3_body v1 v0 v2 v4 v3 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok53 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok53 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p10_c3_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p10_c3_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c3_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 (Jit.cons v4 v3) alt
  then flush_wakeups (fun alt -> p10_c3_body v1 v0 v2 v4 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c3_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V6 is V1+V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_add (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o42 Jit.me_is v1 v2)) :> plTerm)) in
      (fun alt ->
      (* jit: V5 is V6//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_tdiv (Jit.int_of v6) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (let kk52 = (fun alt ->
      (* jit: sum2([],V0,V5,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V4 is V6 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v6) (Z.of_int (10))) with
 | z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt)))) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V6 is V1+V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_add (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o42 Jit.me_is v1 v2)) :> plTerm)) in
      (fun alt ->
      (* jit: V5 is V6//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_tdiv (Jit.int_of v6) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (let kk52 = (fun alt ->
      (* jit: sum2([],V0,V5,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V4 is V6 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v6) (Z.of_int (10))) with
 | z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt)))) alt)) alt)), cp)))

(* clause 4:  sum2([V1|V0],[],V2,[V4|V3]):-!,V6 is V1+V2,V5 is V6//10,V4 is V6 mod 10,sum2([],V0,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [] *)
  let[@local] ok55 () =
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c4_body v1 v0 v2 v4 v3 ctx cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok55 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok55 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [V1|V0] *)
and p10_c4_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p10_c4_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [] *)
  let[@local] ok56 () =
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c4_body v1 v0 v2 v4 v3 ctx cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok56 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok56 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_nil_b a1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 (Jit.cons v4 v3) alt
  then flush_wakeups (fun alt -> p10_c4_body v1 v0 v2 v4 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c4_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V6 is V1+V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_add (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o42 Jit.me_is v1 v2)) :> plTerm)) in
      (fun alt ->
      (* jit: V5 is V6//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_tdiv (Jit.int_of v6) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (let kk54 = (fun alt ->
      (* jit: sum2([],V0,V5,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V4 is V6 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v6) (Z.of_int (10))) with
 | z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt)))) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V6 is V1+V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_add (Jit.int_of v1) (Jit.int_of v2)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o42 Jit.me_is v1 v2)) :> plTerm)) in
      (fun alt ->
      (* jit: V5 is V6//10 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_tdiv (Jit.int_of v6) (Z.of_int (10))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o33 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (let kk54 = (fun alt ->
      (* jit: sum2([],V0,V5,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.nil) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V4 is V6 mod 10 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_floormod (Jit.int_of v6) (Z.of_int (10))) with
 | z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o35 Jit.me_is v6 (`Int (Z.of_int (10)) : plTerm)) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt)))) alt)) alt)), cp)))

(* clause 5:  sum2([],[],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c5_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok60 () =
  (* arg 2: [] *)
  let[@local] ok59 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h57 = head_of_CONS c and t58 = tail_of_CONS c in
        match Jit.unify_sync v0 h57 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t58)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok59 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok59 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok60 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok60 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p10_c5_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p10_c5_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: [] *)
  let[@local] ok63 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h61 = head_of_CONS c and t62 = tail_of_CONS c in
        match Jit.unify_sync v0 h61 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t62)
    | `V _ as v ->
        Jit.bind_checked v (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok63 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok63 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_nil_b a1 alt
     && Jit.unify_b a2 v0 alt
     && Jit.unify_b a3 (Jit.cons v0 Jit.nil) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:sum2/3

   %% clause 0:  sum2(V0,V1,V2):-sum2(V0,V1,0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 a1 a2 ctx cc alt

(* clause 0:  sum2(V0,V1,V2):-sum2(V0,V1,0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: sum2(V0,V1,0,V2) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) ((`Int (Z.of_int (0)) : plTerm)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:crypt/1

   %% clause 0:  crypt([V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14]):-odd(V15),even(V0),even(V1),even(V3),mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]),lefteven(V4),odd(V5),even(V6),even(V7),zero(V18),lefteven(V2),mult([V1,V0,V15],V2,[V10,V9,V8|V17]),lefteven(V8),odd(V9),even(V10),zero(V17),sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]),odd(V11),odd(V12),even(V13),even(V14),zero(V16).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let id = Jit.fresh_ids 16 in let v15 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) and v6 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) and v8 = plFreeVarWithID (id + 9) and v9 = plFreeVarWithID (id + 10) and v10 = plFreeVarWithID (id + 11) and v11 = plFreeVarWithID (id + 12) and v12 = plFreeVarWithID (id + 13) and v13 = plFreeVarWithID (id + 14) and v14 = plFreeVarWithID (id + 15) in  let ah = v15 and at = (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))))) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c0_k a0 ah at ctx cc alt)
  | #is_var -> p0_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p0_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  crypt([V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14]):-odd(V15),even(V0),even(V1),even(V3),mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]),lefteven(V4),odd(V5),even(V6),even(V7),zero(V18),lefteven(V2),mult([V1,V0,V15],V2,[V10,V9,V8|V17]),lefteven(V8),odd(V9),even(V10),zero(V17),sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]),odd(V11),odd(V12),even(V13),even(V14),zero(V16). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 ctx cc alt in
  (* arg 1: [V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14] *)
  let st, v15, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v15 = head_of_CONS c and t2 = tail_of_CONS c in
        let st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t2 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t3 = tail_of_CONS c in
              let st, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t3 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t4 = tail_of_CONS c in
                    let st, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t4 with
                      | #is_CONS as c ->
                          (let v2 = head_of_CONS c and t5 = tail_of_CONS c in
                          let st, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t5 with
                            | #is_CONS as c ->
                                (let v3 = head_of_CONS c and t6 = tail_of_CONS c in
                                let st, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t6 with
                                  | #is_CONS as c ->
                                      (let v4 = head_of_CONS c and t7 = tail_of_CONS c in
                                      let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t7 with
                                        | #is_CONS as c ->
                                            (let v5 = head_of_CONS c and t8 = tail_of_CONS c in
                                            let st, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t8 with
                                              | #is_CONS as c ->
                                                  (let v6 = head_of_CONS c and t9 = tail_of_CONS c in
                                                  let st, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t9 with
                                                    | #is_CONS as c ->
                                                        (let v7 = head_of_CONS c and t10 = tail_of_CONS c in
                                                        let st, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t10 with
                                                          | #is_CONS as c ->
                                                              (let v8 = head_of_CONS c and t11 = tail_of_CONS c in
                                                              let st, v9, v10, v11, v12, v13, v14 = match pl_deref t11 with
                                                                | #is_CONS as c ->
                                                                    (let v9 = head_of_CONS c and t12 = tail_of_CONS c in
                                                                    let st, v10, v11, v12, v13, v14 = match pl_deref t12 with
                                                                      | #is_CONS as c ->
                                                                          (let v10 = head_of_CONS c and t13 = tail_of_CONS c in
                                                                          let st, v11, v12, v13, v14 = match pl_deref t13 with
                                                                            | #is_CONS as c ->
                                                                                (let v11 = head_of_CONS c and t14 = tail_of_CONS c in
                                                                                let st, v12, v13, v14 = match pl_deref t14 with
                                                                                  | #is_CONS as c ->
                                                                                      (let v12 = head_of_CONS c and t15 = tail_of_CONS c in
                                                                                      let st, v13, v14 = match pl_deref t15 with
                                                                                        | #is_CONS as c ->
                                                                                            (let v13 = head_of_CONS c and t16 = tail_of_CONS c in
                                                                                            let st, v14 = match pl_deref t16 with
                                                                                              | #is_CONS as c ->
                                                                                                  (let v14 = head_of_CONS c and t17 = tail_of_CONS c in
                                                                                                  ((Jit.match_nil t17), v14))
                                                                                              | `V _ as v ->
                                                                                                  let v14 = plFreshVar () in Jit.bind_plain v (Jit.cons v14 Jit.nil); (Ok, v14)
                                                                                              | `AV _ | `Mut _ -> (Slow, Jit.nil)
                                                                                              | _ -> (Fail, Jit.nil) in
                                                                                            (st, v13, v14))
                                                                                        | `V _ as v ->
                                                                                            let id = Jit.fresh_ids 2 in let v13 = plFreeVarWithID id and v14 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v13 (Jit.cons v14 Jit.nil)); (Ok, v13, v14)
                                                                                        | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                                                                                        | _ -> (Fail, Jit.nil, Jit.nil) in
                                                                                      (st, v12, v13, v14))
                                                                                  | `V _ as v ->
                                                                                      let id = Jit.fresh_ids 3 in let v12 = plFreeVarWithID id and v13 = plFreeVarWithID (id + 1) and v14 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))); (Ok, v12, v13, v14)
                                                                                  | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                                                                                  | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
                                                                                (st, v11, v12, v13, v14))
                                                                            | `V _ as v ->
                                                                                let id = Jit.fresh_ids 4 in let v11 = plFreeVarWithID id and v12 = plFreeVarWithID (id + 1) and v13 = plFreeVarWithID (id + 2) and v14 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))); (Ok, v11, v12, v13, v14)
                                                                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                                          (st, v10, v11, v12, v13, v14))
                                                                      | `V _ as v ->
                                                                          let id = Jit.fresh_ids 5 in let v10 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) and v13 = plFreeVarWithID (id + 3) and v14 = plFreeVarWithID (id + 4) in Jit.bind_plain v (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))); (Ok, v10, v11, v12, v13, v14)
                                                                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                                    (st, v9, v10, v11, v12, v13, v14))
                                                                | `V _ as v ->
                                                                    let id = Jit.fresh_ids 6 in let v9 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v14 = plFreeVarWithID (id + 5) in Jit.bind_plain v (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))); (Ok, v9, v10, v11, v12, v13, v14)
                                                                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                              (st, v8, v9, v10, v11, v12, v13, v14))
                                                          | `V _ as v ->
                                                              let id = Jit.fresh_ids 7 in let v8 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v10 = plFreeVarWithID (id + 2) and v11 = plFreeVarWithID (id + 3) and v12 = plFreeVarWithID (id + 4) and v13 = plFreeVarWithID (id + 5) and v14 = plFreeVarWithID (id + 6) in Jit.bind_plain v (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))); (Ok, v8, v9, v10, v11, v12, v13, v14)
                                                          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                        (st, v7, v8, v9, v10, v11, v12, v13, v14))
                                                    | `V _ as v ->
                                                        let id = Jit.fresh_ids 8 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) and v12 = plFreeVarWithID (id + 5) and v13 = plFreeVarWithID (id + 6) and v14 = plFreeVarWithID (id + 7) in Jit.bind_plain v (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))); (Ok, v7, v8, v9, v10, v11, v12, v13, v14)
                                                    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                  (st, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                              | `V _ as v ->
                                                  let id = Jit.fresh_ids 9 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) and v10 = plFreeVarWithID (id + 4) and v11 = plFreeVarWithID (id + 5) and v12 = plFreeVarWithID (id + 6) and v13 = plFreeVarWithID (id + 7) and v14 = plFreeVarWithID (id + 8) in Jit.bind_plain v (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))); (Ok, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                              | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                              | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                            (st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                        | `V _ as v ->
                                            let id = Jit.fresh_ids 10 in let v5 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v7 = plFreeVarWithID (id + 2) and v8 = plFreeVarWithID (id + 3) and v9 = plFreeVarWithID (id + 4) and v10 = plFreeVarWithID (id + 5) and v11 = plFreeVarWithID (id + 6) and v12 = plFreeVarWithID (id + 7) and v13 = plFreeVarWithID (id + 8) and v14 = plFreeVarWithID (id + 9) in Jit.bind_plain v (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))); (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                        | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                        | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                      (st, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                  | `V _ as v ->
                                      let id = Jit.fresh_ids 11 in let v4 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v6 = plFreeVarWithID (id + 2) and v7 = plFreeVarWithID (id + 3) and v8 = plFreeVarWithID (id + 4) and v9 = plFreeVarWithID (id + 5) and v10 = plFreeVarWithID (id + 6) and v11 = plFreeVarWithID (id + 7) and v12 = plFreeVarWithID (id + 8) and v13 = plFreeVarWithID (id + 9) and v14 = plFreeVarWithID (id + 10) in Jit.bind_plain v (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))); (Ok, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                  | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                  | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                (st, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                            | `V _ as v ->
                                let id = Jit.fresh_ids 12 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) and v6 = plFreeVarWithID (id + 3) and v7 = plFreeVarWithID (id + 4) and v8 = plFreeVarWithID (id + 5) and v9 = plFreeVarWithID (id + 6) and v10 = plFreeVarWithID (id + 7) and v11 = plFreeVarWithID (id + 8) and v12 = plFreeVarWithID (id + 9) and v13 = plFreeVarWithID (id + 10) and v14 = plFreeVarWithID (id + 11) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))); (Ok, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          (st, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 13 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) and v6 = plFreeVarWithID (id + 4) and v7 = plFreeVarWithID (id + 5) and v8 = plFreeVarWithID (id + 6) and v9 = plFreeVarWithID (id + 7) and v10 = plFreeVarWithID (id + 8) and v11 = plFreeVarWithID (id + 9) and v12 = plFreeVarWithID (id + 10) and v13 = plFreeVarWithID (id + 11) and v14 = plFreeVarWithID (id + 12) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))); (Ok, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                | `V _ as v ->
                    let id = Jit.fresh_ids 14 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v5 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v7 = plFreeVarWithID (id + 6) and v8 = plFreeVarWithID (id + 7) and v9 = plFreeVarWithID (id + 8) and v10 = plFreeVarWithID (id + 9) and v11 = plFreeVarWithID (id + 10) and v12 = plFreeVarWithID (id + 11) and v13 = plFreeVarWithID (id + 12) and v14 = plFreeVarWithID (id + 13) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))); (Ok, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
          | `V _ as v ->
              let id = Jit.fresh_ids 15 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) and v12 = plFreeVarWithID (id + 12) and v13 = plFreeVarWithID (id + 13) and v14 = plFreeVarWithID (id + 14) in Jit.bind_plain v (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))))); (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v15, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
    | `V _ as v ->
        let id = Jit.fresh_ids 16 in let v15 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) and v6 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) and v8 = plFreeVarWithID (id + 9) and v9 = plFreeVarWithID (id + 10) and v10 = plFreeVarWithID (id + 11) and v11 = plFreeVarWithID (id + 12) and v12 = plFreeVarWithID (id + 13) and v13 = plFreeVarWithID (id + 14) and v14 = plFreeVarWithID (id + 15) in Jit.bind_plain v (Jit.cons v15 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))))); (Ok, v15, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt
(* fast path, the first argument known from the index: [V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14] *)
and p0_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p0_c0_slow a0 ctx cc alt in
  (* arg 1, head: V15 *)
  let v15 = ah in
  (* arg 1, tail: [V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14] *)
  let st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref at with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t18 = tail_of_CONS c in
        let st, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t18 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t19 = tail_of_CONS c in
              let st, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t19 with
                | #is_CONS as c ->
                    (let v2 = head_of_CONS c and t20 = tail_of_CONS c in
                    let st, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t20 with
                      | #is_CONS as c ->
                          (let v3 = head_of_CONS c and t21 = tail_of_CONS c in
                          let st, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t21 with
                            | #is_CONS as c ->
                                (let v4 = head_of_CONS c and t22 = tail_of_CONS c in
                                let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t22 with
                                  | #is_CONS as c ->
                                      (let v5 = head_of_CONS c and t23 = tail_of_CONS c in
                                      let st, v6, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t23 with
                                        | #is_CONS as c ->
                                            (let v6 = head_of_CONS c and t24 = tail_of_CONS c in
                                            let st, v7, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t24 with
                                              | #is_CONS as c ->
                                                  (let v7 = head_of_CONS c and t25 = tail_of_CONS c in
                                                  let st, v8, v9, v10, v11, v12, v13, v14 = match pl_deref t25 with
                                                    | #is_CONS as c ->
                                                        (let v8 = head_of_CONS c and t26 = tail_of_CONS c in
                                                        let st, v9, v10, v11, v12, v13, v14 = match pl_deref t26 with
                                                          | #is_CONS as c ->
                                                              (let v9 = head_of_CONS c and t27 = tail_of_CONS c in
                                                              let st, v10, v11, v12, v13, v14 = match pl_deref t27 with
                                                                | #is_CONS as c ->
                                                                    (let v10 = head_of_CONS c and t28 = tail_of_CONS c in
                                                                    let st, v11, v12, v13, v14 = match pl_deref t28 with
                                                                      | #is_CONS as c ->
                                                                          (let v11 = head_of_CONS c and t29 = tail_of_CONS c in
                                                                          let st, v12, v13, v14 = match pl_deref t29 with
                                                                            | #is_CONS as c ->
                                                                                (let v12 = head_of_CONS c and t30 = tail_of_CONS c in
                                                                                let st, v13, v14 = match pl_deref t30 with
                                                                                  | #is_CONS as c ->
                                                                                      (let v13 = head_of_CONS c and t31 = tail_of_CONS c in
                                                                                      let st, v14 = match pl_deref t31 with
                                                                                        | #is_CONS as c ->
                                                                                            (let v14 = head_of_CONS c and t32 = tail_of_CONS c in
                                                                                            ((Jit.match_nil t32), v14))
                                                                                        | `V _ as v ->
                                                                                            let v14 = plFreshVar () in Jit.bind_plain v (Jit.cons v14 Jit.nil); (Ok, v14)
                                                                                        | `AV _ | `Mut _ -> (Slow, Jit.nil)
                                                                                        | _ -> (Fail, Jit.nil) in
                                                                                      (st, v13, v14))
                                                                                  | `V _ as v ->
                                                                                      let id = Jit.fresh_ids 2 in let v13 = plFreeVarWithID id and v14 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v13 (Jit.cons v14 Jit.nil)); (Ok, v13, v14)
                                                                                  | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                                                                                  | _ -> (Fail, Jit.nil, Jit.nil) in
                                                                                (st, v12, v13, v14))
                                                                            | `V _ as v ->
                                                                                let id = Jit.fresh_ids 3 in let v12 = plFreeVarWithID id and v13 = plFreeVarWithID (id + 1) and v14 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))); (Ok, v12, v13, v14)
                                                                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                                                                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
                                                                          (st, v11, v12, v13, v14))
                                                                      | `V _ as v ->
                                                                          let id = Jit.fresh_ids 4 in let v11 = plFreeVarWithID id and v12 = plFreeVarWithID (id + 1) and v13 = plFreeVarWithID (id + 2) and v14 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))); (Ok, v11, v12, v13, v14)
                                                                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                                    (st, v10, v11, v12, v13, v14))
                                                                | `V _ as v ->
                                                                    let id = Jit.fresh_ids 5 in let v10 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) and v13 = plFreeVarWithID (id + 3) and v14 = plFreeVarWithID (id + 4) in Jit.bind_plain v (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))); (Ok, v10, v11, v12, v13, v14)
                                                                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                              (st, v9, v10, v11, v12, v13, v14))
                                                          | `V _ as v ->
                                                              let id = Jit.fresh_ids 6 in let v9 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v14 = plFreeVarWithID (id + 5) in Jit.bind_plain v (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))); (Ok, v9, v10, v11, v12, v13, v14)
                                                          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                        (st, v8, v9, v10, v11, v12, v13, v14))
                                                    | `V _ as v ->
                                                        let id = Jit.fresh_ids 7 in let v8 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v10 = plFreeVarWithID (id + 2) and v11 = plFreeVarWithID (id + 3) and v12 = plFreeVarWithID (id + 4) and v13 = plFreeVarWithID (id + 5) and v14 = plFreeVarWithID (id + 6) in Jit.bind_plain v (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))); (Ok, v8, v9, v10, v11, v12, v13, v14)
                                                    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                                    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                                  (st, v7, v8, v9, v10, v11, v12, v13, v14))
                                              | `V _ as v ->
                                                  let id = Jit.fresh_ids 8 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) and v12 = plFreeVarWithID (id + 5) and v13 = plFreeVarWithID (id + 6) and v14 = plFreeVarWithID (id + 7) in Jit.bind_plain v (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))); (Ok, v7, v8, v9, v10, v11, v12, v13, v14)
                                              | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                              | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                            (st, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                        | `V _ as v ->
                                            let id = Jit.fresh_ids 9 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) and v10 = plFreeVarWithID (id + 4) and v11 = plFreeVarWithID (id + 5) and v12 = plFreeVarWithID (id + 6) and v13 = plFreeVarWithID (id + 7) and v14 = plFreeVarWithID (id + 8) in Jit.bind_plain v (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))); (Ok, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                        | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                        | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                      (st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                                  | `V _ as v ->
                                      let id = Jit.fresh_ids 10 in let v5 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v7 = plFreeVarWithID (id + 2) and v8 = plFreeVarWithID (id + 3) and v9 = plFreeVarWithID (id + 4) and v10 = plFreeVarWithID (id + 5) and v11 = plFreeVarWithID (id + 6) and v12 = plFreeVarWithID (id + 7) and v13 = plFreeVarWithID (id + 8) and v14 = plFreeVarWithID (id + 9) in Jit.bind_plain v (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))); (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                                  | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                                  | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                (st, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                            | `V _ as v ->
                                let id = Jit.fresh_ids 11 in let v4 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v6 = plFreeVarWithID (id + 2) and v7 = plFreeVarWithID (id + 3) and v8 = plFreeVarWithID (id + 4) and v9 = plFreeVarWithID (id + 5) and v10 = plFreeVarWithID (id + 6) and v11 = plFreeVarWithID (id + 7) and v12 = plFreeVarWithID (id + 8) and v13 = plFreeVarWithID (id + 9) and v14 = plFreeVarWithID (id + 10) in Jit.bind_plain v (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))); (Ok, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          (st, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 12 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) and v6 = plFreeVarWithID (id + 3) and v7 = plFreeVarWithID (id + 4) and v8 = plFreeVarWithID (id + 5) and v9 = plFreeVarWithID (id + 6) and v10 = plFreeVarWithID (id + 7) and v11 = plFreeVarWithID (id + 8) and v12 = plFreeVarWithID (id + 9) and v13 = plFreeVarWithID (id + 10) and v14 = plFreeVarWithID (id + 11) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))); (Ok, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
                | `V _ as v ->
                    let id = Jit.fresh_ids 13 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) and v6 = plFreeVarWithID (id + 4) and v7 = plFreeVarWithID (id + 5) and v8 = plFreeVarWithID (id + 6) and v9 = plFreeVarWithID (id + 7) and v10 = plFreeVarWithID (id + 8) and v11 = plFreeVarWithID (id + 9) and v12 = plFreeVarWithID (id + 10) and v13 = plFreeVarWithID (id + 11) and v14 = plFreeVarWithID (id + 12) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))); (Ok, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
          | `V _ as v ->
              let id = Jit.fresh_ids 14 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v5 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v7 = plFreeVarWithID (id + 6) and v8 = plFreeVarWithID (id + 7) and v9 = plFreeVarWithID (id + 8) and v10 = plFreeVarWithID (id + 9) and v11 = plFreeVarWithID (id + 10) and v12 = plFreeVarWithID (id + 11) and v13 = plFreeVarWithID (id + 12) and v14 = plFreeVarWithID (id + 13) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))); (Ok, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14))
    | `V _ as v ->
        let id = Jit.fresh_ids 15 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) and v12 = plFreeVarWithID (id + 12) and v13 = plFreeVarWithID (id + 13) and v14 = plFreeVarWithID (id + 14) in Jit.bind_plain v (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil))))))))))))))); (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 16 in let v15 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) and v6 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) and v8 = plFreeVarWithID (id + 9) and v9 = plFreeVarWithID (id + 10) and v10 = plFreeVarWithID (id + 11) and v11 = plFreeVarWithID (id + 12) and v12 = plFreeVarWithID (id + 13) and v13 = plFreeVarWithID (id + 14) and v14 = plFreeVarWithID (id + 15) in 
  if Jit.unify_b a0 (Jit.cons v15 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.nil)))))))))))))))) alt
  then flush_wakeups (fun alt -> p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c0_body v15 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v16 = plFreeVarWithID id and v17 = plFreeVarWithID (id + 1) and v18 = plFreeVarWithID (id + 2) in 
  (* jit: odd(V15) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V0) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V1) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V3) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.nil)))) (v3) ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 v18))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lefteven(V4) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: odd(V5) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V6) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V7) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: zero(V18) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lefteven(V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: mult([V1,V0,V15],V2,[V10,V9,V8|V17]) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.nil)))) (v2) ((Jit.cons v10 (Jit.cons v9 (Jit.cons v8 v17)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lefteven(V8) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: odd(V9) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V10) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: zero(V17) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 Jit.nil))))) ((Jit.cons (`Int (Z.of_int (0)) : plTerm) (Jit.cons v10 (Jit.cons v9 (Jit.cons v8 Jit.nil))))) ((Jit.cons v14 (Jit.cons v13 (Jit.cons v12 (Jit.cons v11 v16))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: odd(V11) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: odd(V12) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V13) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: even(V14) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: zero(V16) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-crypt(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-crypt(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: crypt(V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p9_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups cc alt
  else plFail alt

let () = Jit.register "8e2a2adbf59731fb28856d60b723d811" (fun () ->
  let batch = "8e2a2adbf59731fb28856d60b723d811" in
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
