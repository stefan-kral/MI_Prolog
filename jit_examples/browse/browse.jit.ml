[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let o5 = Jit.op2 "-"
(* dummy([]) *)
let k10 : plTerm = (`Compound1 ("dummy", (`Nil () : plTerm)) : plTerm)
(* [b,a] *)
let k14 : plTerm = (`List ((`Atom "b" : plTerm), [(`Atom "a" : plTerm)]) : plTerm)
(* [[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]] ... *)
let k15 : plTerm = (`List ((`List ((`Atom "a" : plTerm), [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm)]) : plTerm), [(`List ((`Atom "a" : plTerm), [(`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`List ((`Atom "a" : plTerm), [(`Atom "a" : plTerm)]) : plTerm); (`List ((`Atom "b" : plTerm), [(`Atom "b" : plTerm)]) : plTerm)]) : plTerm); (`List ((`Atom "a" : plTerm), [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`List ((`Atom "b" : plTerm), [(`Atom "a" : plTerm)]) : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm)]) : plTerm)]) : plTerm)
let r19 = Jit.find_ref "user" "arg" 3
let r23 = Jit.find_ref "user" "append" 3
let o34 = Jit.op2 "mod"
let o35 = Jit.op2 "*"
let r36 = Jit.find_ref "user" "length" 2



(* ==========================================================================
   user:get_pats/4

   %% clause 0:  get_pats(0,V0,[],V1):-!.
   %% clause 1:  get_pats(V0,[V2|V1],[V2|V3],V4):-V5 is V0-1,get_pats(V5,V1,V3,V4).
   %% clause 2:  get_pats(V0,[],V1,V2):-get_pats(V0,V2,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2_slow a0 a1 a2 a3 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p1_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Int z -> (let[@local] dflt () = p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt) in if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p1_c0_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt) | _ -> dflt ())
    else dflt ())
  | _ -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  get_pats(0,V0,[],V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok3 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  let[@local] ok2 () =
  (* arg 4: V1 *)
  let v1 = a3 in
  p1_c0_body v0 v1 ctx cc alt in
  (match pl_deref a2 with
   | `Nil _ -> ok2 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok2 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok3 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok3 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p1_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  let[@local] ok4 () =
  (* arg 4: V1 *)
  let v1 = a3 in
  p1_c0_body v0 v1 ctx cc alt in
  (match pl_deref a2 with
   | `Nil _ -> ok4 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok4 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  get_pats(V0,[V2|V1],[V2|V3],V4):-V5 is V0-1,get_pats(V5,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [V2|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h6 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v2 h6), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V4 *)
  let v4 = a3 in
  p1_c1_body v0 v2 v1 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 (Jit.cons v2 v3) (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v2 v1 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v2 v1 v3 v4 (ctx:pl_context) cc alt =
  (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_pats(V5,V1,V3,V4) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* clause 2:  get_pats(V0,[],V1,V2):-get_pats(V0,V2,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  let[@local] ok7 () =
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p1_c2_body v0 v1 v2 ctx cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok7 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok7 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify_nil a1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: get_pats(V0,V2,V1,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:get_pats/3

   %% clause 0:  get_pats(V0,V1,V2):-get_pats(V0,V1,V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 a1 a2 ctx cc alt

(* clause 0:  get_pats(V0,V1,V2):-get_pats(V0,V1,V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p11_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: get_pats(V0,V1,V2,V1) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:fill/3

   %% clause 0:  fill(0,V0,V0):-!.
   %% clause 1:  fill(V0,V1,[dummy([])|V2]):-V3 is V0-1,fill(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p2_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p2_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p2_c1 a0 a1 a2 ctx cc alt)
    else p2_c1 a0 a1 a2 ctx cc alt)
  | _ -> p2_c1 a0 a1 a2 ctx cc alt

(* clause 0:  fill(0,V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok8 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok8 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok8 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p2_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  fill(V0,V1,[dummy([])|V2]):-V3 is V0-1,fill(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [dummy([])|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h9 = head_of_CONS c and v2 = tail_of_CONS c in
        ((Jit.match_ground h9 k10), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k10 v2); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons k10 v2) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V3 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: fill(V3,V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:init/6

   %% clause 0:  init(0,V0,V1,V2,V3,V4):-!.
   %% clause 1:  init(V0,V1,V2,V3,V4,[V6|V5]):-fill(V1,[],V10),get_pats(V3,V4,V11),V9 is V2-V1,fill(V9,[pattern(V11)|V10],V6),V7 is V0-1,(V1=:=0->V8 is V2;V8 is V1-1),init(V7,V8,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p9_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p9_c0_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt)
    else p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt)
  | _ -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  init(0,V0,V1,V2,V3,V4):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok27 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p9_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok27 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok27 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p9_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p9_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  init(V0,V1,V2,V3,V4,[V6|V5]):-fill(V1,[],V10),get_pats(V3,V4,V11),V9 is V2-V1,fill(V9,[pattern(V11)|V10],V6),V7 is V0-1,(V1=:=0->V8 is V2;V8 is V1-1),init(V7,V8,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  (* arg 6: [V6|V5] *)
  let st, v6, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 v1 v2 v3 v4 v6 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v8 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v10 = plFreeVarWithID (id + 2) in 
  (* jit: fill(V1,[],V10) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (Jit.nil) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: get_pats(V3,V4,V11) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v3) (v4) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9 is V2-V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.sub (Jit.int_of v2) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: fill(V9,[pattern(V11)|V10],V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) ((Jit.cons ((pl_callable "pattern" [| v11 |]) :> plTerm) v10)) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk29 = (fun alt ->
      (* jit: init(V7,V8,V2,V3,V4,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v7) (v8) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt28 = alt in let alt = plPushAlt (fun alt -> (* jit: V8 is V1-1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt) in general ())) alt28 in (let kk30 = (fun _ -> scc_prune alt28; let alt = alt28 in (* jit: V8 is V2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Jit.int_of v2) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (BasicArithmetic.num ~me:Jit.me_is v2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt) in general ())) in (* jit: V1=:=0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk30 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then kk30 alt else plFail alt) in general ()))))) alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init/5

   %% clause 0:  init(V0,V1,V2,V3,V4):-init(V0,V1,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  init(V0,V1,V2,V3,V4):-init(V0,V1,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  (* jit: init(V0,V1,V1,V2,V3,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:split/4

   %% clause 0:  split(0,[V1|V0],V1,V0):-!.
   %% clause 1:  split(V0,[V2|V1],V3,[V2|V4]):-V5 is V0-1,split(V5,V1,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p3_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p3_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p3_c0_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p3_c1 a0 a1 a2 a3 ctx cc alt)
    else p3_c1 a0 a1 a2 a3 ctx cc alt)
  | _ -> p3_c1 a0 a1 a2 a3 ctx cc alt

(* clause 0:  split(0,[V1|V0],V1,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok11 () =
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
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v1 v0 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok11 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok11 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p3_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c0_slow a0 a1 a2 a3 ctx cc alt in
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
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  split(V0,[V2|V1],V3,[V2|V4]):-V5 is V0-1,split(V5,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V2|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h12 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h12), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v0 v2 v1 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v2 v1 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v2 v1 v3 v4 (ctx:pl_context) cc alt =
  (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: split(V5,V1,V3,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:match/2

   %% clause 0:  match([],[]):-!.
   %% clause 1:  match([V3|V2],[V1|V0]):-var(V1),!,V3=V1,match(V2,V0).
   %% clause 2:  match(V2,[V1|V0]):-nonvar(V1),V1=star(V4),!,append(V4,V3,V2),match(V3,V0).
   %% clause 3:  match([V3|V2],[V1|V0]):-(atom(V3)->V3=V1;match(V3,V1)),match(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3_slow a0 a1 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p8_c3_k a0 ah at a1 ctx cc alt)) alt)) alt) in let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p8_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p8_c0_k a0 a1 ctx cc alt)
  | #is_var -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p8_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p8_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3_k a0 ah at a1 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p8_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3_k a0 ah at a1 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p8_c1_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3_k a0 ah at a1 ctx cc alt) alt)) alt))
  | _ -> p8_c2 a0 a1 ctx cc alt

(* clause 0:  match([],[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok21 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> p8_c0_body ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p8_c0_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok21 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok21 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p8_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p8_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> p8_c0_body ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p8_c0_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify_nil a1 (fun alt -> flush_wakeups (fun alt -> p8_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  match([V3|V2],[V1|V0]):-var(V1),!,V3=V1,match(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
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
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p8_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p8_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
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
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk22 = (fun alt ->
      (* jit: match(V2,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=V1 => inline_unify *)
      (if pl_unify v3 v1 ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk22 = (fun alt ->
      (* jit: match(V2,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=V1 => inline_unify *)
      (if pl_unify v3 v1 ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt))), cp)))) alt else plFail alt)

(* clause 2:  match(V2,[V1|V0]):-nonvar(V1),V1=star(V4),!,append(V4,V3,V2),match(V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c2_slow a0 a1 ctx cc alt in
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
  p8_c2_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v2 v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: nonvar(V1) => inline_test *)
      (if pl_is_nonvar (v1) then (fun alt ->
      (let kk24 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: append(V4,V3,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r23 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: match(V3,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: append(V4,V3,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r23 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: match(V3,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (* jit: V1=star(V4) => inline_unify *)
      (if pl_unify v1 ((pl_callable "star" [| v4 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk24 alt | _ -> flush_wakeups kk24 alt) else plFail alt))) alt else plFail alt)

(* clause 3:  match([V3|V2],[V1|V0]):-(atom(V3)->V3=V1;match(V3,V1)),match(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c3_slow a0 a1 ctx cc alt in
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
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
  p8_c3_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p8_c3_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p8_c3_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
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
  p8_c3_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk26 = (fun alt ->
      (* jit: match(V2,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt25 = alt in let alt = plPushAlt (fun alt -> (* jit: match(V3,V1) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk26 alt) alt else plFail alt)) alt25 in (* jit: atom(V3) => inline_test *)
      (if pl_is_atom (v3) then (fun _ -> scc_prune alt25; let alt = alt25 in (* jit: V3=V1 => inline_unify *)
      (if pl_unify v3 v1 ctx alt then (match !pending_wakeups with [] -> kk26 alt | _ -> flush_wakeups kk26 alt) else plFail alt)) alt else plFail alt)))


(* ==========================================================================
   user:p_match/2

   %% clause 0:  p_match([],V0).
   %% clause 1:  p_match([V2|V1],V0):-(match(V0,V2),fail;true),p_match(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p6_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p6_c0_k a0 a1 ctx cc alt)
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p6_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p6_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p6_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p6_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  p_match([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok16 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok16 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok16 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p6_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  p_match([V2|V1],V0):-(match(V0,V2),fail;true),p_match(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p6_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p6_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p6_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p6_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk17 = (fun alt ->
      (* jit: p_match(V1,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> kk17 alt) alt in (* jit: match(V0,V2) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)))


(* ==========================================================================
   user:p_investigate/2

   %% clause 0:  p_investigate([],V0).
   %% clause 1:  p_investigate([V2|V1],V0):-p_match(V0,V2),p_investigate(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p4_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p4_c0_k a0 a1 ctx cc alt)
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p4_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p4_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p4_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p4_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  p_investigate([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok13 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok13 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok13 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p4_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  p_investigate([V2|V1],V0):-p_match(V0,V2),p_investigate(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p4_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: p_match(V0,V2) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: p_investigate(V1,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:randomize/3

   %% clause 0:  randomize([],[],V0):-!.
   %% clause 1:  randomize(V0,[V2|V1],V3):-length(V0,V7),V5 is V3*17 mod 251,V6 is V5 mod V7,split(V6,V0,V2,V4),randomize(V4,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt) in Jit.bind_plain v Jit.nil; p10_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p10_c1 a0 a1 a2 ctx cc alt

(* clause 0:  randomize([],[],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok32 () =
  (* arg 2: [] *)
  let[@local] ok31 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  p10_c0_body v0 ctx cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok31 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok31 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok32 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok32 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p10_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p10_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: [] *)
  let[@local] ok33 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  p10_c0_body v0 ctx cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok33 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok33 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify_nil a1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  randomize(V0,[V2|V1],V3):-length(V0,V7),V5 is V3*17 mod 251,V6 is V5 mod V7,split(V6,V0,V2,V4),randomize(V4,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  p10_c1_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in 
  (* jit: length(V0,V7) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r36 [| v0; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V3*17 mod 251 => inline_is(general,let_bound) -- result is a first occurrence *)
      (let v5 = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (17)) : is_number) in o35 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (251)) : is_number) in o34 ~me:Jit.me_is n1 n2)) :> plTerm) in
      (fun alt ->
      (* jit: V6 is V5 mod V7 => inline_is(general,let_bound) -- result is a first occurrence *)
      (let v6 = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v7) in o34 ~me:Jit.me_is n1 n2)) :> plTerm) in
      (fun alt ->
      (* jit: split(V6,V0,V2,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: randomize(V4,V1,V5) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v4) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:property/3

   %% clause 0:  property([],V0,V1):-fail.
   %% clause 1:  property([V1|V0],V2,V3):-functor(V1,V2,V4),!,arg(1,V1,V3).
   %% clause 2:  property([V1|V0],V2,V3):-property(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p7_c2_k a0 ah at a1 a2 ctx cc alt)) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p7_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p7_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p7_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p7_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2_k a0 ah at a1 a2 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p7_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2_k a0 ah at a1 a2 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p7_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2_k a0 ah at a1 a2 ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  property([],V0,V1):-fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok18 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok18 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok18 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p7_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  plFail alt

(* clause 1:  property([V1|V0],V2,V3):-functor(V1,V2,V4),!,arg(1,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c1_slow a0 a1 a2 ctx cc alt in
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
  p7_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p7_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk20 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(1,V1,V3) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r19 [| (`Int (Z.of_int (1)) : plTerm); v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(1,V1,V3) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r19 [| (`Int (Z.of_int (1)) : plTerm); v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (* jit: functor(V1,V2,V4) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v2) (v4) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk20 alt | _ -> flush_wakeups kk20 alt) else plFail alt))

(* clause 2:  property([V1|V0],V2,V3):-property(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c2_slow a0 a1 a2 ctx cc alt in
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
  p7_c2_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p7_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c2_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c2_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: property(V0,V2,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:investigate/2

   %% clause 0:  investigate([],V0):-!.
   %% clause 1:  investigate([V2|V1],V0):-property(V2,pattern,V3),p_investigate(V3,V0),investigate(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p13_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p13_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p13_c0_k a0 a1 ctx cc alt)
  | #is_var -> p13_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p13_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p13_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p13_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p13_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  investigate([],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok37 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok37 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok37 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p13_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  investigate([V2|V1],V0):-property(V2,pattern,V3),p_investigate(V3,V0),investigate(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p13_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: property(V2,pattern,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) ((`Atom "pattern" : plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: p_investigate(V3,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: investigate(V1,V0) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]],[a,a,a,b,[b,a],b,a,b,a]],V12),randomize(V12,V11,21),!,investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a,star(V2),star(V3)],[star(V3),star(V2),star(V2),star(V3),[star(V3)],[star(V2)]],[V9,V4,star(V5),[b,a],star(V6),V7,V8]]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]],[a,a,a,b,[b,a],b,a,b,a]],V12),randomize(V12,V11,21),!,investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a,star(V2),star(V3)],[star(V3),star(V2),star(V2),star(V3),[star(V3)],[star(V2)]],[V9,V4,star(V5),[b,a],star(V6),V7,V8]]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p5_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v6 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v9 = plFreeVarWithID (id + 5) and v2 = plFreeVarWithID (id + 6) and v10 = plFreeVarWithID (id + 7) and v3 = plFreeVarWithID (id + 8) and v11 = plFreeVarWithID (id + 9) and v12 = plFreeVarWithID (id + 10) in 
  (* jit: init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a, ... => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 ((`Int (Z.of_int (100)) : plTerm)) ((`Int (Z.of_int (10)) : plTerm)) ((`Int (Z.of_int (4)) : plTerm)) (k15) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: randomize(V12,V11,21) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v12) (v11) ((`Int (Z.of_int (21)) : plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a ... => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons (`Atom "a" : plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (`Atom "a" : plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.nil) Jit.nil)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k14 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.nil))))))) Jit.nil)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a ... => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons (`Atom "a" : plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (`Atom "a" : plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.nil) Jit.nil)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k14 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.nil))))))) Jit.nil)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p12_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "75b5ea8372f14b196ccc72f7b9e56378" (fun () ->
  let batch = "75b5ea8372f14b196ccc72f7b9e56378" in
  Jit.install batch "user" "init" 5 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "get_pats" 4 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "fill" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "split" 4 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "p_investigate" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "p_match" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "property" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "match" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "init" 6 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "randomize" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get_pats" 3 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install batch "user" "investigate" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  ())
