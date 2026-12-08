[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "lists"
let r2 = Jit.find_ref "lists" "append_item" 3
let m3 = Jit.module_ "user"
(* [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25 ... *)
let k4 : plTerm = (`List ((`Int (Z.of_int (1)) : plTerm), [(`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (30)) : plTerm)]) : plTerm)
(* [2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,2 ... *)
let k5 : plTerm = (`List ((`Int (Z.of_int (2)) : plTerm), [(`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (30)) : plTerm)]) : plTerm)



(* ==========================================================================
   user:nreverse/2

   %% clause 0:  nreverse([],[]).
   %% clause 1:  nreverse([V2|V1],V0):-nreverse(V1,V3),lists:append_item(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p0_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  nreverse([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  nreverse([V2|V1],V0):-nreverse(V1,V3),lists:append_item(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p0_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: nreverse(V1,V3) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: append_item(V3,V2,V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| v3; v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-nreverse(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-nreverse(V1,V0). *)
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
  (* jit: nreverse(V1,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p2_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  data([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30] *)
  match Jit.match_ground a0 k4 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30] *)
and p2_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1, head: 1 *)
  match Jit.match_atomic ah (`Int (Z.of_int (1)) : plTerm) with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  (* arg 1, tail: [2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30] *)
  match Jit.match_ground at k5 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k4 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "ed04da55080b6722b2d6a8f0b54b13dd" (fun () ->
  let batch = "ed04da55080b6722b2d6a8f0b54b13dd" in
  Jit.install batch "user" "nreverse" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  ())
