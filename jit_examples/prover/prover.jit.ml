[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* fs([],[],[],[]) *)
let k1 : plTerm = (`CompoundN ("fs", (Obj.magic ((`Nil () : plTerm), (`Nil () : plTerm), (`Nil () : plTerm), (`Nil () : plTerm)) : plTerm array)) : plTerm)
let m2 = Jit.module_ "user"
(* -a *)
let k3 : plTerm = (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm)
(* +a *)
let k4 : plTerm = (`Compound1 ("+", (`Atom "a" : plTerm)) : plTerm)
(* -a& -a *)
let k6 : plTerm = (`Compound2 ("&", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm)) : plTerm)
(* +to_be# -to_be *)
let k8 : plTerm = (`Compound2 ("#", (`Compound1 ("+", (`Atom "to_be" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "to_be" : plTerm)) : plTerm)) : plTerm)
(* +b# -a *)
let k11 : plTerm = (`Compound2 ("#", (`Compound1 ("+", (`Atom "b" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm)) : plTerm)
(* -a& -b *)
let k13 : plTerm = (`Compound2 ("&", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm)) : plTerm)
(* -b& -a *)
let k14 : plTerm = (`Compound2 ("&", (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm)) : plTerm)
(* -b# +b& -a *)
let k16 : plTerm = (`Compound2 ("#", (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("&", (`Compound1 ("+", (`Atom "b" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* -a# -b# +c *)
let k18 : plTerm = (`Compound2 ("#", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound2 ("#", (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "c" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* -b# -a# +c *)
let k19 : plTerm = (`Compound2 ("#", (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("#", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "c" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* -a# +b *)
let k21 : plTerm = (`Compound2 ("#", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "b" : plTerm)) : plTerm)) : plTerm)
(* +b& -c# -a# +c *)
let k22 : plTerm = (`Compound2 ("#", (`Compound2 ("&", (`Compound1 ("+", (`Atom "b" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "c" : plTerm)) : plTerm)) : plTerm), (`Compound2 ("#", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "c" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* (-a# +c)&(-b# +c) *)
let k24 : plTerm = (`Compound2 ("&", (`Compound2 ("#", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "c" : plTerm)) : plTerm)) : plTerm), (`Compound2 ("#", (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "c" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* -a& -b# +c *)
let k25 : plTerm = (`Compound2 ("#", (`Compound2 ("&", (`Compound1 ("-", (`Atom "a" : plTerm)) : plTerm), (`Compound1 ("-", (`Atom "b" : plTerm)) : plTerm)) : plTerm), (`Compound1 ("+", (`Atom "c" : plTerm)) : plTerm)) : plTerm)



(* ==========================================================================
   user:includes/2

   %% clause 0:  includes([V0|V1],V0):-!.
   %% clause 1:  includes([V2|V1],V0):-includes(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v2 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p7_c1_k a0 ah at a1 ctx cc alt)) alt) in let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in  let ah = v0 and at = v1 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p7_c0_k a0 ah at a1 ctx cc alt)
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Cons (ah, at) -> p7_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p7_c1_k a0 ah at a1 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p7_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p7_c1_k a0 ah at a1 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p7_c0_k a0 ah at a1 ctx cc (plPushAlt (fun alt -> p7_c1_k a0 ah at a1 ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  includes([V0|V1],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [V0|V1] *)
  let st, v0, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v0 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v0 v1); (Ok, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p7_c0_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [V0|V1] *)
and p7_c0_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p7_c0_slow a0 a1 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p7_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (Jit.cons v0 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  includes([V2|V1],V0):-includes(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c1_slow a0 a1 ctx cc alt in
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
  p7_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p7_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: includes(V1,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:extend/6

   %% clause 0:  extend(V0,V1,V2,V3,V4,refuted):-includes(V2,V0),!.
   %% clause 1:  extend(V0,V1,V2,V1,V3,V3):-includes(V1,V0),!.
   %% clause 2:  extend(V0,V1,V2,[V0|V1],V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  extend(V0,V1,V2,V3,V4,refuted):-includes(V2,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  (* arg 6: refuted *)
  (match pl_deref a5 with
   | `Atom a -> if a == "refuted" || Stdlib.String.equal a "refuted" then p2_c0_body v0 v1 v2 v3 v4 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "refuted" : plTerm); p2_c0_body v0 v1 v2 v3 v4 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (`Atom "refuted" : plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: includes(V2,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  extend(V0,V1,V2,V1,V3,V3):-includes(V1,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: includes(V1,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 2:  extend(V0,V1,V2,[V0|V1],V3,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h27 = head_of_CONS c and t28 = tail_of_CONS c in
        match Jit.unify_sync v0 h27 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t28)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt


(* ==========================================================================
   user:opposite/2

   %% clause 0:  opposite(V3&V2,V1#V0):-!,opposite(V3,V1),opposite(V2,V0).
   %% clause 1:  opposite(V3#V2,V1&V0):-!,opposite(V3,V1),opposite(V2,V0).
   %% clause 2:  opposite(+V0,-V0):-!.
   %% clause 3:  opposite(-V0,+V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p6_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p6_c3_slow a0 a1 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 2) -> p6_c1 a0 a1 ctx cc alt | ("&", 2) -> p6_c0 a0 a1 ctx cc alt | ("+", 1) -> p6_c2 a0 a1 ctx cc alt | ("-", 1) -> p6_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  opposite(V3&V2,V1#V0):-!,opposite(V3,V1),opposite(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V3&V2 *)
  let st, v3, v2 = match pl_deref a0 with
    | `Compound2 ("&", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1#V0 *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("#", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "#" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c0_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "&" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "#" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c0_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: opposite(V3,V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: opposite(V2,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: opposite(V3,V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: opposite(V2,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 1:  opposite(V3#V2,V1&V0):-!,opposite(V3,V1),opposite(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V3#V2 *)
  let st, v3, v2 = match pl_deref a0 with
    | `Compound2 ("#", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "#" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1&V0 *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "#" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: opposite(V3,V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: opposite(V2,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: opposite(V3,V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: opposite(V2,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 2:  opposite(+V0,-V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c2_slow a0 a1 ctx cc alt in
  (* arg 1: +V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("+", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: -V0 *)
  let st = match pl_deref a1 with
    | `Compound1 ("-", x34) ->
        (Jit.unify_sync v0 x34)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "-" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  opposite(-V0,+V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c3_slow a0 a1 ctx cc alt in
  (* arg 1: -V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("-", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: +V0 *)
  let st = match pl_deref a1 with
    | `Compound1 ("+", x35) ->
        (Jit.unify_sync v0 x35)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "+" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:expand/3

   %% clause 0:  expand(V0,refuted,refuted):-!.
   %% clause 1:  expand(V1&V0,fs(V2,V3,V4,V5),refuted):-includes(V2,V1&V0),!.
   %% clause 2:  expand(V1&V0,fs(V2,V3,V4,V5),fs(V2,V3,V4,V5)):-includes(V3,V1&V0),!.
   %% clause 3:  expand(V1&V0,fs(V2,V3,V4,V5),V6):-!,expand(V1,fs(V2,[V1&V0|V3],V4,V5),V7),expand(V0,V7,V6).
   %% clause 4:  expand(V1#V0,fs(V2,V3,V4,V5),V6):-!,opposite(V1#V0,V7),extend(V7,V2,V3,V8,fs(V8,V3,V4,V5),V6).
   %% clause 5:  expand(+V0,fs(V1,V2,V3,V4),V5):-!,extend(V0,V3,V4,V6,fs(V1,V2,V6,V4),V5).
   %% clause 6:  expand(-V0,fs(V1,V2,V3,V4),V5):-extend(V0,V4,V3,V6,fs(V1,V2,V3,V6),V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 2) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4 a0 a1 a2 ctx cc alt) alt) | ("&", 2) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("+", 1) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5 a0 a1 a2 ctx cc alt) alt) | ("-", 1) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6 a0 a1 a2 ctx cc alt) alt) | _ -> p5_c0 a0 a1 a2 ctx cc alt)
  | _ -> p5_c0 a0 a1 a2 ctx cc alt

(* clause 0:  expand(V0,refuted,refuted):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: refuted *)
  let[@local] ok29 () =
  (* arg 3: refuted *)
  (match pl_deref a2 with
   | `Atom a -> if a == "refuted" || Stdlib.String.equal a "refuted" then p5_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "refuted" : plTerm); p5_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "refuted" || Stdlib.String.equal a "refuted" then ok29 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "refuted" : plTerm); ok29 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "refuted" : plTerm) (fun alt -> Jit.unify a2 (`Atom "refuted" : plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  expand(V1&V0,fs(V2,V3,V4,V5),refuted):-includes(V2,V1&V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1&V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: refuted *)
  (match pl_deref a2 with
   | `Atom a -> if a == "refuted" || Stdlib.String.equal a "refuted" then p5_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "refuted" : plTerm); p5_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 (`Atom "refuted" : plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: includes(V2,V1&V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 2:  expand(V1&V0,fs(V2,V3,V4,V5),fs(V2,V3,V4,V5)):-includes(V3,V1&V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1&V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fs(V2,V3,V4,V5) *)
  let st = match pl_deref a2 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        (let x30 = xs.(0) in let x31 = xs.(1) in let x32 = xs.(2) in let x33 = xs.(3) in
        match Jit.unify_sync v2 x30 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x31 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v4 x32 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v5 x33)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fs" 4 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c2_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: includes(V3,V1&V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 3:  expand(V1&V0,fs(V2,V3,V4,V5),V6):-!,expand(V1,fs(V2,[V1&V0|V3],V4,V5),V7),expand(V0,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1&V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V6 *)
  let v6 = a2 in
  p5_c3_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p5_c3_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c3_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: expand(V1,fs(V2,[V1&V0|V3],V4,V5),V7) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: expand(V0,V7,V6) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: expand(V1,fs(V2,[V1&V0|V3],V4,V5),V7) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: expand(V0,V7,V6) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 4:  expand(V1#V0,fs(V2,V3,V4,V5),V6):-!,opposite(V1#V0,V7),extend(V7,V2,V3,V8,fs(V8,V3,V4,V5),V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1#V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("#", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "#" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V6 *)
  let v6 = a2 in
  p5_c4_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 ((pl_callable "#" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p5_c4_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c4_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: opposite(V1#V0,V7) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: extend(V7,V2,V3,V8,fs(V8,V3,V4,V5),V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: opposite(V1#V0,V7) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: extend(V7,V2,V3,V8,fs(V8,V3,V4,V5),V6) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 5:  expand(+V0,fs(V1,V2,V3,V4),V5):-!,extend(V0,V3,V4,V6,fs(V1,V2,V6,V4),V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: +V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("+", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fs(V1,V2,V3,V4) *)
  let st, v1, v2, v3, v4 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in let v4 = xs.(3) in
        (Ok, v1, v2, v3, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm); (Ok, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V5 *)
  let v5 = a2 in
  p5_c5_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm) (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p5_c5_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c5_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: extend(V0,V3,V4,V6,fs(V1,V2,V6,V4),V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: extend(V0,V3,V4,V6,fs(V1,V2,V6,V4),V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 6:  expand(-V0,fs(V1,V2,V3,V4),V5):-extend(V0,V4,V3,V6,fs(V1,V2,V3,V6),V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: -V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("-", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fs(V1,V2,V3,V4) *)
  let st, v1, v2, v3, v4 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in let v4 = xs.(3) in
        (Ok, v1, v2, v3, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm); (Ok, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V5 *)
  let v5 = a2 in
  p5_c6_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm) (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p5_c6_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c6_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: extend(V0,V4,V3,V6,fs(V1,V2,V3,V6),V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v4) (v3) (v6) (((pl_callable "fs" [| v1; v2; v3; v6 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:add_conjunction/3

   %% clause 0:  add_conjunction(V0,V1,V2):-expand(V0,V2,V4),expand(V1,V4,V3),refute(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p10_c0 a0 a1 a2 ctx cc alt

(* clause 0:  add_conjunction(V0,V1,V2):-expand(V0,V2,V4),expand(V1,V4,V3),refute(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p10_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: expand(V0,V2,V4) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: expand(V1,V4,V3) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: refute(V3) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:refute/1

   %% clause 0:  refute(refuted):-!.
   %% clause 1:  refute(fs([V2&V1|V0],V3,V4,V5)):-opposite(V2,V8),opposite(V1,V6),V7=fs(V0,V3,V4,V5),add_conjunction(V8,V1,V7),add_conjunction(V8,V6,V7),add_conjunction(V2,V6,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p8_c1 a0 ctx cc alt) alt) in Jit.bind_plain v (`Atom "refuted" : plTerm); p8_c0_k a0 ctx cc alt)
  | #is_var -> p8_c0 a0 ctx cc (plPushAlt (fun alt -> p8_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "refuted" -> p8_c0_k a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("fs", 4) -> p8_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  refute(refuted):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 ctx cc alt in
  (* arg 1: refuted *)
  (match pl_deref a0 with
   | `Atom a -> if a == "refuted" || Stdlib.String.equal a "refuted" then p8_c0_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "refuted" : plTerm); p8_c0_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: refuted *)
and p8_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      p8_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "refuted" : plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  refute(fs([V2&V1|V0],V3,V4,V5)):-opposite(V2,V8),opposite(V1,V6),V7=fs(V0,V3,V4,V5),add_conjunction(V8,V1,V7),add_conjunction(V8,V6,V7),add_conjunction(V2,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 ctx cc alt in
  (* arg 1: fs([V2&V1|V0],V3,V4,V5) *)
  let st, v2, v1, v0, v3, v4, v5 = match pl_deref a0 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        (let x37 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        let st, v2, v1, v0 = match pl_deref x37 with
          | #is_CONS as c ->
              (let h38 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h38 with
                | `Compound2 ("&", v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v2, v1, v0, v3, v4, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 6 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); v3; v4; v5 |]) :> plTerm); (Ok, v2, v1, v0, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v2 v1 v0 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 ((pl_callable "fs" [| (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v2 v1 v0 v3 v4 v5 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v2 v1 v0 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (* jit: opposite(V2,V8) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: opposite(V1,V6) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk36 = (fun alt ->
      (* jit: add_conjunction(V8,V1,V7) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v1) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: add_conjunction(V8,V6,V7) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: add_conjunction(V2,V6,V7) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v2) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7=fs(V0,V3,V4,V5) => inline_unify *)
      (if pl_unify v7 ((pl_callable "fs" [| v0; v3; v4; v5 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk36 alt | _ -> flush_wakeups kk36 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:implies/2

   %% clause 0:  implies(V1,V0):-opposite(V0,V2),add_conjunction(V1,V2,fs([],[],[],[])).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 ctx cc alt

(* clause 0:  implies(V1,V0):-opposite(V0,V2),add_conjunction(V1,V2,fs([],[],[],[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: opposite(V0,V2) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: add_conjunction(V1,V2,fs([],[],[],[])) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v2) (k1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:problem/3

   %% clause 0:  problem(1,-a,+a).
   %% clause 1:  problem(2,+a,-a& -a).
   %% clause 2:  problem(3,-a,+to_be# -to_be).
   %% clause 3:  problem(4,-a& -a,-a).
   %% clause 4:  problem(5,-a,+b# -a).
   %% clause 5:  problem(6,-a& -b,-b& -a).
   %% clause 6:  problem(7,-a,-b# +b& -a).
   %% clause 7:  problem(8,-a# -b# +c,-b# -a# +c).
   %% clause 8:  problem(9,-a# +b,+b& -c# -a# +c).
   %% clause 9:  problem(10,(-a# +c)&(-b# +c),-a& -b# +c).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c7_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c8_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c9_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (10)) : plTerm); p1_c9_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (9)) : plTerm); p1_c8_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (8)) : plTerm); p1_c7_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (7)) : plTerm); p1_c6_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (6)) : plTerm); p1_c5_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (5)) : plTerm); p1_c4_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (4)) : plTerm); p1_c3_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (3)) : plTerm); p1_c2_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); p1_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p1_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z (Z.of_int (1)) then p1_c0_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (2)) then p1_c1_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (3)) then p1_c2_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (4)) then p1_c3_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (5)) then p1_c4_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (6)) then p1_c5_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (7)) then p1_c6_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (8)) then p1_c7_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (9)) then p1_c8_k a0 a1 a2 ctx cc alt else if Z.equal z (Z.of_int (10)) then p1_c9_k a0 a1 a2 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  problem(1,-a,+a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok5 () =
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +a *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok5 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok5 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p1_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +a *)
  match Jit.match_ground a2 k4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a1 k3 (fun alt -> Jit.unify a2 k4 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  problem(2,+a,-a& -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 2 *)
  let[@local] ok7 () =
  (* arg 2: +a *)
  match Jit.match_ground a1 k4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -a& -a *)
  match Jit.match_ground a2 k6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (2)) then ok7 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok7 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 2 *)
and p1_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 2: +a *)
  match Jit.match_ground a1 k4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -a& -a *)
  match Jit.match_ground a2 k6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a1 k4 (fun alt -> Jit.unify a2 k6 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  problem(3,-a,+to_be# -to_be). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 3 *)
  let[@local] ok9 () =
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +to_be# -to_be *)
  match Jit.match_ground a2 k8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (3)) then ok9 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (3)) : plTerm); ok9 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 3 *)
and p1_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +to_be# -to_be *)
  match Jit.match_ground a2 k8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a1 k3 (fun alt -> Jit.unify a2 k8 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 3:  problem(4,-a& -a,-a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 4 *)
  let[@local] ok10 () =
  (* arg 2: -a& -a *)
  match Jit.match_ground a1 k6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -a *)
  match Jit.match_ground a2 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (4)) then ok10 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4)) : plTerm); ok10 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 4 *)
and p1_c3_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a& -a *)
  match Jit.match_ground a1 k6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -a *)
  match Jit.match_ground a2 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (4)) : plTerm) (fun alt -> Jit.unify a1 k6 (fun alt -> Jit.unify a2 k3 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 4:  problem(5,-a,+b# -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 5 *)
  let[@local] ok12 () =
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +b# -a *)
  match Jit.match_ground a2 k11 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (5)) then ok12 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (5)) : plTerm); ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 5 *)
and p1_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +b# -a *)
  match Jit.match_ground a2 k11 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (5)) : plTerm) (fun alt -> Jit.unify a1 k3 (fun alt -> Jit.unify a2 k11 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 5:  problem(6,-a& -b,-b& -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 6 *)
  let[@local] ok15 () =
  (* arg 2: -a& -b *)
  match Jit.match_ground a1 k13 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -b& -a *)
  match Jit.match_ground a2 k14 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (6)) then ok15 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (6)) : plTerm); ok15 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 6 *)
and p1_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a& -b *)
  match Jit.match_ground a1 k13 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -b& -a *)
  match Jit.match_ground a2 k14 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (6)) : plTerm) (fun alt -> Jit.unify a1 k13 (fun alt -> Jit.unify a2 k14 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 6:  problem(7,-a,-b# +b& -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 7 *)
  let[@local] ok17 () =
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -b# +b& -a *)
  match Jit.match_ground a2 k16 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (7)) then ok17 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (7)) : plTerm); ok17 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 7 *)
and p1_c6_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a *)
  match Jit.match_ground a1 k3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -b# +b& -a *)
  match Jit.match_ground a2 k16 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (7)) : plTerm) (fun alt -> Jit.unify a1 k3 (fun alt -> Jit.unify a2 k16 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 7:  problem(8,-a# -b# +c,-b# -a# +c). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c7_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 8 *)
  let[@local] ok20 () =
  (* arg 2: -a# -b# +c *)
  match Jit.match_ground a1 k18 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -b# -a# +c *)
  match Jit.match_ground a2 k19 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (8)) then ok20 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (8)) : plTerm); ok20 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 8 *)
and p1_c7_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c7_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a# -b# +c *)
  match Jit.match_ground a1 k18 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -b# -a# +c *)
  match Jit.match_ground a2 k19 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (8)) : plTerm) (fun alt -> Jit.unify a1 k18 (fun alt -> Jit.unify a2 k19 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 8:  problem(9,-a# +b,+b& -c# -a# +c). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c8_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 9 *)
  let[@local] ok23 () =
  (* arg 2: -a# +b *)
  match Jit.match_ground a1 k21 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +b& -c# -a# +c *)
  match Jit.match_ground a2 k22 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (9)) then ok23 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (9)) : plTerm); ok23 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 9 *)
and p1_c8_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c8_slow a0 a1 a2 ctx cc alt in
  (* arg 2: -a# +b *)
  match Jit.match_ground a1 k21 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: +b& -c# -a# +c *)
  match Jit.match_ground a2 k22 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (9)) : plTerm) (fun alt -> Jit.unify a1 k21 (fun alt -> Jit.unify a2 k22 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 9:  problem(10,(-a# +c)&(-b# +c),-a& -b# +c). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c9_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 10 *)
  let[@local] ok26 () =
  (* arg 2: (-a# +c)&(-b# +c) *)
  match Jit.match_ground a1 k24 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -a& -b# +c *)
  match Jit.match_ground a2 k25 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (10)) then ok26 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (10)) : plTerm); ok26 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 10 *)
and p1_c9_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c9_slow a0 a1 a2 ctx cc alt in
  (* arg 2: (-a# +c)&(-b# +c) *)
  match Jit.match_ground a1 k24 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: -a& -b# +c *)
  match Jit.match_ground a2 k25 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (10)) : plTerm) (fun alt -> Jit.unify a1 k24 (fun alt -> Jit.unify a2 k25 (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:prover/0

   %% clause 0:  prover:-problem(V2,V1,V0),implies(V1,V0),fail.
   %% clause 1:  prover.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow  ctx cc (plPushAlt (fun alt -> p3_c1_slow  ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- arity 0 *)
      p3_c0  ctx cc (plPushAlt (fun alt -> p3_c1  ctx cc alt) alt)

(* clause 0:  prover:-problem(V2,V1,V0),implies(V1,V0),fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 (ctx:pl_context) cc alt =
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  (* jit: problem(V2,V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: implies(V1,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  prover. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 (ctx:pl_context) cc alt =
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow (ctx:pl_context) cc alt =
  flush_wakeups cc alt


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-prover.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-prover. *)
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
  (* jit: prover => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "76ddce5d9d691d4b9cebe5ad22737c99" (fun () ->
  let batch = "76ddce5d9d691d4b9cebe5ad22737c99" in
  Jit.install batch "user" "implies" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "problem" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "extend" 6 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "prover" 0 (fun args ctx cc alt -> p3  ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "expand" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "opposite" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "includes" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "refute" 1 (fun args ctx cc alt -> p8 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install batch "user" "add_conjunction" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  ())
