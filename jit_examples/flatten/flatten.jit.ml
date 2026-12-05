[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let k2 : Z.t = (Z.of_string "1")
(* 1 *)
let k3 : plTerm = (plIntTerm 1)
let r4 = Jit.find_ref "user" "is" 2
let r5 = Jit.find_ref "user" "=.." 2
let s9 = Jit.find_semidet "user" "==" 2
let s12 = Jit.find_semidet "user" "@<" 2
let s14 = Jit.find_semidet "user" "@>" 2
(* 0 *)
let k15 : plTerm = (plIntTerm 0)
let r16 = Jit.find_ref "user" "name" 2
let r17 = Jit.find_ref "user" "append" 3
(* '_dummy_' *)
let k18 : plTerm = (`Atom "_dummy_" : plTerm)
let s20 = Jit.find_semidet "user" ">" 2
let k21 : Z.t = (Z.of_string "1")
(* 1 *)
let k23 : plTerm = (plIntTerm 1)
let r24 = Jit.find_ref "user" "arg" 3
let s26 = Jit.find_semidet "user" "=<" 2
let s28 = Jit.find_semidet "user" "var" 1
let s31 = Jit.find_semidet "user" "atomic" 1
let k33 : Z.t = (Z.of_string "1")
(* 1 *)
let k35 : plTerm = (plIntTerm 1)
(* ['A'] *)
let k39 : plTerm = (Jit.cons_chain [(`Atom "A" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k41 : plTerm = (plIntTerm 1)
(* 1 *)
let k42 : plTerm = (plIntTerm 1)
let r43 = Jit.find_ref "user" "functor" 3
let s45 = Jit.find_semidet "user" "nonvar" 1
(* 1 *)
let k47 : plTerm = (plIntTerm 1)
(* 1 *)
let k48 : plTerm = (plIntTerm 1)
let k50 : Z.t = (Z.of_string "1")
(* 1 *)
let k52 : plTerm = (plIntTerm 1)
let r53 = Jit.find_ref "user" "sort" 2
(* ! *)
let k66 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k68 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k69 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k71 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k72 : plTerm = (`Atom "!" : plTerm)
(* !,fail *)
let k78 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* !,fail *)
let k79 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k81 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k82 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k83 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k84 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k85 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k89 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* !,fail *)
let k90 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k92 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k93 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k94 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k95 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k96 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k102 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* !,fail *)
let k103 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k105 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k106 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k107 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k108 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k109 : plTerm = (`Atom "true" : plTerm)



(* ==========================================================================
   user:split_vars/4

   %% clause 0:  split_vars([],V0,[],[]).
   %% clause 1:  split_vars([V1|V0],V2,[V1|V3],V4):-V1@<V2,!,split_vars(V0,V2,V3,V4).
   %% clause 2:  split_vars([V1|V0],V2,V3,V4):-V1==V2,!,split_vars(V0,V2,V3,V4).
   %% clause 3:  split_vars([V1|V0],V2,V3,[V1|V4]):-V1@>V2,!,split_vars(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p24_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p24_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | _ -> plFail alt

(* clause 0:  split_vars([],V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p24_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  split_vars([V1|V0],V2,[V1|V3],V4):-V1@<V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h55 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h55 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V4 *)
  let v4 = a3 in
  p24_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk54 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s12 [| v1; v2 |] ctx alt then kk54 alt else plFail alt))

(* clause 2:  split_vars([V1|V0],V2,V3,V4):-V1==V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p24_c2_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p24_c2_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c2_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk56 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s9 [| v1; v2 |] ctx alt then kk56 alt else plFail alt))

(* clause 3:  split_vars([V1|V0],V2,V3,[V1|V4]):-V1@>V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h58 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v1 h58 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p24_c3_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p24_c3_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c3_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk57 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s14 [| v1; v2 |] ctx alt then kk57 alt else plFail alt))


(* ==========================================================================
   user:sort_vars/3

   %% clause 0:  sort_vars([],V0,V0).
   %% clause 1:  sort_vars([V1|V0],V2,V3):-split_vars(V0,V1,V6,V4),sort_vars(V6,V2,[V1|V5]),sort_vars(V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  sort_vars([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  sort_vars([V1|V0],V2,V3):-split_vars(V0,V1,V6,V4),sort_vars(V6,V2,[V1|V5]),sort_vars(V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v2) ((Jit.cons v1 v5)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:sort_vars/2

   %% clause 0:  sort_vars(V1,V0):-sort_vars(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p12_c0 a0 a1 ctx cc alt

(* clause 0:  sort_vars(V1,V0):-sort_vars(V1,V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p12_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersect_sorted_vars/3

   %% clause 0:  intersect_sorted_vars([],V0,[]):-!.
   %% clause 1:  intersect_sorted_vars(V0,[],[]).
   %% clause 2:  intersect_sorted_vars([V1|V0],[V3|V2],[V1|V4]):-V1==V3,!,intersect_sorted_vars(V0,V2,V4).
   %% clause 3:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@<V3,!,intersect_sorted_vars(V0,[V3|V2],V4).
   %% clause 4:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@>V3,!,intersect_sorted_vars([V1|V0],V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | _ -> p6_c1 a0 a1 a2 ctx cc alt

(* clause 0:  intersect_sorted_vars([],V0,[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  intersect_sorted_vars(V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  intersect_sorted_vars([V1|V0],[V3|V2],[V1|V4]):-V1==V3,!,intersect_sorted_vars(V0,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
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
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [V1|V4] *)
  let st, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h10 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v1 h10 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c2_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p6_c2_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c2_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (let kk8 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s9 [| v1; v3 |] ctx alt then kk8 alt else plFail alt))

(* clause 3:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@<V3,!,intersect_sorted_vars(V0,[V3|V2],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c3_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 a2 ctx cc alt | Ok ->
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
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  p6_c3_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p6_c3_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c3_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (let kk11 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s12 [| v1; v3 |] ctx alt then kk11 alt else plFail alt))

(* clause 4:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@>V3,!,intersect_sorted_vars([V1|V0],V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c4_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c4_slow a0 a1 a2 ctx cc alt | Ok ->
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
  | Fail -> plFail alt | Slow -> p6_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  p6_c4_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p6_c4_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c4_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (let kk13 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s14 [| v1; v3 |] ctx alt then kk13 alt else plFail alt))


(* ==========================================================================
   user:intersect_vars/3

   %% clause 0:  intersect_vars(V0,V1,V2):-sort_vars(V0,V3),sort_vars(V1,V4),intersect_sorted_vars(V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 a2 ctx cc alt

(* clause 0:  intersect_vars(V0,V1,V2):-sort_vars(V0,V3),sort_vars(V1,V4),intersect_sorted_vars(V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p19_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk40 = (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt), cp)))) alt) alt) in (if s28 [| v0 |] ctx alt then kk40 alt else plFail alt))

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p19_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk44 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r43 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k42) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r43 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k42) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)), cp)))) in (if s45 [| v0 |] ctx alt then kk44 alt else plFail alt))

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p15_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk32 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk32 alt else plFail alt
 | None -> (if s20 [| v1; v2 |] ctx alt then kk32 alt else plFail alt)))

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p15_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let kk36 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk34 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k33) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk34 alt) alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v1; k35 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk34 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk34 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k33) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk34 alt) alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v1; k35 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk34 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk36 alt else plFail alt
 | None -> (if s26 [| v1; v2 |] ctx alt then kk36 alt else plFail alt)))


(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  varbag(V1,V0):-varbag(V1,V0,[]). *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:is_disj/2

   %% clause 0:  is_disj((V2->V1;V0),(V2,!,V1;V0)):-!.
   %% clause 1:  is_disj((V1;V0),(V1;V0)).
   %% clause 2:  is_disj(not(V0),(V0,!,fail;true)).
   %% clause 3:  is_disj(\+V0,(V0,!,fail;true)).
   %% clause 4:  is_disj(V1\=V0,(V1=V0,!,fail;true)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc alt) alt) | ("\\+", 1) -> p27_c3 a0 a1 ctx cc alt | ("\\=", 2) -> p27_c4 a0 a1 ctx cc alt | ("not", 1) -> p27_c2 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_disj((V2->V1;V0),(V2,!,V1;V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2->V1;V0 *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", x61, v0) ->
        (let st, v2, v1 = match pl_deref x61 with
          | `Compound2 ("->", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| ((pl_callable "->" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V2,!,V1;V0 *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x62, x70) ->
        (let st = match pl_deref x62 with
          | `Compound2 (",", x63, x64) ->
              (match Jit.unify_sync v2 x63 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x64 with
                | `Compound2 (",", x65, x67) ->
                    (match Jit.match_atomic x65 k66 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x67 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "," [| k68; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "," 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v2; ((pl_callable "," [| k69; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x70 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| k71; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 ctx cc alt | Ok ->
  p27_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| ((pl_callable "->" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| k72; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  is_disj((V1;V0),(V1;V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1;V0 *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x73, x74) ->
        (match Jit.unify_sync v1 x73 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x74 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 ctx cc alt | Ok ->
  p27_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  is_disj(not(V0),(V0,!,fail;true)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: not(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("not", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0,!,fail;true *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x75, x80) ->
        (let st = match pl_deref x75 with
          | `Compound2 (",", x76, x77) ->
              (match Jit.unify_sync v0 x76 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_ground x77 k78 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v0; k79 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x80 k81 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v0; k82 |]) :> plTerm); k83 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 ctx cc alt | Ok ->
  p27_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k84 |]) :> plTerm); k85 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  is_disj(\+V0,(V0,!,fail;true)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: \+V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("\\+", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "\\+" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "\\+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0,!,fail;true *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x86, x91) ->
        (let st = match pl_deref x86 with
          | `Compound2 (",", x87, x88) ->
              (match Jit.unify_sync v0 x87 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_ground x88 k89 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v0; k90 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x91 k92 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v0; k93 |]) :> plTerm); k94 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 ctx cc alt | Ok ->
  p27_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\+" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k95 |]) :> plTerm); k96 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c3_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c3_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  is_disj(V1\=V0,(V1=V0,!,fail;true)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1\=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("\\=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "\\=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "\\=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1=V0,!,fail;true *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x97, x104) ->
        (let st = match pl_deref x97 with
          | `Compound2 (",", x98, x101) ->
              (let st = match pl_deref x98 with
                | `Compound2 ("=", x99, x100) ->
                    (match Jit.unify_sync v1 x99 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x100 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_ground x101 k102 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k103 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x104 k105 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k106 |]) :> plTerm); k107 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 ctx cc alt | Ok ->
  p27_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k108 |]) :> plTerm); k109 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c4_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:extract_disj/7

   %% clause 0:  extract_disj((V1,V0),(V3,V2),V4,V5,V6,V7,V8):-extract_disj(V1,V3,V4,V9,V6,V7,V10),extract_disj(V0,V2,V9,V5,V6,V10,V8).
   %% clause 1:  extract_disj(V0,V1,V2,V3,V4,V5,V6):-is_disj(V0,V7),!,V2=[disj(V7,V5,V1,V4)|V3],V6isV5+1.
   %% clause 2:  extract_disj(V0,V0,V1,V1,V2,V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt) | _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt))
  | _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  extract_disj((V1,V0),(V3,V2),V4,V5,V6,V7,V8):-extract_disj(V1,V3,V4,V9,V6,V7,V10),extract_disj(V0,V2,V9,V5,V6,V10,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V3,V2 *)
  let st, v3, v2 = match pl_deref a1 with
    | `Compound2 (",", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  (* arg 4: V5 *)
  let v5 = a3 in
  (* arg 5: V6 *)
  let v6 = a4 in
  (* arg 6: V7 *)
  let v7 = a5 in
  (* arg 7: V8 *)
  let v8 = a6 in
  p2_c0_body v1 v0 v3 v2 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "," [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 v4 (fun alt -> Jit.unify a3 v5 (fun alt -> Jit.unify a4 v6 (fun alt -> Jit.unify a5 v7 (fun alt -> Jit.unify a6 v8 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v1 v0 v3 v2 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 v3 v2 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v3) (v4) (v9) (v6) (v7) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v9) (v5) (v6) (v10) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  extract_disj(V0,V1,V2,V3,V4,V5,V6):-is_disj(V0,V7),!,V2=[disj(V7,V5,V1,V4)|V3],V6isV5+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v0) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k2) with Jit.Not_int -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r4 [| v6; ((pl_callable "+" [| v5; k3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k2) with Jit.Not_int -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r4 [| v6; ((pl_callable "+" [| v5; k3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt), cp)))) alt) alt else plFail alt)

(* clause 2:  extract_disj(V0,V0,V1,V1,V2,V3,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V3 *)
  match Jit.unify_sync v3 a6 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  p2_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v3 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:make_dummy_name/2

   %% clause 0:  make_dummy_name(V1,V0):-name('_dummy_',V3),name(V1,V4),append(V3,V4,V2),name(V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p10_c0 a0 a1 ctx cc alt

(* clause 0:  make_dummy_name(V1,V0):-name('_dummy_',V3),name(V1,V4),append(V3,V4,V2),name(V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p10_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| k18; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r17 [| v3; v4; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_sym/2

   %% clause 0:  make_sym([],[]).
   %% clause 1:  make_sym([V2|V3],[p(V2,V1)|V0]):-make_sym(V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p16_c0 a0 a1 ctx cc alt
  | #is_CONS -> p16_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  make_sym([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 ctx cc alt | Ok ->
  p16_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups (fun alt -> p16_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  make_sym([V2|V3],[p(V2,V1)|V0]):-make_sym(V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V3] *)
  let st, v2, v3 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v2, v3)
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v3); (Ok, v2, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [p(V2,V1)|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h37 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v1 = match pl_deref h37 with
          | `Compound2 ("p", x38, v1) ->
              (match Jit.unify_sync v2 x38 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "p" [| v2; v1 |]) :> plTerm), v1)
          | t -> (Jit.compound_mismatch t "p" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "p" [| v2; v1 |]) :> plTerm) v0), v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 ctx cc alt | Ok ->
  p16_c1_body v2 v3 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v3) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "p" [| v2; v1 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v2 v3 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v2 v3 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:retrieve_sym/3

   %% clause 0:  retrieve_sym(V0,[p(V3,V2)|V1],V2):-V0==V3,!.
   %% clause 1:  retrieve_sym(V0,[V2|V1],V3):-retrieve_sym(V0,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  retrieve_sym(V0,[p(V3,V2)|V1],V2):-V0==V3,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [p(V3,V2)|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h60 = head_of_CONS c and v1 = tail_of_CONS c in
        let st, v3, v2 = match pl_deref h60 with
          | `Compound2 ("p", v3, v2) ->
              (Ok, v3, v2)
          | `V _ as v ->
              let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "p" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
          | t -> (Jit.compound_mismatch t "p" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "p" [| v3; v2 |]) :> plTerm) v1); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  match Jit.unify_sync v2 a2 with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p25_c0_body v0 v3 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "p" [| v3; v2 |]) :> plTerm) v1) (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v0 v3 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v3 v2 v1 (ctx:pl_context) cc alt =
  (let kk59 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s9 [| v0; v3 |] ctx alt then kk59 alt else plFail alt))

(* clause 1:  retrieve_sym(V0,[V2|V1],V3):-retrieve_sym(V0,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  p25_c1_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p25_c1_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:copy2/3

   %% clause 0:  copy2(V0,V1,V2):-var(V0),!,retrieve_sym(V0,V2,V1).
   %% clause 1:  copy2(V0,V1,V2):-nonvar(V0),!,functor(V0,V4,V3),functor(V1,V4,V3),copy2(V0,V1,V2,1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  copy2(V0,V1,V2):-var(V0),!,retrieve_sym(V0,V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p20_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk46 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s28 [| v0 |] ctx alt then kk46 alt else plFail alt))

(* clause 1:  copy2(V0,V1,V2):-nonvar(V0),!,functor(V0,V4,V3),functor(V1,V4,V3),copy2(V0,V1,V2,1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p20_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p20_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk49 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r43 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r43 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k48) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r43 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r43 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k48) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (if s45 [| v0 |] ctx alt then kk49 alt else plFail alt))

(* ==========================================================================
   user:copy2/5

   %% clause 0:  copy2(V0,V1,V2,V3,V4):-V3>V4,!.
   %% clause 1:  copy2(V0,V1,V2,V3,V4):-V3=<V4,!,arg(V3,V0,V6),arg(V3,V1,V7),copy2(V6,V7,V2),V5isV3+1,copy2(V0,V1,V2,V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  copy2(V0,V1,V2,V3,V4):-V3>V4,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p11_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk19 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk19 alt else plFail alt
 | None -> (if s20 [| v3; v4 |] ctx alt then kk19 alt else plFail alt)))

(* clause 1:  copy2(V0,V1,V2,V3,V4):-V3=<V4,!,arg(V3,V0,V6),arg(V3,V1,V7),copy2(V6,V7,V2),V5isV3+1,copy2(V0,V1,V2,V5,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p11_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p11_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (let kk25 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk22 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k21) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk22 alt) alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v3; k23 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk22 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r24 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk22 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k21) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk22 alt) alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v3; k23 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk22 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk25 alt else plFail alt
 | None -> (if s26 [| v3; v4 |] ctx alt then kk25 alt else plFail alt)))


(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p23_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r53 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:copy/2

   %% clause 0:  copy(V1,V0):-varset(V1,V3),make_sym(V3,V2),copy2(V1,V0,V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p14_c0 a0 a1 ctx cc alt

(* clause 0:  copy(V1,V0):-varset(V1,V3),make_sym(V3,V2),copy2(V1,V0,V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_dummy_clauses/4

   %% clause 0:  make_dummy_clauses((V1;V0),V2,[V4|V3],V5):-!,copy((V2:-V1),V4),make_dummy_clauses(V0,V2,V3,V5).
   %% clause 1:  make_dummy_clauses(V0,V1,[V3|V2],V2):-copy((V1:-V0),V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p21_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p21_c1 a0 a1 a2 a3 ctx cc alt)
  | _ -> p21_c1 a0 a1 a2 a3 ctx cc alt

(* clause 0:  make_dummy_clauses((V1;V0),V2,[V4|V3],V5):-!,copy((V2:-V1),V4),make_dummy_clauses(V0,V2,V3,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V4|V3] *)
  let st, v4, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V5 *)
  let v5 = a3 in
  p21_c0_body v1 v0 v2 v4 v3 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v4 v3) (fun alt -> Jit.unify a3 v5 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v0 v2 v4 v3 v5 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v0 v2 v4 v3 v5 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 1:  make_dummy_clauses(V0,V1,[V3|V2],V2):-copy((V1:-V0),V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V3|V2] *)
  let st, v3, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p21_c1_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p21_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v1; v0 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:find_vars/3

   %% clause 0:  find_vars(V0,[V0|V1],V1):-var(V0),!.
   %% clause 1:  find_vars(V0,V1,V1):-atomic(V0),!.
   %% clause 2:  find_vars([V1|V0],V2,V3):-!,find_vars(V1,V2,V4),find_vars(V0,V4,V3).
   %% clause 3:  find_vars(V0,V1,V2):-V0=..[V4|V3],find_vars(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  find_vars(V0,[V0|V1],V1):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V0|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and v1 = tail_of_CONS c in
        match Jit.unify_sync v0 h29 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v0 v1) (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let kk27 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s28 [| v0 |] ctx alt then kk27 alt else plFail alt))

(* clause 1:  find_vars(V0,V1,V1):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let kk30 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s31 [| v0 |] ctx alt then kk30 alt else plFail alt))

(* clause 2:  find_vars([V1|V0],V2,V3):-!,find_vars(V1,V2,V4),find_vars(V0,V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p13_c2_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 3:  find_vars(V0,V1,V2):-V0=..[V4|V3],find_vars(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p13_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p13_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r5 [| v0; (Jit.cons v4 v3) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:find_vars/2

   %% clause 0:  find_vars(V1,V0):-find_vars(V1,V0,V2),V2=[].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 a1 ctx cc alt

(* clause 0:  find_vars(V1,V0):-find_vars(V1,V0,V2),V2=[]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p5_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 Jit.nil cc alt) alt) alt else plFail alt)


(* ==========================================================================
   user:treat_disj/3

   %% clause 0:  treat_disj([],V0,V0).
   %% clause 1:  treat_disj([disj((V2;V1),V3,V4,V5)|V0],V6,V7):-find_vars((V2;V1),V11),find_vars(V5,V12),intersect_vars(V11,V12,V9),make_dummy_name(V3,V10),V4=..[V10|V9],make_dummy_clauses((V2;V1),V4,V6,V8),treat_disj(V0,V8,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p4_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  treat_disj([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  treat_disj([disj((V2;V1),V3,V4,V5)|V0],V6,V7):-find_vars((V2;V1),V11),find_vars(V5,V12),intersect_vars(V11,V12,V9),make_dummy_name(V3,V10),V4=..[V10|V9],make_dummy_clauses((V2;V1),V4,V6,V8),treat_disj(V0,V8,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [disj((V2;V1),V3,V4,V5)|V0] *)
  let st, v2, v1, v3, v4, v5, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h6 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1, v3, v4, v5 = match pl_deref h6 with
          | `CompoundN ("disj", xs) when Array.length xs = 4 ->
              (let x7 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
              let st, v2, v1 = match pl_deref x7 with
                | `Compound2 (";", v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v1, v3, v4, v5))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm); (Ok, v2, v1, v3, v4, v5)
          | t -> (Jit.compound_mismatch t "disj" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v3, v4, v5, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm) v0); (Ok, v2, v1, v3, v4, v5, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V6 *)
  let v6 = a1 in
  (* arg 3: V7 *)
  let v7 = a2 in
  p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v0 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v6 (fun alt -> Jit.unify a2 v7 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v11) (v12) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v3) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r5 [| v4; (Jit.cons v10 v9) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v4) (v6) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v8) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:extract_disj/4

   %% clause 0:  extract_disj(V0,(V2:-V1),V3,V4):-V0=(V2:-V5),!,V6=0,extract_disj(V5,V1,V3,V4,V0,V6,V7).
   %% clause 1:  extract_disj(V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  extract_disj(V0,(V2:-V1),V3,V4):-V0=(V2:-V5),!,V6=0,extract_disj(V5,V1,V3,V4,V0,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V2:-V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 (":-", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ":-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p8_c0_body v0 v2 v1 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable ":-" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v2 v1 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v2 v1 v3 v4 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify v0 ((pl_callable ":-" [| v2; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 k15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 k15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt

(* clause 1:  extract_disj(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p8_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p8_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:gather_disj/4

   %% clause 0:  gather_disj([],[],V0,V0).
   %% clause 1:  gather_disj([V1|V0],V2,V3,V4):-extract_disj(V1,V7,V3,V6),V2=[V7|V5],gather_disj(V0,V5,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p9_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p9_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  gather_disj([],[],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  gather_disj([V1|V0],V2,V3,V4):-extract_disj(V1,V7,V3,V6),V2=[V7|V5],gather_disj(V0,V5,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p9_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v7) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 (Jit.cons v7 v5) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)


(* ==========================================================================
   user:eliminate_disjunctions/4

   %% clause 0:  eliminate_disjunctions(V0,V1,V2,V3):-gather_disj(V0,V1,V4,[]),treat_disj(V4,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p7_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  eliminate_disjunctions(V0,V1,V2,V3):-gather_disj(V0,V1,V4,[]),treat_disj(V4,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p7_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v4) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v4) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:inst_vars_list/2

   %% clause 0:  inst_vars_list([],V0).
   %% clause 1:  inst_vars_list([V2|V1],V0):-name(V2,[V0]),V3isV0+1,inst_vars_list(V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p22_c0 a0 a1 ctx cc alt
  | #is_CONS -> p22_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  inst_vars_list([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p22_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  inst_vars_list([V2|V1],V0):-name(V2,[V0]),V3isV0+1,inst_vars_list(V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p22_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v2; (Jit.cons v0 Jit.nil) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk51 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k50) with Jit.Not_int -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk51 alt) alt
 | None -> !r4 [| v3; ((pl_callable "+" [| v0; k52 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk51 alt) alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:inst_vars/1

   %% clause 0:  inst_vars(V0):-varset(V0,V2),[V1]=['A'],inst_vars_list(V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p18_c0 a0 ctx cc alt

(* clause 0:  inst_vars(V0):-varset(V0,V2),[V1]=['A'],inst_vars_list(V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p18_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify (Jit.cons v1 Jit.nil) k39 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V2,[]),inst_vars((V3,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p17_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V2,[]),inst_vars((V3,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p17_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p17_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons ((pl_callable ":-" [| ((pl_callable "a" [| v5; v6; v4 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "b" [| v5 |]) :> plTerm); ((pl_callable "c" [| v4 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) Jit.nil)) (v3) (v2) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (((pl_callable "," [| v3; v2 |]) :> plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p26_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p26_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "3499eca728ffd95c5789139db0dfbfab" (fun () ->
  let batch = "3499eca728ffd95c5789139db0dfbfab" in
  Jit.install batch "user" "intersect_vars" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "varbag" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "extract_disj" 7 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "sort_vars" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "treat_disj" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "find_vars" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "intersect_sorted_vars" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eliminate_disjunctions" 4 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "extract_disj" 4 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "gather_disj" 4 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "make_dummy_name" 2 (fun args ctx cc alt -> p10 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "copy2" 5 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "sort_vars" 2 (fun args ctx cc alt -> p12 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "find_vars" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "copy" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "varbag" 5 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "make_sym" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p17 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "inst_vars" 1 (fun args ctx cc alt -> p18 args.(0) ctx cc alt);
  Jit.install batch "user" "varbag" 3 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "copy2" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "make_dummy_clauses" 4 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "inst_vars_list" 2 (fun args ctx cc alt -> p22 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "varset" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "split_vars" 4 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "retrieve_sym" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p26 args.(0) ctx cc alt);
  Jit.install batch "user" "is_disj" 2 (fun args ctx cc alt -> p27 args.(0) args.(1) ctx cc alt);
  ())
