[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let r11 = Jit.find_ref "user" "atomic" 1
let r12 = Jit.find_ref "user" "var" 1
let o47 = Jit.op1 "-"
let o75 = Jit.op2 "+"
(* [h-1] *)
let k116 : plTerm = (`List ((`Pair ((`Atom "h" : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm), []) : plTerm)
(* add(1,h) *)
let k117 : plTerm = (`Compound2 ("add", (`Int (Z.of_int (1)) : plTerm), (`Atom "h" : plTerm)) : plTerm)
(* tvar^h *)
let k118 : plTerm = (`Compound2 ("^", (`Atom "tvar" : plTerm), (`Atom "h" : plTerm)) : plTerm)



(* ==========================================================================
   user:in_2/3

   %% clause 0:  in_2(=,V0,V1).
   %% clause 1:  in_2(>,V0,V1):-in(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p0_c0_k a0 a1 a2 ctx cc alt | ">" -> p0_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  in_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok1 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok1 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p0_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  in_2(>,V0,V1):-in(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok3 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok3 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok3 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p0_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: in(V0,V1) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:in/2

   %% clause 0:  in(V2,[V1|V0]):-compare(V3,V2,V1),in_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 ctx cc alt

(* clause 0:  in(V2,[V1|V0]):-compare(V3,V2,V1),in_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: in_2(V3,V2,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:incl_2/3

   %% clause 0:  incl_2([],V0,[V0]).
   %% clause 1:  incl_2([V1|V0],V2,V3):-compare(V4,V2,V1),incl_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p15_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p15_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p15_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p15_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p15_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  incl_2([],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p15_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok81 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h79 = head_of_CONS c and t80 = tail_of_CONS c in
        match Jit.unify_sync v0 h79 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t80)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok81 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok81 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p15_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p15_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h82 = head_of_CONS c and t83 = tail_of_CONS c in
        match Jit.unify_sync v0 h82 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t83)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  incl_2([V1|V0],V2,V3):-compare(V4,V2,V1),incl_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p15_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p15_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p15_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p15_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p15_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: incl_3(V4,V2,V1,V0,V3) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:incl_3/5

   %% clause 0:  incl_3(<,V0,V1,V2,[V0,V1|V2]).
   %% clause 1:  incl_3(=,V0,V1,V2,[V1|V2]).
   %% clause 2:  incl_3(>,V0,V1,V2,[V1|V3]):-incl_2(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p5_c0_k a0 a1 a2 a3 a4 ctx cc alt | "=" -> p5_c1_k a0 a1 a2 a3 a4 ctx cc alt | ">" -> p5_c2_k a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  incl_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok17 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h13 = head_of_CONS c and t14 = tail_of_CONS c in
        match Jit.unify_sync v0 h13 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t14 with
          | #is_CONS as c ->
              (let h15 = head_of_CONS c and t16 = tail_of_CONS c in
              match Jit.unify_sync v1 h15 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t16)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok17 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok17 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p5_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h18 = head_of_CONS c and t19 = tail_of_CONS c in
        match Jit.unify_sync v0 h18 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t19 with
          | #is_CONS as c ->
              (let h20 = head_of_CONS c and t21 = tail_of_CONS c in
              match Jit.unify_sync v1 h20 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t21)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 1:  incl_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok24 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h22 = head_of_CONS c and t23 = tail_of_CONS c in
        match Jit.unify_sync v1 h22 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 t23)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok24 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok24 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p5_c1_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h25 = head_of_CONS c and t26 = tail_of_CONS c in
        match Jit.unify_sync v1 h25 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 t26)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 2:  incl_3(>,V0,V1,V2,[V1|V3]):-incl_2(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok28 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h27 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h27), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c2_body v0 v1 v2 v3 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok28 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok28 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p5_c2_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h29), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: incl_2(V2,V0,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v2) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:incl/3

   %% clause 0:  incl(V0,V1,V2):-incl_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 a2 ctx cc alt

(* clause 0:  incl(V0,V1,V2):-incl_2(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p3_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: incl_2(V1,V0,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:my_compound/1

   %% clause 0:  my_compound(V0):-nonvar(V0),\+atomic(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 ctx cc alt

(* clause 0:  my_compound(V0):-nonvar(V0),\+atomic(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: nonvar(V0) => inline_test *)
      (if pl_is_nonvar (v0) then (fun alt ->
      (let alt31 = alt in let alt = plPushAlt cc alt31 in let cut30 = alt in (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun _ -> scc_prune alt31; plFail alt31) alt else plFail alt))) alt else plFail alt)


(* ==========================================================================
   user:structure/1

   %% clause 0:  structure(V0):-my_compound(V0),\+V0=[V2|V1].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p17_c0 a0 ctx cc alt

(* clause 0:  structure(V0):-my_compound(V0),\+V0=[V2|V1]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p17_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in 
  (* jit: my_compound(V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt102 = alt in let alt = plPushAlt cc alt102 in let cut101 = alt in (let kk103 = (fun _ -> scc_prune alt102; plFail alt102) in (* jit: V0=[V2|V1] => inline_unify *)
      (if pl_unify v0 (Jit.cons v2 v1) ctx alt then (match !pending_wakeups with [] -> kk103 alt | _ -> flush_wakeups kk103 alt) else plFail alt)))) alt) alt else plFail alt)


(* ==========================================================================
   user:cons/1

   %% clause 0:  cons(V0):-nonvar(V0),V0=[V2|V1].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p19_c0 a0 ctx cc alt

(* clause 0:  cons(V0):-nonvar(V0),V0=[V2|V1]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p19_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in 
  (* jit: nonvar(V0) => inline_test *)
      (if pl_is_nonvar (v0) then (fun alt ->
      (* jit: V0=[V2|V1] => inline_unify *)
      (if pl_unify v0 (Jit.cons v2 v1) ctx alt then cc alt else plFail alt)) alt else plFail alt)


(* ==========================================================================
   user:unify_var/6

   %% clause 0:  unify_var(V0,V1,V2,V2,V3,V4):-((in(V0,V2),in(V1,V2)),V3=V6),(!,V6=V5),V5=[unify(V0,V1,fail)|V4].
   %% clause 1:  unify_var(V0,V1,V2,V3,V4,V5):-((in(V0,V2),\+in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V0,V1)|V6],incl(V1,V2,V3),V6=V5.
   %% clause 2:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V1,V0)|V6],incl(V0,V2,V3),V6=V5.
   %% clause 3:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),\+in(V1,V2)),V4=V9),(!,V9=V8),V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h-1])|V6],(incl(V0,V2,V7),incl(V1,V7,V3)),V6=V5.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)

(* clause 0:  unify_var(V0,V1,V2,V2,V3,V4):-((in(V0,V2),in(V1,V2)),V3=V6),(!,V6=V5),V5=[unify(V0,V1,fail)|V4]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p18_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in 
  (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: in(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk105 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk104 = (fun alt ->
      (* jit: V5=[unify(V0,V1,fail)|V4] => inline_unify *)
      (if pl_unify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; (`Atom "fail" : plTerm) |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk104 alt | _ -> flush_wakeups kk104 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk104 = (fun alt ->
      (* jit: V5=[unify(V0,V1,fail)|V4] => inline_unify *)
      (if pl_unify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; (`Atom "fail" : plTerm) |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk104 alt | _ -> flush_wakeups kk104 alt) else plFail alt))), cp)))) in (* jit: V3=V6 => inline_unify *)
      (if pl_unify v3 v6 ctx alt then (match !pending_wakeups with [] -> kk105 alt | _ -> flush_wakeups kk105 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  unify_var(V0,V1,V2,V3,V4,V5):-((in(V0,V2),\+in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V0,V1)|V6],incl(V1,V2,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p18_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt110 = alt in let alt = plPushAlt (fun alt ->
      (let kk108 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk107 = (fun alt ->
      (let kk106 = (fun alt ->
      (* jit: incl(V1,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=[move(V0,V1)|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk106 alt | _ -> flush_wakeups kk106 alt) else plFail alt))) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk107 alt | _ -> flush_wakeups kk107 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk107 = (fun alt ->
      (let kk106 = (fun alt ->
      (* jit: incl(V1,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=[move(V0,V1)|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk106 alt | _ -> flush_wakeups kk106 alt) else plFail alt))) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk107 alt | _ -> flush_wakeups kk107 alt) else plFail alt))), cp)))) in (* jit: V4=V8 => inline_unify *)
      (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk108 alt | _ -> flush_wakeups kk108 alt) else plFail alt))) alt110 in let cut109 = alt in (* jit: in(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt110; plFail alt110) alt) alt else plFail alt))) alt) alt else plFail alt)

(* clause 2:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V1,V0)|V6],incl(V0,V2,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p18_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p18_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (let alt115 = alt in let alt = plPushAlt (fun alt ->
      (* jit: in(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk113 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk112 = (fun alt ->
      (let kk111 = (fun alt ->
      (* jit: incl(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=[move(V1,V0)|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk111 alt | _ -> flush_wakeups kk111 alt) else plFail alt))) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk112 alt | _ -> flush_wakeups kk112 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk112 = (fun alt ->
      (let kk111 = (fun alt ->
      (* jit: incl(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=[move(V1,V0)|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk111 alt | _ -> flush_wakeups kk111 alt) else plFail alt))) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk112 alt | _ -> flush_wakeups kk112 alt) else plFail alt))), cp)))) in (* jit: V4=V8 => inline_unify *)
      (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk113 alt | _ -> flush_wakeups kk113 alt) else plFail alt))) alt) alt else plFail alt)) alt115 in let cut114 = alt in (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt115; plFail alt115) alt) alt else plFail alt))

(* clause 3:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),\+in(V1,V2)),V4=V9),(!,V9=V8),V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h-1])|V6],(incl(V0,V2,V7),incl(V1,V7,V3)),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p18_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p18_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c3_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) in 
  (let alt125 = alt in let alt = plPushAlt (fun alt ->
      (let alt123 = alt in let alt = plPushAlt (fun alt ->
      (let kk121 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk120 = (fun alt ->
      (let kk119 = (fun alt ->
      (* jit: incl(V0,V2,V7) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: incl(V1,V7,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h- ... => inline_unify *)
      (if pl_unify v8 (Jit.cons ((pl_callable "move" [| k118; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k118; v1 |]) :> plTerm) (Jit.cons k117 (Jit.cons ((pl_callable "move" [| v1; k116 |]) :> plTerm) v6)))) ctx alt then (match !pending_wakeups with [] -> kk119 alt | _ -> flush_wakeups kk119 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk120 alt | _ -> flush_wakeups kk120 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk120 = (fun alt ->
      (let kk119 = (fun alt ->
      (* jit: incl(V0,V2,V7) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: incl(V1,V7,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h- ... => inline_unify *)
      (if pl_unify v8 (Jit.cons ((pl_callable "move" [| k118; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k118; v1 |]) :> plTerm) (Jit.cons k117 (Jit.cons ((pl_callable "move" [| v1; k116 |]) :> plTerm) v6)))) ctx alt then (match !pending_wakeups with [] -> kk119 alt | _ -> flush_wakeups kk119 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk120 alt | _ -> flush_wakeups kk120 alt) else plFail alt))), cp)))) in (* jit: V4=V9 => inline_unify *)
      (if pl_unify v4 v9 ctx alt then (match !pending_wakeups with [] -> kk121 alt | _ -> flush_wakeups kk121 alt) else plFail alt))) alt123 in let cut122 = alt in (* jit: in(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt123; plFail alt123) alt) alt else plFail alt))) alt125 in let cut124 = alt in (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt125; plFail alt125) alt) alt else plFail alt))


(* ==========================================================================
   user:termtag/2

   %% clause 0:  termtag(V0,tstr):-structure(V0).
   %% clause 1:  termtag(V0,tlst):-cons(V0).
   %% clause 2:  termtag(V0,tatm):-atomic(V0).
   %% clause 3:  termtag(V0,tvar):-var(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3_slow a0 a1 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)

(* clause 0:  termtag(V0,tstr):-structure(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tstr *)
  (match pl_deref a1 with
   | `Atom a -> if a == "tstr" || Stdlib.String.equal a "tstr" then p4_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "tstr" : plTerm); p4_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "tstr" : plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: structure(V0) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  termtag(V0,tlst):-cons(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tlst *)
  (match pl_deref a1 with
   | `Atom a -> if a == "tlst" || Stdlib.String.equal a "tlst" then p4_c1_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "tlst" : plTerm); p4_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "tlst" : plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 (ctx:pl_context) cc alt =
  (* jit: cons(V0) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  termtag(V0,tatm):-atomic(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c2_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tatm *)
  (match pl_deref a1 with
   | `Atom a -> if a == "tatm" || Stdlib.String.equal a "tatm" then p4_c2_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "tatm" : plTerm); p4_c2_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "tatm" : plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  termtag(V0,tvar):-var(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c3_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tvar *)
  (match pl_deref a1 with
   | `Atom a -> if a == "tvar" || Stdlib.String.equal a "tvar" then p4_c3_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "tvar" : plTerm); p4_c3_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "tvar" : plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c3_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 (ctx:pl_context) cc alt =
  (* jit: var(V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r12 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:make_word/3

   %% clause 0:  make_word(V0,V1,V2^(h+V1)):-my_compound(V0),!,termtag(V0,V2).
   %% clause 1:  make_word(V0,V1,V0):-var(V0),!.
   %% clause 2:  make_word(V0,V1,tatm^V0):-atomic(V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  make_word(V0,V1,V2^(h+V1)):-my_compound(V0),!,termtag(V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2^(h+V1) *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("^", v2, x32) ->
        (((match pl_deref x32 with
          | `Compound2 ("+", x33, x34) ->
              (match Jit.match_atom x33 (`Atom "h" : plTerm) "h" with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x34)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "+" 2), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v2; ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm) |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "^" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p7_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "^" [| v2; ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: my_compound(V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: termtag(V0,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: termtag(V0,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 1:  make_word(V0,V1,V0):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p7_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 2:  make_word(V0,V1,tatm^V0):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: tatm^V0 *)
  let st = match pl_deref a2 with
    | `Compound2 ("^", x35, x36) ->
        (match Jit.match_atom x35 (`Atom "tatm" : plTerm) "tatm" with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x36)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| (`Atom "tatm" : plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "^" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p7_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "^" [| (`Atom "tatm" : plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)


(* ==========================================================================
   user:init_var/5

   %% clause 0:  init_var(V0,V1,V2,V3,V4):-((var(V0),\+in(V0,V2)),V3=V6),(!,V6=V5),V5=[move(tvar^(h+V1),V0)|V4].
   %% clause 1:  init_var(V0,V1,V2,V3,V4):-((var(V0),in(V0,V2)),V3=V5),!,V5=V4.
   %% clause 2:  init_var(V0,V1,V2,V3,V4):-(nonvar(V0),V3=V5),!,V5=V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2_slow a0 a1 a2 a3 a4 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)

(* clause 0:  init_var(V0,V1,V2,V3,V4):-((var(V0),\+in(V0,V2)),V3=V6),(!,V6=V5),V5=[move(tvar^(h+V1),V0)|V4]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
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
  p8_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let alt40 = alt in let alt = plPushAlt (fun alt ->
      (let kk38 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk37 = (fun alt ->
      (* jit: V5=[move(tvar^(h+V1),V0)|V4] => inline_unify *)
      (if pl_unify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tvar" : plTerm); ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk37 alt | _ -> flush_wakeups kk37 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk37 = (fun alt ->
      (* jit: V5=[move(tvar^(h+V1),V0)|V4] => inline_unify *)
      (if pl_unify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tvar" : plTerm); ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk37 alt | _ -> flush_wakeups kk37 alt) else plFail alt))), cp)))) in (* jit: V3=V6 => inline_unify *)
      (if pl_unify v3 v6 ctx alt then (match !pending_wakeups with [] -> kk38 alt | _ -> flush_wakeups kk38 alt) else plFail alt))) alt40 in let cut39 = alt in (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt40; plFail alt40) alt) alt else plFail alt))) alt else plFail alt)

(* clause 1:  init_var(V0,V1,V2,V3,V4):-((var(V0),in(V0,V2)),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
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
  p8_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p8_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk41 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk41 alt | _ -> flush_wakeups kk41 alt) else plFail alt))) alt) alt else plFail alt)) alt else plFail alt)

(* clause 2:  init_var(V0,V1,V2,V3,V4):-(nonvar(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c2_slow a0 a1 a2 a3 a4 ctx cc alt in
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
  p8_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: nonvar(V0) => inline_test *)
      (if pl_is_nonvar (v0) then (fun alt ->
      (let kk42 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk42 alt | _ -> flush_wakeups kk42 alt) else plFail alt))) alt else plFail alt)


(* ==========================================================================
   user:make_slots/9

   %% clause 0:  make_slots(V0,V1,V2,V3,[],V4,V4,V5,V6):-(V0>V1,V5=V7),!,V7=V6.
   %% clause 1:  make_slots(V0,V1,V2,V3,[V5|V4],V6,V7,V8,V9):-(V0=<V1,V8=V21),(!,V21=V20),(arg(V0,V2,V18),V20=V19),init_var(V18,V3,V6,V19,V17),((incl(V18,V6,V12),make_word(V18,V5,V15)),V17=V16),V16=[move(V15,[h+V3])|V14],((V11 is V3+1,V10 is V0+1),V14=V13),make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  make_slots(V0,V1,V2,V3,[],V4,V4,V5,V6):-(V0>V1,V5=V7),!,V7=V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: [] *)
  let[@local] ok159 () =
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V4 *)
  match Jit.unify_sync v4 a6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt in
  (match pl_deref a4 with
   | `Nil _ -> ok159 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok159 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify_nil a4 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk158 = (fun alt ->
      (let kk157 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V5=V7 => inline_unify *)
      (if pl_unify v5 v7 ctx alt then (match !pending_wakeups with [] -> kk157 alt | _ -> flush_wakeups kk157 alt) else plFail alt))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk158 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk158 alt else plFail alt) in general ()))

(* clause 1:  make_slots(V0,V1,V2,V3,[V5|V4],V6,V7,V8,V9):-(V0=<V1,V8=V21),(!,V21=V20),(arg(V0,V2,V18),V20=V19),init_var(V18,V3,V6,V19,V17),((incl(V18,V6,V12),make_word(V18,V5,V15)),V17=V16),V16=[move(V15,[h+V3])|V14],((V11 is V3+1,V10 is V0+1),V14=V13),make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: [V5|V4] *)
  let st, v5, v4 = match pl_deref a4 with
    | #is_CONS as c ->
        let v5 = head_of_CONS c and v4 = tail_of_CONS c in
        (Ok, v5, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  p24_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v5 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 (Jit.cons v5 v4) (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v13 = plFreeVarWithID id and v14 = plFreeVarWithID (id + 1) and v16 = plFreeVarWithID (id + 2) and v15 = plFreeVarWithID (id + 3) and v12 = plFreeVarWithID (id + 4) and v17 = plFreeVarWithID (id + 5) and v19 = plFreeVarWithID (id + 6) and v20 = plFreeVarWithID (id + 7) and v21 = plFreeVarWithID (id + 8) in 
  (let kk166 = (fun alt ->
      (let kk165 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk164 = (fun alt ->
      (* jit: arg(V0,V2,V18) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v18 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v18 == pl_null then plFail alt else (fun alt ->
      (let kk163 = (fun alt ->
      (* jit: init_var(V18,V3,V6,V19,V17) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: incl(V18,V6,V12) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_word(V18,V5,V15) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk162 = (fun alt ->
      (let kk161 = (fun alt ->
      (* jit: V11 is V3+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (try Some (Z.add (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V10 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk160 = (fun alt ->
      (* jit: make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk160 alt | _ -> flush_wakeups kk160 alt) else plFail alt))) alt)) alt)) in (* jit: V16=[move(V15,[h+V3])|V14] => inline_unify *)
      (if pl_unify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| (`Atom "h" : plTerm); v3 |]) :> plTerm) Jit.nil) |]) :> plTerm) v14) ctx alt then (match !pending_wakeups with [] -> kk161 alt | _ -> flush_wakeups kk161 alt) else plFail alt))) in (* jit: V17=V16 => inline_unify *)
      (if pl_unify v17 v16 ctx alt then (match !pending_wakeups with [] -> kk162 alt | _ -> flush_wakeups kk162 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V20=V19 => inline_unify *)
      (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk163 alt | _ -> flush_wakeups kk163 alt) else plFail alt))) alt)) in (* jit: V21=V20 => inline_unify *)
      (if pl_unify v21 v20 ctx alt then (match !pending_wakeups with [] -> kk164 alt | _ -> flush_wakeups kk164 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk164 = (fun alt ->
      (* jit: arg(V0,V2,V18) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v18 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v18 == pl_null then plFail alt else (fun alt ->
      (let kk163 = (fun alt ->
      (* jit: init_var(V18,V3,V6,V19,V17) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: incl(V18,V6,V12) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_word(V18,V5,V15) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk162 = (fun alt ->
      (let kk161 = (fun alt ->
      (* jit: V11 is V3+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (try Some (Z.add (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V10 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk160 = (fun alt ->
      (* jit: make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk160 alt | _ -> flush_wakeups kk160 alt) else plFail alt))) alt)) alt)) in (* jit: V16=[move(V15,[h+V3])|V14] => inline_unify *)
      (if pl_unify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| (`Atom "h" : plTerm); v3 |]) :> plTerm) Jit.nil) |]) :> plTerm) v14) ctx alt then (match !pending_wakeups with [] -> kk161 alt | _ -> flush_wakeups kk161 alt) else plFail alt))) in (* jit: V17=V16 => inline_unify *)
      (if pl_unify v17 v16 ctx alt then (match !pending_wakeups with [] -> kk162 alt | _ -> flush_wakeups kk162 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V20=V19 => inline_unify *)
      (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk163 alt | _ -> flush_wakeups kk163 alt) else plFail alt))) alt)) in (* jit: V21=V20 => inline_unify *)
      (if pl_unify v21 v20 ctx alt then (match !pending_wakeups with [] -> kk164 alt | _ -> flush_wakeups kk164 alt) else plFail alt))), cp)))) in (* jit: V8=V21 => inline_unify *)
      (if pl_unify v8 v21 ctx alt then (match !pending_wakeups with [] -> kk165 alt | _ -> flush_wakeups kk165 alt) else plFail alt))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk166 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk166 alt else plFail alt) in general ()))


(* ==========================================================================
   user:block/8

   %% clause 0:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(structure(V0),V6=V18),(!,V18=V17),V17=[move(tatm^(V16/V8),[h+V1])|V15],((functor(V0,V16,V8),V9 is V1+V8+1,V13 is V1+1),V15=V14),make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12),block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7).
   %% clause 1:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(cons(V0),V6=V14),(!,V14=V13),(V8 is V1+2,V13=V12),make_slots(1,2,V0,V1,V9,V3,V10,V12,V11),block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7).
   %% clause 2:  block(V0,V1,V1,V2,V2,[],V3,V4):-(atomic(V0),V3=V5),!,V5=V4.
   %% clause 3:  block(V0,V1,V1,V2,V2,[],V3,V4):-(var(V0),V3=V5),!,V5=V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(structure(V0),V6=V18),(!,V18=V17),V17=[move(tatm^(V16/V8),[h+V1])|V15],((functor(V0,V16,V8),V9 is V1+V8+1,V13 is V1+1),V15=V14),make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12),block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: V7 *)
  let v7 = a7 in
  p23_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v12 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v10 = plFreeVarWithID (id + 2) and v14 = plFreeVarWithID (id + 3) and v15 = plFreeVarWithID (id + 4) and v8 = plFreeVarWithID (id + 5) and v16 = plFreeVarWithID (id + 6) and v17 = plFreeVarWithID (id + 7) and v18 = plFreeVarWithID (id + 8) in 
  (* jit: structure(V0) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk149 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk148 = (fun alt ->
      (let kk147 = (fun alt ->
      (let kk146 = (fun alt ->
      (* jit: V9 is V1+V8+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v8) in o75 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V13 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v13 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk145 = (fun alt ->
      (* jit: make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 ((`Int (Z.of_int (1)) : plTerm)) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 ((`Int (Z.of_int (1)) : plTerm)) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk145 alt | _ -> flush_wakeups kk145 alt) else plFail alt))) alt)) alt)) in (* jit: functor(V0,V16,V8) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v0) (v16) (v8) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk146 alt | _ -> flush_wakeups kk146 alt) else plFail alt))) in (* jit: V17=[move(tatm^(V16/V8),[h+V1])|V15] => inline_unify *)
      (if pl_unify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tatm" : plTerm); ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm) Jit.nil) |]) :> plTerm) v15) ctx alt then (match !pending_wakeups with [] -> kk147 alt | _ -> flush_wakeups kk147 alt) else plFail alt))) in (* jit: V18=V17 => inline_unify *)
      (if pl_unify v18 v17 ctx alt then (match !pending_wakeups with [] -> kk148 alt | _ -> flush_wakeups kk148 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk148 = (fun alt ->
      (let kk147 = (fun alt ->
      (let kk146 = (fun alt ->
      (* jit: V9 is V1+V8+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v8) in o75 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V13 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v13 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk145 = (fun alt ->
      (* jit: make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 ((`Int (Z.of_int (1)) : plTerm)) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 ((`Int (Z.of_int (1)) : plTerm)) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk145 alt | _ -> flush_wakeups kk145 alt) else plFail alt))) alt)) alt)) in (* jit: functor(V0,V16,V8) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v0) (v16) (v8) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk146 alt | _ -> flush_wakeups kk146 alt) else plFail alt))) in (* jit: V17=[move(tatm^(V16/V8),[h+V1])|V15] => inline_unify *)
      (if pl_unify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tatm" : plTerm); ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| (`Atom "h" : plTerm); v1 |]) :> plTerm) Jit.nil) |]) :> plTerm) v15) ctx alt then (match !pending_wakeups with [] -> kk147 alt | _ -> flush_wakeups kk147 alt) else plFail alt))) in (* jit: V18=V17 => inline_unify *)
      (if pl_unify v18 v17 ctx alt then (match !pending_wakeups with [] -> kk148 alt | _ -> flush_wakeups kk148 alt) else plFail alt))), cp)))) in (* jit: V6=V18 => inline_unify *)
      (if pl_unify v6 v18 ctx alt then (match !pending_wakeups with [] -> kk149 alt | _ -> flush_wakeups kk149 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 1:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(cons(V0),V6=V14),(!,V14=V13),(V8 is V1+2,V13=V12),make_slots(1,2,V0,V1,V9,V3,V10,V12,V11),block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: V7 *)
  let v7 = a7 in
  p23_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v11 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v14 = plFreeVarWithID (id + 5) in 
  (* jit: cons(V0) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk152 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk151 = (fun alt ->
      (* jit: V8 is V1+2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk150 = (fun alt ->
      (* jit: make_slots(1,2,V0,V1,V9,V3,V10,V12,V11) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk150 alt | _ -> flush_wakeups kk150 alt) else plFail alt))) alt)) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk151 alt | _ -> flush_wakeups kk151 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk151 = (fun alt ->
      (* jit: V8 is V1+2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk150 = (fun alt ->
      (* jit: make_slots(1,2,V0,V1,V9,V3,V10,V12,V11) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk150 alt | _ -> flush_wakeups kk150 alt) else plFail alt))) alt)) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk151 alt | _ -> flush_wakeups kk151 alt) else plFail alt))), cp)))) in (* jit: V6=V14 => inline_unify *)
      (if pl_unify v6 v14 ctx alt then (match !pending_wakeups with [] -> kk152 alt | _ -> flush_wakeups kk152 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 2:  block(V0,V1,V1,V2,V2,[],V3,V4):-(atomic(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: [] *)
  let[@local] ok154 () =
  (* arg 7: V3 *)
  let v3 = a6 in
  (* arg 8: V4 *)
  let v4 = a7 in
  p23_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a5 with
   | `Nil _ -> ok154 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok154 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify_nil a5 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> flush_wakeups (fun alt -> p23_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let kk153 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk153 alt | _ -> flush_wakeups kk153 alt) else plFail alt))) alt else plFail alt)

(* clause 3:  block(V0,V1,V1,V2,V2,[],V3,V4):-(var(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: [] *)
  let[@local] ok156 () =
  (* arg 7: V3 *)
  let v3 = a6 in
  (* arg 8: V4 *)
  let v4 = a7 in
  p23_c3_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a5 with
   | `Nil _ -> ok156 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok156 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify_nil a5 (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> flush_wakeups (fun alt -> p23_c3_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c3_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let kk155 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk155 alt | _ -> flush_wakeups kk155 alt) else plFail alt))) alt else plFail alt)

(* ==========================================================================
   user:block_args/11

   %% clause 0:  block_args(V0,V1,V2,V3,V3,[],V4,V4,[],V5,V6):-(V0>V1,V5=V7),!,V7=V6.
   %% clause 1:  block_args(V0,V1,V2,V3,V4,[V3],V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V15),(!,V15=V14),V14=[label(V8)|V13],(arg(V0,V2,V11),V13=V12),block(V11,V3,V4,V5,V6,V7,V12,V10).
   %% clause 2:  block_args(V0,V1,V2,V3,V4,[V3|V5],V6,V7,V8,V9,V10):-(V0<V1,V9=V20),(!,V20=V19),(arg(V0,V2,V16),V19=V18),block(V16,V3,V12,V6,V13,V17,V18,V15),(V11 is V0+1,V15=V14),block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)

(* clause 0:  block_args(V0,V1,V2,V3,V3,[],V4,V4,[],V5,V6):-(V0>V1,V5=V7),!,V7=V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: [] *)
  let[@local] ok87 () =
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: [] *)
  let[@local] ok86 () =
  (* arg 10: V5 *)
  let v5 = a9 in
  (* arg 11: V6 *)
  let v6 = a10 in
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt in
  (match pl_deref a8 with
   | `Nil _ -> ok86 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok86 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a5 with
   | `Nil _ -> ok87 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok87 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify_nil a5 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify_nil a8 (fun alt -> Jit.unify a9 v5 (fun alt -> Jit.unify a10 v6 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk85 = (fun alt ->
      (let kk84 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V5=V7 => inline_unify *)
      (if pl_unify v5 v7 ctx alt then (match !pending_wakeups with [] -> kk84 alt | _ -> flush_wakeups kk84 alt) else plFail alt))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk85 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk85 alt else plFail alt) in general ()))

(* clause 1:  block_args(V0,V1,V2,V3,V4,[V3],V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V15),(!,V15=V14),V14=[label(V8)|V13],(arg(V0,V2,V11),V13=V12),block(V11,V3,V4,V5,V6,V7,V12,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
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
  (* arg 6: [V3] *)
  let st = match pl_deref a5 with
    | #is_CONS as c ->
        (let h93 = head_of_CONS c and t94 = tail_of_CONS c in
        match Jit.unify_sync v3 h93 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t94)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: [V8|V7] *)
  let st, v8, v7 = match pl_deref a8 with
    | #is_CONS as c ->
        let v8 = head_of_CONS c and v7 = tail_of_CONS c in
        (Ok, v8, v7)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v8 v7); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p16_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v8 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v3 Jit.nil) (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 (Jit.cons v8 v7) (fun alt -> Jit.unify a9 v9 (fun alt -> Jit.unify a10 v10 (fun alt -> flush_wakeups (fun alt -> p16_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v12 = plFreeVarWithID id and v13 = plFreeVarWithID (id + 1) and v14 = plFreeVarWithID (id + 2) and v15 = plFreeVarWithID (id + 3) in 
  (let kk92 = (fun alt ->
      (let kk91 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk90 = (fun alt ->
      (let kk89 = (fun alt ->
      (* jit: arg(V0,V2,V11) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v11 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (let kk88 = (fun alt ->
      (* jit: block(V11,V3,V4,V5,V6,V7,V12,V10) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt))) alt)) in (* jit: V14=[label(V8)|V13] => inline_unify *)
      (if pl_unify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) ctx alt then (match !pending_wakeups with [] -> kk89 alt | _ -> flush_wakeups kk89 alt) else plFail alt))) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk90 alt | _ -> flush_wakeups kk90 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk90 = (fun alt ->
      (let kk89 = (fun alt ->
      (* jit: arg(V0,V2,V11) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v11 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (let kk88 = (fun alt ->
      (* jit: block(V11,V3,V4,V5,V6,V7,V12,V10) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt))) alt)) in (* jit: V14=[label(V8)|V13] => inline_unify *)
      (if pl_unify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) ctx alt then (match !pending_wakeups with [] -> kk89 alt | _ -> flush_wakeups kk89 alt) else plFail alt))) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk90 alt | _ -> flush_wakeups kk90 alt) else plFail alt))), cp)))) in (* jit: V9=V15 => inline_unify *)
      (if pl_unify v9 v15 ctx alt then (match !pending_wakeups with [] -> kk91 alt | _ -> flush_wakeups kk91 alt) else plFail alt))) in (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then (match !pending_wakeups with [] -> kk92 alt | _ -> flush_wakeups kk92 alt) else plFail alt))

(* clause 2:  block_args(V0,V1,V2,V3,V4,[V3|V5],V6,V7,V8,V9,V10):-(V0<V1,V9=V20),(!,V20=V19),(arg(V0,V2,V16),V19=V18),block(V16,V3,V12,V6,V13,V17,V18,V15),(V11 is V0+1,V15=V14),block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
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
  (* arg 6: [V3|V5] *)
  let st, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h100 = head_of_CONS c and v5 = tail_of_CONS c in
        ((Jit.unify_sync v3 h100), v5))
    | `V _ as v ->
        let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v3 v5), v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v3 v5) (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> Jit.unify a10 v10 (fun alt -> flush_wakeups (fun alt -> p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v14 = plFreeVarWithID id and v15 = plFreeVarWithID (id + 1) and v17 = plFreeVarWithID (id + 2) and v13 = plFreeVarWithID (id + 3) and v12 = plFreeVarWithID (id + 4) and v18 = plFreeVarWithID (id + 5) and v19 = plFreeVarWithID (id + 6) and v20 = plFreeVarWithID (id + 7) in 
  (let kk99 = (fun alt ->
      (let kk98 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk97 = (fun alt ->
      (* jit: arg(V0,V2,V16) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v16 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v16 == pl_null then plFail alt else (fun alt ->
      (let kk96 = (fun alt ->
      (* jit: block(V16,V3,V12,V6,V13,V17,V18,V15) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V11 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk95 = (fun alt ->
      (* jit: block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V19=V18 => inline_unify *)
      (if pl_unify v19 v18 ctx alt then (match !pending_wakeups with [] -> kk96 alt | _ -> flush_wakeups kk96 alt) else plFail alt))) alt)) in (* jit: V20=V19 => inline_unify *)
      (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk97 = (fun alt ->
      (* jit: arg(V0,V2,V16) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v16 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v16 == pl_null then plFail alt else (fun alt ->
      (let kk96 = (fun alt ->
      (* jit: block(V16,V3,V12,V6,V13,V17,V18,V15) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V11 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk95 = (fun alt ->
      (* jit: block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V19=V18 => inline_unify *)
      (if pl_unify v19 v18 ctx alt then (match !pending_wakeups with [] -> kk96 alt | _ -> flush_wakeups kk96 alt) else plFail alt))) alt)) in (* jit: V20=V19 => inline_unify *)
      (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt))), cp)))) in (* jit: V9=V20 => inline_unify *)
      (if pl_unify v9 v20 ctx alt then (match !pending_wakeups with [] -> kk98 alt | _ -> flush_wakeups kk98 alt) else plFail alt))) in (* jit: V0<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk99 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then kk99 alt else plFail alt) in general ()))


(* ==========================================================================
   user:add/3

   %% clause 0:  add(V0,V1,V2):-V2 is V1+V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p26_c0 a0 a1 a2 ctx cc alt

(* clause 0:  add(V0,V1,V2):-V2 is V1+V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p26_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V2 is V1+V0 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v0)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o75 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:size/3

   %% clause 0:  size(V0,V1,V2):-(structure(V0),V1=V9),(!,V9=V7),(functor(V0,V8,V3),V7=V6),add(1,V6,V5),add(V3,V5,V4),size_args(1,V3,V0,V4,V2).
   %% clause 1:  size(V0,V1,V2):-(cons(V0),V1=V5),(!,V5=V4),add(2,V4,V3),size_args(1,2,V0,V3,V2).
   %% clause 2:  size(V0,V1,V2):-(atomic(V0),V1=V3),!,V3=V2.
   %% clause 3:  size(V0,V1,V2):-(var(V0),V1=V3),!,V3=V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)

(* clause 0:  size(V0,V1,V2):-(structure(V0),V1=V9),(!,V9=V7),(functor(V0,V8,V3),V7=V6),add(1,V6,V5),add(V3,V5,V4),size_args(1,V3,V0,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v6 = plFreeVarWithID (id + 2) and v7 = plFreeVarWithID (id + 3) and v9 = plFreeVarWithID (id + 4) in 
  (* jit: structure(V0) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk172 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk171 = (fun alt ->
      (* jit: functor(V0,V8,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v8, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk170 = (fun alt ->
      (* jit: add(1,V6,V5) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 ((`Int (Z.of_int (1)) : plTerm)) (v6) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: add(V3,V5,V4) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: size_args(1,V3,V0,V4,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v0) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk170 alt | _ -> flush_wakeups kk170 alt) else plFail alt))) alt)) in (* jit: V9=V7 => inline_unify *)
      (if pl_unify v9 v7 ctx alt then (match !pending_wakeups with [] -> kk171 alt | _ -> flush_wakeups kk171 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk171 = (fun alt ->
      (* jit: functor(V0,V8,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v8, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk170 = (fun alt ->
      (* jit: add(1,V6,V5) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 ((`Int (Z.of_int (1)) : plTerm)) (v6) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: add(V3,V5,V4) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: size_args(1,V3,V0,V4,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v0) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk170 alt | _ -> flush_wakeups kk170 alt) else plFail alt))) alt)) in (* jit: V9=V7 => inline_unify *)
      (if pl_unify v9 v7 ctx alt then (match !pending_wakeups with [] -> kk171 alt | _ -> flush_wakeups kk171 alt) else plFail alt))), cp)))) in (* jit: V1=V9 => inline_unify *)
      (if pl_unify v1 v9 ctx alt then (match !pending_wakeups with [] -> kk172 alt | _ -> flush_wakeups kk172 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 1:  size(V0,V1,V2):-(cons(V0),V1=V5),(!,V5=V4),add(2,V4,V3),size_args(1,2,V0,V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) in 
  (* jit: cons(V0) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk174 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk173 = (fun alt ->
      (* jit: add(2,V4,V3) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 ((`Int (Z.of_int (2)) : plTerm)) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: size_args(1,2,V0,V3,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v0) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then (match !pending_wakeups with [] -> kk173 alt | _ -> flush_wakeups kk173 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk173 = (fun alt ->
      (* jit: add(2,V4,V3) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 ((`Int (Z.of_int (2)) : plTerm)) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: size_args(1,2,V0,V3,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v0) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then (match !pending_wakeups with [] -> kk173 alt | _ -> flush_wakeups kk173 alt) else plFail alt))), cp)))) in (* jit: V1=V5 => inline_unify *)
      (if pl_unify v1 v5 ctx alt then (match !pending_wakeups with [] -> kk174 alt | _ -> flush_wakeups kk174 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 2:  size(V0,V1,V2):-(atomic(V0),V1=V3),!,V3=V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let kk175 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V3=V2 => inline_unify *)
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V3=V2 => inline_unify *)
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V1=V3 => inline_unify *)
      (if pl_unify v1 v3 ctx alt then (match !pending_wakeups with [] -> kk175 alt | _ -> flush_wakeups kk175 alt) else plFail alt))) alt else plFail alt)

(* clause 3:  size(V0,V1,V2):-(var(V0),V1=V3),!,V3=V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let kk176 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V3=V2 => inline_unify *)
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V3=V2 => inline_unify *)
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V1=V3 => inline_unify *)
      (if pl_unify v1 v3 ctx alt then (match !pending_wakeups with [] -> kk176 alt | _ -> flush_wakeups kk176 alt) else plFail alt))) alt else plFail alt)

(* ==========================================================================
   user:size_args/5

   %% clause 0:  size_args(V0,V1,V2,V3,V4):-(V0>V1,V3=V5),!,V5=V4.
   %% clause 1:  size_args(V0,V1,V2,V3,V4):-(V0=<V1,V3=V11),(!,V11=V10),(arg(V0,V2,V8),V10=V9),size(V8,V9,V7),(V5 is V0+1,V7=V6),size_args(V5,V1,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p20 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  size_args(V0,V1,V2,V3,V4):-(V0>V1,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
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
  p20_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk127 = (fun alt ->
      (let kk126 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk126 alt | _ -> flush_wakeups kk126 alt) else plFail alt))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk127 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk127 alt else plFail alt) in general ()))

(* clause 1:  size_args(V0,V1,V2,V3,V4):-(V0=<V1,V3=V11),(!,V11=V10),(arg(V0,V2,V8),V10=V9),size(V8,V9,V7),(V5 is V0+1,V7=V6),size_args(V5,V1,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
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
  p20_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p20_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) in 
  (let kk132 = (fun alt ->
      (let kk131 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk130 = (fun alt ->
      (* jit: arg(V0,V2,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk129 = (fun alt ->
      (* jit: size(V8,V9,V7) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk128 = (fun alt ->
      (* jit: size_args(V5,V1,V2,V6,V4) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk128 alt | _ -> flush_wakeups kk128 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk129 alt | _ -> flush_wakeups kk129 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk130 alt | _ -> flush_wakeups kk130 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk130 = (fun alt ->
      (* jit: arg(V0,V2,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk129 = (fun alt ->
      (* jit: size(V8,V9,V7) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk128 = (fun alt ->
      (* jit: size_args(V5,V1,V2,V6,V4) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk128 alt | _ -> flush_wakeups kk128 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk129 alt | _ -> flush_wakeups kk129 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk130 alt | _ -> flush_wakeups kk130 alt) else plFail alt))), cp)))) in (* jit: V3=V11 => inline_unify *)
      (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk131 alt | _ -> flush_wakeups kk131 alt) else plFail alt))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk132 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk132 alt else plFail alt) in general ()))


(* ==========================================================================
   user:unify_block/8

   %% clause 0:  unify_block(last,V0,V1,V2,V2,[V4|V3],V5,V6):-(!,V5=V8),V8=[add(V1,h),jump(V4)|V7],size(V0,0,V1),V7=V6.
   %% clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8 is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Atom s -> (match s with "last" -> p9_c0_k a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | "nonlast" -> p9_c1_k a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unify_block(last,V0,V1,V2,V2,[V4|V3],V5,V6):-(!,V5=V8),V8=[add(V1,h),jump(V4)|V7],size(V0,0,V1),V7=V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: last *)
  let[@local] ok45 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: [V4|V3] *)
  let st, v4, v3 = match pl_deref a5 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p9_c0_body v0 v1 v2 v4 v3 v5 v6 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "last" || Stdlib.String.equal a "last" then ok45 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "last" : plTerm); ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: last *)
and p9_c0_k a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: [V4|V3] *)
  let st, v4, v3 = match pl_deref a5 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p9_c0_body v0 v1 v2 v4 v3 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 (`Atom "last" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 (Jit.cons v4 v3) (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v4 v3 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v4 v3 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk44 = (fun alt ->
      (let kk43 = (fun alt ->
      (* jit: size(V0,0,V1) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) ((`Int (Z.of_int (0)) : plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V8=[add(V1,h),jump(V4)|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons ((pl_callable "add" [| v1; (`Atom "h" : plTerm) |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) ctx alt then (match !pending_wakeups with [] -> kk43 alt | _ -> flush_wakeups kk43 alt) else plFail alt))) in (* jit: V5=V8 => inline_unify *)
      (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk44 = (fun alt ->
      (let kk43 = (fun alt ->
      (* jit: size(V0,0,V1) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) ((`Int (Z.of_int (0)) : plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V8=[add(V1,h),jump(V4)|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons ((pl_callable "add" [| v1; (`Atom "h" : plTerm) |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) ctx alt then (match !pending_wakeups with [] -> kk43 alt | _ -> flush_wakeups kk43 alt) else plFail alt))) in (* jit: V5=V8 => inline_unify *)
      (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt))), cp)))

(* clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8 is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: nonlast *)
  let[@local] ok50 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V5|V4] *)
  let st, v5, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        let v5 = head_of_CONS c and v4 = tail_of_CONS c in
        (Ok, v5, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "nonlast" || Stdlib.String.equal a "nonlast" then ok50 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "nonlast" : plTerm); ok50 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: nonlast *)
and p9_c1_k a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V5|V4] *)
  let st, v5, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        let v5 = head_of_CONS c and v4 = tail_of_CONS c in
        (Ok, v5, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v5 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 (`Atom "nonlast" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v5 v4) (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v9 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk49 = (fun alt ->
      (let kk48 = (fun alt ->
      (* jit: size(V0,0,V1) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) ((`Int (Z.of_int (0)) : plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is-V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o47 ~me:Jit.me_is n1)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk46 = (fun alt ->
      (* jit: block(V0,V8,0,V2,V3,V4,V9,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) ((`Int (Z.of_int (0)) : plTerm)) (v2) (v3) (v4) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V11=[add(V1,h)|V10] => inline_unify *)
      (if pl_unify v11 (Jit.cons ((pl_callable "add" [| v1; (`Atom "h" : plTerm) |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk48 alt | _ -> flush_wakeups kk48 alt) else plFail alt))) in (* jit: V6=V11 => inline_unify *)
      (if pl_unify v6 v11 ctx alt then (match !pending_wakeups with [] -> kk49 alt | _ -> flush_wakeups kk49 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk49 = (fun alt ->
      (let kk48 = (fun alt ->
      (* jit: size(V0,0,V1) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) ((`Int (Z.of_int (0)) : plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8 is-V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v8 = (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o47 ~me:Jit.me_is n1)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk46 = (fun alt ->
      (* jit: block(V0,V8,0,V2,V3,V4,V9,V7) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) ((`Int (Z.of_int (0)) : plTerm)) (v2) (v3) (v4) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V11=[add(V1,h)|V10] => inline_unify *)
      (if pl_unify v11 (Jit.cons ((pl_callable "add" [| v1; (`Atom "h" : plTerm) |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk48 alt | _ -> flush_wakeups kk48 alt) else plFail alt))) in (* jit: V6=V11 => inline_unify *)
      (if pl_unify v6 v11 ctx alt then (match !pending_wakeups with [] -> kk49 alt | _ -> flush_wakeups kk49 alt) else plFail alt))), cp)))


(* ==========================================================================
   user:unify_writemode/7

   %% clause 0:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(my_compound(V1),V5=V13),(!,V13=V12),V12=[move(V11^h,[V0])|V10],(termtag(V1,V11),V10=V9),unify_block(V3,V1,V7,V2,V8,V4,V9,V6).
   %% clause 1:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(atomic(V1),V5=V8),(!,V8=V7),V7=[move(tatm^V1,[V0])|V6].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(my_compound(V1),V5=V13),(!,V13=V12),V12=[move(V11^h,[V0])|V10],(termtag(V1,V11),V10=V9),unify_block(V3,V1,V7,V2,V8,V4,V9,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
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
  p21_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) and v12 = plFreeVarWithID (id + 5) and v13 = plFreeVarWithID (id + 6) in 
  (* jit: my_compound(V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk136 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk135 = (fun alt ->
      (let kk134 = (fun alt ->
      (* jit: termtag(V1,V11) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk133 = (fun alt ->
      (* jit: unify_block(V3,V1,V7,V2,V8,V4,V9,V6) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk133 alt | _ -> flush_wakeups kk133 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V12=[move(V11^h,[V0])|V10] => inline_unify *)
      (if pl_unify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; (`Atom "h" : plTerm) |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk134 alt | _ -> flush_wakeups kk134 alt) else plFail alt))) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk135 alt | _ -> flush_wakeups kk135 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk135 = (fun alt ->
      (let kk134 = (fun alt ->
      (* jit: termtag(V1,V11) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk133 = (fun alt ->
      (* jit: unify_block(V3,V1,V7,V2,V8,V4,V9,V6) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk133 alt | _ -> flush_wakeups kk133 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V12=[move(V11^h,[V0])|V10] => inline_unify *)
      (if pl_unify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; (`Atom "h" : plTerm) |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk134 alt | _ -> flush_wakeups kk134 alt) else plFail alt))) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk135 alt | _ -> flush_wakeups kk135 alt) else plFail alt))), cp)))) in (* jit: V5=V13 => inline_unify *)
      (if pl_unify v5 v13 ctx alt then (match !pending_wakeups with [] -> kk136 alt | _ -> flush_wakeups kk136 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 1:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(atomic(V1),V5=V8),(!,V8=V7),V7=[move(tatm^V1,[V0])|V6]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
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
  p21_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p21_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) in 
  (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then (fun alt ->
      (let kk138 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk137 = (fun alt ->
      (* jit: V7=[move(tatm^V1,[V0])|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tatm" : plTerm); v1 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v6) ctx alt then cc alt else plFail alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk137 alt | _ -> flush_wakeups kk137 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk137 = (fun alt ->
      (* jit: V7=[move(tatm^V1,[V0])|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tatm" : plTerm); v1 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v6) ctx alt then cc alt else plFail alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk137 alt | _ -> flush_wakeups kk137 alt) else plFail alt))), cp)))) in (* jit: V5=V8 => inline_unify *)
      (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk138 alt | _ -> flush_wakeups kk138 alt) else plFail alt))) alt else plFail alt)


(* ==========================================================================
   user:init/8

   %% clause 0:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(nonvar(V1),V6=V15),(!,V15=V14),(termtag(V1,V12),V14=V13),V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10],(unify_writemode(V0,V1,V2,V4,V5,V11,[]),V10=V8),unify_readmode(V0,V1,V2,V3,V5,V9,[]),V8=V7.
   %% clause 1:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(var(V1),V6=V9),(!,V9=V8),unify_var(V0,V1,V2,V3,V8,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)

(* clause 0:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(nonvar(V1),V6=V15),(!,V15=V14),(termtag(V1,V12),V14=V13),V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10],(unify_writemode(V0,V1,V2,V4,V5,V11,[]),V10=V8),unify_readmode(V0,V1,V2,V3,V5,V9,[]),V8=V7. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: V7 *)
  let v7 = a7 in
  p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v8 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v11 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v12 = plFreeVarWithID (id + 5) and v14 = plFreeVarWithID (id + 6) and v15 = plFreeVarWithID (id + 7) in 
  (* jit: nonvar(V1) => inline_test *)
      (if pl_is_nonvar (v1) then (fun alt ->
      (let kk8 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk7 = (fun alt ->
      (* jit: termtag(V1,V12) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk6 = (fun alt ->
      (let kk5 = (fun alt ->
      (* jit: unify_writemode(V0,V1,V2,V4,V5,V11,[]) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk4 = (fun alt ->
      (* jit: unify_readmode(V0,V1,V2,V3,V5,V9,[]) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V10=V8 => inline_unify *)
      (if pl_unify v10 v8 ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10] => inline_unify *)
      (if pl_unify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; (`Atom "fail" : plTerm) |]) :> plTerm) v10)) ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk7 alt | _ -> flush_wakeups kk7 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk7 = (fun alt ->
      (* jit: termtag(V1,V12) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk6 = (fun alt ->
      (let kk5 = (fun alt ->
      (* jit: unify_writemode(V0,V1,V2,V4,V5,V11,[]) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk4 = (fun alt ->
      (* jit: unify_readmode(V0,V1,V2,V3,V5,V9,[]) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V10=V8 => inline_unify *)
      (if pl_unify v10 v8 ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10] => inline_unify *)
      (if pl_unify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; (`Atom "fail" : plTerm) |]) :> plTerm) v10)) ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V15=V14 => inline_unify *)
      (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk7 alt | _ -> flush_wakeups kk7 alt) else plFail alt))), cp)))) in (* jit: V6=V15 => inline_unify *)
      (if pl_unify v6 v15 ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt))) alt else plFail alt)

(* clause 1:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(var(V1),V6=V9),(!,V9=V8),unify_var(V0,V1,V2,V3,V8,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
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
  (* arg 8: V7 *)
  let v7 = a7 in
  p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) in 
  (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (let kk10 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk9 = (fun alt ->
      (* jit: unify_var(V0,V1,V2,V3,V8,V7) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk9 = (fun alt ->
      (* jit: unify_var(V0,V1,V2,V3,V8,V7) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt))), cp)))) in (* jit: V6=V9 => inline_unify *)
      (if pl_unify v6 v9 ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt))) alt else plFail alt)

(* ==========================================================================
   user:unify_readmode/7

   %% clause 0:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(structure(V1),V5=V12),(!,V12=V11),V11=[equal([V0],tatm^(V10/V7),fail)|V9],(functor(V1,V10,V7),V9=V8),unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6).
   %% clause 1:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(cons(V1),V5=V8),(!,V8=V7),unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6).
   %% clause 2:  unify_readmode(V0,V1,V2,V2,V3,V4,V5):-(atomic(V1),V4=V7),(!,V7=V6),V6=[equal(V0,tatm^V1,fail)|V5].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)

(* clause 0:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(structure(V1),V5=V12),(!,V12=V11),V11=[equal([V0],tatm^(V10/V7),fail)|V9],(functor(V1,V10,V7),V9=V8),unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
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
  p12_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v8 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v7 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) and v12 = plFreeVarWithID (id + 5) in 
  (* jit: structure(V1) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk64 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk63 = (fun alt ->
      (let kk62 = (fun alt ->
      (let kk61 = (fun alt ->
      (let kk60 = (fun alt ->
      (* jit: unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 ((`Int (Z.of_int (1)) : plTerm)) (v7) (v1) (v2) (v3) ((`Int (Z.of_int (0)) : plTerm)) (v0) (v4) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk60 alt | _ -> flush_wakeups kk60 alt) else plFail alt))) in (* jit: functor(V1,V10,V7) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v10) (v7) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk61 alt | _ -> flush_wakeups kk61 alt) else plFail alt))) in (* jit: V11=[equal([V0],tatm^(V10/V7),fail)|V9] => inline_unify *)
      (if pl_unify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.nil); ((pl_callable "^" [| (`Atom "tatm" : plTerm); ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) v9) ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt))) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk63 alt | _ -> flush_wakeups kk63 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk63 = (fun alt ->
      (let kk62 = (fun alt ->
      (let kk61 = (fun alt ->
      (let kk60 = (fun alt ->
      (* jit: unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 ((`Int (Z.of_int (1)) : plTerm)) (v7) (v1) (v2) (v3) ((`Int (Z.of_int (0)) : plTerm)) (v0) (v4) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk60 alt | _ -> flush_wakeups kk60 alt) else plFail alt))) in (* jit: functor(V1,V10,V7) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v10) (v7) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk61 alt | _ -> flush_wakeups kk61 alt) else plFail alt))) in (* jit: V11=[equal([V0],tatm^(V10/V7),fail)|V9] => inline_unify *)
      (if pl_unify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.nil); ((pl_callable "^" [| (`Atom "tatm" : plTerm); ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) v9) ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt))) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk63 alt | _ -> flush_wakeups kk63 alt) else plFail alt))), cp)))) in (* jit: V5=V12 => inline_unify *)
      (if pl_unify v5 v12 ctx alt then (match !pending_wakeups with [] -> kk64 alt | _ -> flush_wakeups kk64 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 1:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(cons(V1),V5=V8),(!,V8=V7),unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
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
  p12_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) in 
  (* jit: cons(V1) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk66 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk65 = (fun alt ->
      (* jit: unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v1) (v2) (v3) ((`Int (Z.of_int (-1)) : plTerm)) (v0) (v4) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk65 alt | _ -> flush_wakeups kk65 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk65 = (fun alt ->
      (* jit: unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 ((`Int (Z.of_int (1)) : plTerm)) ((`Int (Z.of_int (2)) : plTerm)) (v1) (v2) (v3) ((`Int (Z.of_int (-1)) : plTerm)) (v0) (v4) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk65 alt | _ -> flush_wakeups kk65 alt) else plFail alt))), cp)))) in (* jit: V5=V8 => inline_unify *)
      (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk66 alt | _ -> flush_wakeups kk66 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 2:  unify_readmode(V0,V1,V2,V2,V3,V4,V5):-(atomic(V1),V4=V7),(!,V7=V6),V6=[equal(V0,tatm^V1,fail)|V5]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in 
  (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then (fun alt ->
      (let kk68 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk67 = (fun alt ->
      (* jit: V6=[equal(V0,tatm^V1,fail)|V5] => inline_unify *)
      (if pl_unify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| (`Atom "tatm" : plTerm); v1 |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) v5) ctx alt then cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk67 = (fun alt ->
      (* jit: V6=[equal(V0,tatm^V1,fail)|V5] => inline_unify *)
      (if pl_unify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| (`Atom "tatm" : plTerm); v1 |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) v5) ctx alt then cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt))), cp)))) in (* jit: V4=V7 => inline_unify *)
      (if pl_unify v4 v7 ctx alt then (match !pending_wakeups with [] -> kk68 alt | _ -> flush_wakeups kk68 alt) else plFail alt))) alt else plFail alt)

(* ==========================================================================
   user:unify_args/10

   %% clause 0:  unify_args(V0,V1,V2,V3,V3,V4,V5,V6,V7,V8):-(V0>V1,V7=V9),!,V9=V8.
   %% clause 1:  unify_args(V0,V1,V2,V3,V4,V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V12),(!,V12=V11),unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10).
   %% clause 2:  unify_args(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-(V0<V1,V8=V16),(!,V16=V15),unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13),(V10 is V0+1,V13=V12),unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)

(* clause 0:  unify_args(V0,V1,V2,V3,V3,V4,V5,V6,V7,V8):-(V0>V1,V7=V9),!,V9=V8. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  p13_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (let kk70 = (fun alt ->
      (let kk69 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V7=V9 => inline_unify *)
      (if pl_unify v7 v9 ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk70 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk70 alt else plFail alt) in general ()))

(* clause 1:  unify_args(V0,V1,V2,V3,V4,V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V12),(!,V12=V11),unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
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
  (* arg 8: [V8|V7] *)
  let st, v8, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        let v8 = head_of_CONS c and v7 = tail_of_CONS c in
        (Ok, v8, v7)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v8 v7); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  p13_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v8 = plFreeVarWithID (id + 7) and v7 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v8 v7) (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v11 = plFreeVarWithID id and v12 = plFreeVarWithID (id + 1) in 
  (let kk73 = (fun alt ->
      (let kk72 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk71 = (fun alt ->
      (* jit: unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) ((`Atom "last" : plTerm)) (v7) (v11) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk71 alt | _ -> flush_wakeups kk71 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk71 = (fun alt ->
      (* jit: unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) ((`Atom "last" : plTerm)) (v7) (v11) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk71 alt | _ -> flush_wakeups kk71 alt) else plFail alt))), cp)))) in (* jit: V9=V12 => inline_unify *)
      (if pl_unify v9 v12 ctx alt then (match !pending_wakeups with [] -> kk72 alt | _ -> flush_wakeups kk72 alt) else plFail alt))) in (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then (match !pending_wakeups with [] -> kk73 alt | _ -> flush_wakeups kk73 alt) else plFail alt))

(* clause 2:  unify_args(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-(V0<V1,V8=V16),(!,V16=V15),unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13),(V10 is V0+1,V13=V12),unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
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
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p13_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v12 = plFreeVarWithID id and v13 = plFreeVarWithID (id + 1) and v14 = plFreeVarWithID (id + 2) and v11 = plFreeVarWithID (id + 3) and v15 = plFreeVarWithID (id + 4) and v16 = plFreeVarWithID (id + 5) in 
  (let kk78 = (fun alt ->
      (let kk77 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk76 = (fun alt ->
      (* jit: unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) ((`Atom "nonlast" : plTerm)) (v14) (v15) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V10 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk74 = (fun alt ->
      (* jit: unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk74 alt | _ -> flush_wakeups kk74 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V16=V15 => inline_unify *)
      (if pl_unify v16 v15 ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk76 = (fun alt ->
      (* jit: unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) ((`Atom "nonlast" : plTerm)) (v14) (v15) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V10 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o75 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk74 = (fun alt ->
      (* jit: unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V13=V12 => inline_unify *)
      (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk74 alt | _ -> flush_wakeups kk74 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V16=V15 => inline_unify *)
      (if pl_unify v16 v15 ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt))), cp)))) in (* jit: V8=V16 => inline_unify *)
      (if pl_unify v8 v16 ctx alt then (match !pending_wakeups with [] -> kk77 alt | _ -> flush_wakeups kk77 alt) else plFail alt))) in (* jit: V0<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk78 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then kk78 alt else plFail alt) in general ()))

(* ==========================================================================
   user:unify_arg/10

   %% clause 0:  unify_arg(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V8=[move([V5+V15],V10)|V14],((V15 is V0+V4,incl(V10,V2,V12),arg(V0,V1,V11)),V14=V13),init(V10,V11,V12,V3,V6,V7,V13,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p25 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt

(* clause 0:  unify_arg(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V8=[move([V5+V15],V10)|V14],((V15 is V0+V4,incl(V10,V2,V12),arg(V0,V1,V11)),V14=V13),init(V10,V11,V12,V3,V6,V7,V13,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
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
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p25_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v13 = plFreeVarWithID id and v12 = plFreeVarWithID (id + 1) and v14 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v15 = plFreeVarWithID (id + 4) in 
  (let kk169 = (fun alt ->
      (let kk168 = (fun alt ->
      (* jit: incl(V10,V2,V12) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v10) (v2) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: arg(V0,V1,V11) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v11 = fn__arg_3_iio ~me:k__arg_3 (v0) (v1) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (let kk167 = (fun alt ->
      (* jit: init(V10,V11,V12,V3,V6,V7,V13,V9) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v10) (v11) (v12) (v3) (v6) (v7) (v13) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk167 alt | _ -> flush_wakeups kk167 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V15 is V0+V4 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v15 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk168 alt | _ -> flush_wakeups kk168 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o75 ~me:Jit.me_is n1 n2) in if pl_unify v15 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk168 alt | _ -> flush_wakeups kk168 alt) else plFail alt) in general ()))) in (* jit: V8=[move([V5+V15],V10)|V14] => inline_unify *)
      (if pl_unify v8 (Jit.cons ((pl_callable "move" [| (Jit.cons ((pl_callable "+" [| v5; v15 |]) :> plTerm) Jit.nil); v10 |]) :> plTerm) v14) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt))


(* ==========================================================================
   user:uninit/6

   %% clause 0:  uninit(V0,V1,V2,V3,V4,V5):-(my_compound(V1),V4=V14),(!,V14=V13),V13=[move(V12^h,V0)|V11],(termtag(V1,V12),V11=V10),unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6),incl(V0,V7,V3),V6=V5.
   %% clause 1:  uninit(V0,V1,V2,V3,V4,V5):-(atomic(V1),V4=V8),(!,V8=V7),V7=[move(tatm^V1,V0)|V6],incl(V0,V2,V3),V6=V5.
   %% clause 2:  uninit(V0,V1,V2,V3,V4,V5):-(var(V1),V4=V7),(!,V7=V6),unify_var(V0,V1,V2,V3,V6,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  uninit(V0,V1,V2,V3,V4,V5):-(my_compound(V1),V4=V14),(!,V14=V13),V13=[move(V12^h,V0)|V11],(termtag(V1,V12),V11=V10),unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6),incl(V0,V7,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p10_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v6 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v7 = plFreeVarWithID (id + 2) and v8 = plFreeVarWithID (id + 3) and v10 = plFreeVarWithID (id + 4) and v11 = plFreeVarWithID (id + 5) and v12 = plFreeVarWithID (id + 6) and v13 = plFreeVarWithID (id + 7) and v14 = plFreeVarWithID (id + 8) in 
  (* jit: my_compound(V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk54 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk53 = (fun alt ->
      (let kk52 = (fun alt ->
      (* jit: termtag(V1,V12) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk51 = (fun alt ->
      (* jit: unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 ((`Atom "nonlast" : plTerm)) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: incl(V0,V7,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk51 alt | _ -> flush_wakeups kk51 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V13=[move(V12^h,V0)|V11] => inline_unify *)
      (if pl_unify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; (`Atom "h" : plTerm) |]) :> plTerm); v0 |]) :> plTerm) v11) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt))) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk53 alt | _ -> flush_wakeups kk53 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk53 = (fun alt ->
      (let kk52 = (fun alt ->
      (* jit: termtag(V1,V12) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk51 = (fun alt ->
      (* jit: unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 ((`Atom "nonlast" : plTerm)) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: incl(V0,V7,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk51 alt | _ -> flush_wakeups kk51 alt) else plFail alt))) alt) alt else plFail alt)) in (* jit: V13=[move(V12^h,V0)|V11] => inline_unify *)
      (if pl_unify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; (`Atom "h" : plTerm) |]) :> plTerm); v0 |]) :> plTerm) v11) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt))) in (* jit: V14=V13 => inline_unify *)
      (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk53 alt | _ -> flush_wakeups kk53 alt) else plFail alt))), cp)))) in (* jit: V4=V14 => inline_unify *)
      (if pl_unify v4 v14 ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 1:  uninit(V0,V1,V2,V3,V4,V5):-(atomic(V1),V4=V8),(!,V8=V7),V7=[move(tatm^V1,V0)|V6],incl(V0,V2,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p10_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (* jit: atomic(V1) => inline_test *)
      (if pl_is_atomic (v1) then (fun alt ->
      (let kk57 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk56 = (fun alt ->
      (let kk55 = (fun alt ->
      (* jit: incl(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=[move(tatm^V1,V0)|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tatm" : plTerm); v1 |]) :> plTerm); v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk55 alt | _ -> flush_wakeups kk55 alt) else plFail alt))) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk56 alt | _ -> flush_wakeups kk56 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk56 = (fun alt ->
      (let kk55 = (fun alt ->
      (* jit: incl(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=[move(tatm^V1,V0)|V6] => inline_unify *)
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| (`Atom "tatm" : plTerm); v1 |]) :> plTerm); v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk55 alt | _ -> flush_wakeups kk55 alt) else plFail alt))) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk56 alt | _ -> flush_wakeups kk56 alt) else plFail alt))), cp)))) in (* jit: V4=V8 => inline_unify *)
      (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk57 alt | _ -> flush_wakeups kk57 alt) else plFail alt))) alt else plFail alt)

(* clause 2:  uninit(V0,V1,V2,V3,V4,V5):-(var(V1),V4=V7),(!,V7=V6),unify_var(V0,V1,V2,V3,V6,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p10_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p10_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in 
  (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (let kk59 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk58 = (fun alt ->
      (* jit: unify_var(V0,V1,V2,V3,V6,V5) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk58 alt | _ -> flush_wakeups kk58 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk58 = (fun alt ->
      (* jit: unify_var(V0,V1,V2,V3,V6,V5) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk58 alt | _ -> flush_wakeups kk58 alt) else plFail alt))), cp)))) in (* jit: V4=V7 => inline_unify *)
      (if pl_unify v4 v7 ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt))) alt else plFail alt)


(* ==========================================================================
   user:unify/6

   %% clause 0:  unify(V0,V1,V2,V3,V4,V5):-(\+in(V0,V2),V4=V7),(!,V7=V6),uninit(V0,V1,V2,V3,V6,V5).
   %% clause 1:  unify(V0,V1,V2,V3,V4,V5):-(in(V0,V2),V4=V8),(!,V8=V7),init(V0,V1,V2,V3,nonlast,V6,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  unify(V0,V1,V2,V3,V4,V5):-(\+in(V0,V2),V4=V7),(!,V7=V6),uninit(V0,V1,V2,V3,V6,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p22_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in 
  (let alt142 = alt in let alt = plPushAlt (fun alt ->
      (let kk140 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk139 = (fun alt ->
      (* jit: uninit(V0,V1,V2,V3,V6,V5) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk139 alt | _ -> flush_wakeups kk139 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk139 = (fun alt ->
      (* jit: uninit(V0,V1,V2,V3,V6,V5) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk139 alt | _ -> flush_wakeups kk139 alt) else plFail alt))), cp)))) in (* jit: V4=V7 => inline_unify *)
      (if pl_unify v4 v7 ctx alt then (match !pending_wakeups with [] -> kk140 alt | _ -> flush_wakeups kk140 alt) else plFail alt))) alt142 in let cut141 = alt in (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt142; plFail alt142) alt) alt else plFail alt))

(* clause 1:  unify(V0,V1,V2,V3,V4,V5):-(in(V0,V2),V4=V8),(!,V8=V7),init(V0,V1,V2,V3,nonlast,V6,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p22_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (* jit: in(V0,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk144 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk143 = (fun alt ->
      (* jit: init(V0,V1,V2,V3,nonlast,V6,V7,V5) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) ((`Atom "nonlast" : plTerm)) (v6) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk143 alt | _ -> flush_wakeups kk143 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk143 = (fun alt ->
      (* jit: init(V0,V1,V2,V3,nonlast,V6,V7,V5) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) ((`Atom "nonlast" : plTerm)) (v6) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk143 alt | _ -> flush_wakeups kk143 alt) else plFail alt))), cp)))) in (* jit: V4=V8 => inline_unify *)
      (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk144 alt | _ -> flush_wakeups kk144 alt) else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:u/4

   %% clause 0:  u(V0,V1,V2,V3):-unify(V0,V1,V2,V4,V3,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p14_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  u(V0,V1,V2,V3):-unify(V0,V1,V2,V4,V3,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p14_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: unify(V0,V1,V2,V4,V3,[]) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v1) (v2) (v4) (v3) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-u(V3,[1,V4],[V3],V2),size(V2,0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-u(V3,[1,V4],[V3],V2),size(V2,0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p11_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in 
  (* jit: u(V3,[1,V4],[V3],V2) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v3) ((Jit.cons (`Int (Z.of_int (1)) : plTerm) (Jit.cons v4 Jit.nil))) ((Jit.cons v3 Jit.nil)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: size(V2,0,V0) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) ((`Int (Z.of_int (0)) : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p27_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "865fef52318724ea57c3e2327e6702a6" (fun () ->
  let batch = "865fef52318724ea57c3e2327e6702a6" in
  Jit.install batch "user" "in_2" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init" 8 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "in" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "incl" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "termtag" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "incl_3" 5 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "my_compound" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "make_word" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init_var" 5 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unify_block" 8 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "uninit" 6 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unify_readmode" 7 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "unify_args" 10 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "u" 4 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "incl_2" 3 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "block_args" 11 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "structure" 1 (fun args ctx cc alt -> p17 args.(0) ctx cc alt);
  Jit.install batch "user" "unify_var" 6 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "cons" 1 (fun args ctx cc alt -> p19 args.(0) ctx cc alt);
  Jit.install batch "user" "size_args" 5 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unify_writemode" 7 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "unify" 6 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "block" 8 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "make_slots" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "unify_arg" 10 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "add" 3 (fun args ctx cc alt -> p26 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p27 args.(0) ctx cc alt);
  Jit.install batch "user" "size" 3 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) ctx cc alt);
  ())
