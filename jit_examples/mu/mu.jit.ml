[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m14 = Jit.module_ "user"
let r31 = Jit.find_ref "user" "length" 2
(* [i] *)
let k32 : plTerm = (`List ((`Atom "i" : plTerm), []) : plTerm)
(* [i,u] *)
let k33 : plTerm = (`List ((`Atom "i" : plTerm), [(`Atom "u" : plTerm)]) : plTerm)
(* [m,i] *)
let k38 : plTerm = (`List ((`Atom "m" : plTerm), [(`Atom "i" : plTerm)]) : plTerm)
(* [[a,m,i]] *)
let k39 : plTerm = (`List ((`List ((`Atom "a" : plTerm), [(`Atom "m" : plTerm); (`Atom "i" : plTerm)]) : plTerm), []) : plTerm)
let o41 = Jit.op2 "-"
(* [m,u,i,i,u] *)
let k45 : plTerm = (`List ((`Atom "m" : plTerm), [(`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)]) : plTerm)
(* [u,i,i,u] *)
let k46 : plTerm = (`List ((`Atom "u" : plTerm), [(`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)]) : plTerm)



(* ==========================================================================
   user:rule3/2

   %% clause 0:  rule3([i,i,i|V0],[u|V0]).
   %% clause 1:  rule3([V1|V2],[V1|V0]):-rule3(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c1_k a0 ah at a1 ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = (`Atom "i" : plTerm) and at = (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p0_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p0_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p0_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p0_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  rule3([i,i,i|V0],[u|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [i,i,i|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h1 = head_of_CONS c and t2 = tail_of_CONS c in
        match Jit.match_atom h1 (`Atom "i" : plTerm) "i" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t2 with
          | #is_CONS as c ->
              (let h3 = head_of_CONS c and t4 = tail_of_CONS c in
              match Jit.match_atom h3 (`Atom "i" : plTerm) "i" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              match pl_deref t4 with
                | #is_CONS as c ->
                    (let h5 = head_of_CONS c and v0 = tail_of_CONS c in
                    ((Jit.match_atom h5 (`Atom "i" : plTerm) "i"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) v0); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0))); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h6 = head_of_CONS c and t7 = tail_of_CONS c in
        match Jit.match_atom h6 (`Atom "u" : plTerm) "u" with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t7)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [i,i,i|V0] *)
and p0_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: i *)
  let[@local] ok13 () =
  (* arg 1, tail: [i,i|V0] *)
  let st, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and t9 = tail_of_CONS c in
        match Jit.match_atom h8 (`Atom "i" : plTerm) "i" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t9 with
          | #is_CONS as c ->
              (let h10 = head_of_CONS c and v0 = tail_of_CONS c in
              ((Jit.match_atom h10 (`Atom "i" : plTerm) "i"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h11 = head_of_CONS c and t12 = tail_of_CONS c in
        match Jit.match_atom h11 (`Atom "u" : plTerm) "u" with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t12)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok13 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok13 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0))) (fun alt -> Jit.unify a1 (Jit.cons (`Atom "u" : plTerm) v0) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  rule3([V1|V2],[V1|V0]):-rule3(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h15 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h15), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V2] *)
and p0_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p0_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h16 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h16), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (* jit: rule3(V2,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v0) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule4/2

   %% clause 0:  rule4([u,u|V0],V0).
   %% clause 1:  rule4([V1|V2],[V1|V0]):-rule4(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c1_k a0 ah at a1 ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = (`Atom "u" : plTerm) and at = (Jit.cons (`Atom "u" : plTerm) v0) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p2_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p2_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p2_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p2_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  rule4([u,u|V0],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [u,u|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h21 = head_of_CONS c and t22 = tail_of_CONS c in
        match Jit.match_atom h21 (`Atom "u" : plTerm) "u" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t22 with
          | #is_CONS as c ->
              (let h23 = head_of_CONS c and v0 = tail_of_CONS c in
              ((Jit.match_atom h23 (`Atom "u" : plTerm) "u"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) (Jit.cons (`Atom "u" : plTerm) v0)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [u,u|V0] *)
and p2_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: u *)
  let[@local] ok25 () =
  (* arg 1, tail: [u|V0] *)
  let st, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h24 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.match_atom h24 (`Atom "u" : plTerm) "u"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "u" || Stdlib.String.equal a "u" then ok25 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "u" : plTerm); ok25 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons (`Atom "u" : plTerm) (Jit.cons (`Atom "u" : plTerm) v0)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  rule4([V1|V2],[V1|V0]):-rule4(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h26 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h26), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v1 v2 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V2] *)
and p2_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h27 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h27), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (* jit: rule4(V2,V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v0) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule1/2

   %% clause 0:  rule1([i],[i,u]).
   %% clause 1:  rule1([V1|V2],[V1|V0]):-rule1(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p5_c1_k a0 ah at a1 ctx cc alt)) alt) in let ah = (`Atom "i" : plTerm) and at = Jit.nil in Jit.bind_plain v (`Cons (ah, at) : plTerm); p5_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p5_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p5_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p5_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p5_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p5_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p5_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p5_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  rule1([i],[i,u]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [i] *)
  match Jit.match_ground a0 k32 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k33 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [i] *)
and p5_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p5_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: i *)
  let[@local] ok35 () =
  (* arg 1, tail: [] *)
  let[@local] ok34 () =
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k33 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref at with
   | `Nil _ -> ok34 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok34 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref ah with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok35 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok35 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k32 (fun alt -> Jit.unify a1 k33 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  rule1([V1|V2],[V1|V0]):-rule1(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h36 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h36), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v1 v2 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V2] *)
and p5_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p5_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h37 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h37), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (* jit: rule1(V2,V0) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v0) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:concatenate/3

   %% clause 0:  concatenate([],V0,V0).
   %% clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p3_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p3_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p3_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  concatenate([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok28 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok28 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok28 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p3_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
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
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h29), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p3_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h30 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h30), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: concatenate(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule2/2

   %% clause 0:  rule2([m|V1],[m|V0]):-concatenate(V1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let v1 = plFreshVar () in  let ah = (`Atom "m" : plTerm) and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p8_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p8_c0 a0 a1 ctx cc alt
  | `Cons (ah, at) -> p8_c0_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p8_c0_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p8_c0_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  rule2([m|V1],[m|V0]):-concatenate(V1,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [m|V1] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h48 = head_of_CONS c and v1 = tail_of_CONS c in
        ((Jit.match_atom h48 (`Atom "m" : plTerm) "m"), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "m" : plTerm) v1); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [m|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h49 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.match_atom h49 (`Atom "m" : plTerm) "m"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "m" : plTerm) v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [m|V1] *)
and p8_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p8_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: m *)
  let[@local] ok51 () =
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: [m|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h50 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.match_atom h50 (`Atom "m" : plTerm) "m"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "m" : plTerm) v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v1 v0 ctx cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "m" || Stdlib.String.equal a "m" then ok51 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "m" : plTerm); ok51 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (Jit.cons (`Atom "m" : plTerm) v1) (fun alt -> Jit.unify a1 (Jit.cons (`Atom "m" : plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: concatenate(V1,V1,V0) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v1) (v0) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule/3

   %% clause 0:  rule(1,V0,V1):-rule1(V0,V1).
   %% clause 1:  rule(2,V0,V1):-rule2(V0,V1).
   %% clause 2:  rule(3,V0,V1):-rule3(V0,V1).
   %% clause 3:  rule(4,V0,V1):-rule4(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); p1_c3_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (3)) : plTerm); p1_c2_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); p1_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p1_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Int z -> if Z.equal z (Z.of_int (1)) then p1_c0_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (2)) then p1_c1_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (3)) then p1_c2_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (4)) then p1_c3_k a0 a1 a2 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  rule(1,V0,V1):-rule1(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok17 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok17 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok17 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p1_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: rule1(V0,V1) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  rule(2,V0,V1):-rule2(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 2 *)
  let[@local] ok18 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then ok18 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok18 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p1_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: rule2(V0,V1) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v1) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  rule(3,V0,V1):-rule3(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 3 *)
  let[@local] ok19 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c2_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (3)) then ok19 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (3)) : plTerm); ok19 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 3 *)
and p1_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: rule3(V0,V1) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  rule(4,V0,V1):-rule4(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 4 *)
  let[@local] ok20 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c3_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4)) then ok20 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4)) : plTerm); ok20 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4 *)
and p1_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (4)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: rule4(V0,V1) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:theorem/3

   %% clause 0:  theorem([m,i],V0,[[a,m,i]]).
   %% clause 1:  theorem(V0,V1,[[V3|V0]|V2]):-V1>0,V5 is V1-1,theorem(V4,V5,V2),rule(V3,V4,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt) in let ah = (`Atom "m" : plTerm) and at = k32 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p6_c0_k a0 ah at a1 a2 ctx cc alt)
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Cons (ah, at) -> p6_c0_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p6_c0_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p6_c0_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p6_c1 a0 a1 a2 ctx cc alt

(* clause 0:  theorem([m,i],V0,[[a,m,i]]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [m,i] *)
  match Jit.match_ground a0 k38 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [[a,m,i]] *)
  match Jit.match_ground a2 k39 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [m,i] *)
and p6_c0_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p6_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: m *)
  let[@local] ok40 () =
  (* arg 1, tail: [i] *)
  match Jit.match_ground at k32 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [[a,m,i]] *)
  match Jit.match_ground a2 k39 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "m" || Stdlib.String.equal a "m" then ok40 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "m" : plTerm); ok40 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k38 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k39 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  theorem(V0,V1,[[V3|V0]|V2]):-V1>0,V5 is V1-1,theorem(V4,V5,V2),rule(V3,V4,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [[V3|V0]|V2] *)
  let st, v3, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h43 = head_of_CONS c and v2 = tail_of_CONS c in
        let st, v3 = match pl_deref h43 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t44 = tail_of_CONS c in
              ((Jit.unify_sync v0 t44), v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v3 v0), v3)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v3, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v0) v2), v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons (Jit.cons v3 v0) v2) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk42 = (fun alt ->
      (* jit: V5 is V1-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o41 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: theorem(V4,V5,V2) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v4) (v5) (v2) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rule(V3,V4,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v3) (v4) (v0) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) in (* jit: V1>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk42 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk42 alt else plFail alt) in general ()))


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-length(V1,V2),theorem(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-length(V1,V2),theorem(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: length(V1,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r31 [| v1; v2 |] { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: theorem(V1,V2,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v2) (v0) { source_module = m14; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([m,u,i,i,u]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let ah = (`Atom "m" : plTerm) and at = k46 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p7_c0_k a0 ah at ctx cc alt)
  | #is_var -> p7_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p7_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p7_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p7_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  data([m,u,i,i,u]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 ctx cc alt in
  (* arg 1: [m,u,i,i,u] *)
  match Jit.match_ground a0 k45 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [m,u,i,i,u] *)
and p7_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p7_c0_slow a0 ctx cc alt in
  (* arg 1, head: m *)
  let[@local] ok47 () =
  (* arg 1, tail: [u,i,i,u] *)
  match Jit.match_ground at k46 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "m" || Stdlib.String.equal a "m" then ok47 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "m" : plTerm); ok47 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k45 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "f264cf9ed9568e9b4309d68ef47f5730" (fun () ->
  let batch = "f264cf9ed9568e9b4309d68ef47f5730" in
  Jit.install batch "user" "rule3" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "rule4" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "concatenate" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule1" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "theorem" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install batch "user" "rule2" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  ())
