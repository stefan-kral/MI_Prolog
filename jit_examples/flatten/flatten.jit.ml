[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let k2 : Z.t = (Z.of_string "1")
(* 1 *)
let k3 : plTerm = (plIntTerm 1)
let r4 = Jit.find_ref "user" "is" 2
let r6 = Jit.find_ref "user" "=.." 2
let s10 = Jit.find_semidet "user" "==" 2
let s13 = Jit.find_semidet "user" "@<" 2
let s15 = Jit.find_semidet "user" "@>" 2
(* 0 *)
let k16 : plTerm = (plIntTerm 0)
let r20 = Jit.find_ref "user" "name" 2
let r21 = Jit.find_ref "user" "append" 3
(* '_dummy_' *)
let k22 : plTerm = (`Atom "_dummy_" : plTerm)
let s24 = Jit.find_semidet "user" ">" 2
let k25 : Z.t = (Z.of_string "1")
(* 1 *)
let k27 : plTerm = (plIntTerm 1)
let r28 = Jit.find_ref "user" "arg" 3
let s30 = Jit.find_semidet "user" "=<" 2
let s32 = Jit.find_semidet "user" "var" 1
let s35 = Jit.find_semidet "user" "atomic" 1
let k39 : Z.t = (Z.of_string "1")
(* 1 *)
let k41 : plTerm = (plIntTerm 1)
(* ['A'] *)
let k48 : plTerm = (Jit.cons_chain [(`Atom "A" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k53 : plTerm = (plIntTerm 1)
(* 1 *)
let k54 : plTerm = (plIntTerm 1)
let r56 = Jit.find_ref "user" "functor" 3
let s58 = Jit.find_semidet "user" "nonvar" 1
(* 1 *)
let k60 : plTerm = (plIntTerm 1)
(* 1 *)
let k61 : plTerm = (plIntTerm 1)
let k63 : Z.t = (Z.of_string "1")
(* 1 *)
let k65 : plTerm = (plIntTerm 1)
let r66 = Jit.find_ref "user" "sort" 2
(* ! *)
let k79 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k81 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k82 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k84 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k85 : plTerm = (`Atom "!" : plTerm)
(* !,fail *)
let k91 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* !,fail *)
let k92 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k94 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k95 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k96 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k97 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k98 : plTerm = (`Atom "true" : plTerm)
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
(* !,fail *)
let k115 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* !,fail *)
let k116 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k118 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k119 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k120 : plTerm = (`Atom "true" : plTerm)
(* !,fail *)
let k121 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
(* true *)
let k122 : plTerm = (`Atom "true" : plTerm)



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
        (let h68 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h68 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (let kk67 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s13 [| v1; v2 |] ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt))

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
  (let kk69 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s10 [| v1; v2 |] ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt))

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
        (let h71 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v1 h71 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (let kk70 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s15 [| v1; v2 |] ctx alt then (match !pending_wakeups with [] -> kk70 alt | _ -> flush_wakeups kk70 alt) else plFail alt))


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
        (let h11 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v1 h11 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s10 [| v1; v3 |] ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt))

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
  (let kk12 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s13 [| v1; v3 |] ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt))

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
  (let kk14 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s15 [| v1; v3 |] ctx alt then (match !pending_wakeups with [] -> kk14 alt | _ -> flush_wakeups kk14 alt) else plFail alt))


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
  (let kk52 = (fun alt ->
      (let kk51 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk50 = (fun alt ->
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk50 alt | _ -> flush_wakeups kk50 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk50 = (fun alt ->
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk50 alt | _ -> flush_wakeups kk50 alt) else plFail alt))), cp)))) in (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk51 alt | _ -> flush_wakeups kk51 alt) else plFail alt))) in (if s32 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt))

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
  (let kk57 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk55 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k54) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk55 alt | _ -> flush_wakeups kk55 alt) else plFail alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk55 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k54) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk55 alt | _ -> flush_wakeups kk55 alt) else plFail alt))) alt) alt else plFail alt)), cp)))) in (if s58 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk57 alt | _ -> flush_wakeups kk57 alt) else plFail alt))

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
  (let kk37 = (fun alt ->
      (let kk36 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk36 alt | _ -> flush_wakeups kk36 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk37 alt else plFail alt
 | None -> (if s24 [| v1; v2 |] ctx alt then (match !pending_wakeups with [] -> kk37 alt | _ -> flush_wakeups kk37 alt) else plFail alt)))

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
  (let kk45 = (fun alt ->
      (let kk44 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk42 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk40 = (fun alt ->
      (let kk38 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk38 alt | _ -> flush_wakeups kk38 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k39) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk40 alt | _ -> flush_wakeups kk40 alt) else plFail alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v1; k41 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk40 alt) alt))) alt) alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk42 alt | _ -> flush_wakeups kk42 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk43 alt | _ -> flush_wakeups kk43 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk42 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk40 = (fun alt ->
      (let kk38 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk38 alt | _ -> flush_wakeups kk38 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k39) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk40 alt | _ -> flush_wakeups kk40 alt) else plFail alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v1; k41 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk40 alt) alt))) alt) alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk42 alt | _ -> flush_wakeups kk42 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk43 alt | _ -> flush_wakeups kk43 alt) else plFail alt))), cp)))) in (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk45 alt else plFail alt
 | None -> (if s30 [| v1; v2 |] ctx alt then (match !pending_wakeups with [] -> kk45 alt | _ -> flush_wakeups kk45 alt) else plFail alt)))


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
    | `Compound2 (";", x74, v0) ->
        (let st, v2, v1 = match pl_deref x74 with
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
    | `Compound2 (";", x75, x83) ->
        (let st = match pl_deref x75 with
          | `Compound2 (",", x76, x77) ->
              (match Jit.unify_sync v2 x76 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x77 with
                | `Compound2 (",", x78, x80) ->
                    (match Jit.match_atomic x78 k79 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x80 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "," [| k81; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "," 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v2; ((pl_callable "," [| k82; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x83 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| k84; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 ctx cc alt | Ok ->
  p27_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| ((pl_callable "->" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| k85; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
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
    | `Compound2 (";", x86, x87) ->
        (match Jit.unify_sync v1 x86 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x87 with (Fail | Slow) as st -> st | Ok ->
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
    | `Compound2 (";", x88, x93) ->
        (let st = match pl_deref x88 with
          | `Compound2 (",", x89, x90) ->
              (match Jit.unify_sync v0 x89 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_ground x90 k91 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v0; k92 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x93 k94 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v0; k95 |]) :> plTerm); k96 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 ctx cc alt | Ok ->
  p27_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k97 |]) :> plTerm); k98 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 ctx cc alt) alt) alt) alt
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
    | `Compound2 (";", x99, x104) ->
        (let st = match pl_deref x99 with
          | `Compound2 (",", x100, x101) ->
              (match Jit.unify_sync v0 x100 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_ground x101 k102 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v0; k103 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x104 k105 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v0; k106 |]) :> plTerm); k107 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 ctx cc alt | Ok ->
  p27_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\+" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k108 |]) :> plTerm); k109 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c3_body v0 ctx cc alt) alt) alt) alt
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
    | `Compound2 (";", x110, x117) ->
        (let st = match pl_deref x110 with
          | `Compound2 (",", x111, x114) ->
              (let st = match pl_deref x111 with
                | `Compound2 ("=", x112, x113) ->
                    (match Jit.unify_sync v1 x112 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x113 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_ground x114 k115 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k116 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x117 k118 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k119 |]) :> plTerm); k120 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 ctx cc alt | Ok ->
  p27_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k121 |]) :> plTerm); k122 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c4_body v1 v0 ctx cc alt) alt) alt) alt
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
      (let kk5 = (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k2) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> !r4 [| v6; ((pl_callable "+" [| v5; k3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (if pl_unify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk5 = (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k2) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> !r4 [| v6; ((pl_callable "+" [| v5; k3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (if pl_unify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))), cp)))) alt) alt else plFail alt)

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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| k22; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v1; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v3; v4; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v0; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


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
        (let h46 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v1 = match pl_deref h46 with
          | `Compound2 ("p", x47, v1) ->
              (match Jit.unify_sync v2 x47 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
        (let h73 = head_of_CONS c and v1 = tail_of_CONS c in
        let st, v3, v2 = match pl_deref h73 with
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
  (let kk72 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s10 [| v0; v3 |] ctx alt then (match !pending_wakeups with [] -> kk72 alt | _ -> flush_wakeups kk72 alt) else plFail alt))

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
  (let kk59 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s32 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt))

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
  (let kk62 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k61) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k61) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (if s58 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt))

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
  (let kk23 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk23 alt else plFail alt
 | None -> (if s24 [| v3; v4 |] ctx alt then (match !pending_wakeups with [] -> kk23 alt | _ -> flush_wakeups kk23 alt) else plFail alt)))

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
  (let kk29 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk26 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k25) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk26 alt | _ -> flush_wakeups kk26 alt) else plFail alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v3; k27 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk26 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk26 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k25) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk26 alt | _ -> flush_wakeups kk26 alt) else plFail alt
 | None -> !r4 [| v5; ((pl_callable "+" [| v3; k27 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk26 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk29 alt else plFail alt
 | None -> (if s30 [| v3; v4 |] ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt)))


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
      (if not !limits_active || limits_check (ctx.depth + 1) then !r66 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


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
        (let h33 = head_of_CONS c and v1 = tail_of_CONS c in
        match Jit.unify_sync v0 h33 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (let kk31 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s32 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt))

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
  (let kk34 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s35 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk34 alt | _ -> flush_wakeups kk34 alt) else plFail alt))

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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r6 [| v0; (Jit.cons v4 v3) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
      (if pl_unify v2 Jit.nil ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)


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
        (let h7 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1, v3, v4, v5 = match pl_deref h7 with
          | `CompoundN ("disj", xs) when Array.length xs = 4 ->
              (let x8 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
              let st, v2, v1 = match pl_deref x8 with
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
      (if not !limits_active || limits_check (ctx.depth + 1) then !r6 [| v4; (Jit.cons v10 v9) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
  (let kk18 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk17 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v6 k16 ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk17 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v6 k16 ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt))), cp)))) in (if pl_unify v0 ((pl_callable ":-" [| v2; v5 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk18 alt | _ -> flush_wakeups kk18 alt) else plFail alt))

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
      (let kk19 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v2 (Jit.cons v7 v5) ctx alt then (match !pending_wakeups with [] -> kk19 alt | _ -> flush_wakeups kk19 alt) else plFail alt))) alt) alt else plFail alt)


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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v2; (Jit.cons v0 Jit.nil) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk64 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k63) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk64 alt | _ -> flush_wakeups kk64 alt) else plFail alt
 | None -> !r4 [| v3; ((pl_callable "+" [| v0; k65 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk64 alt) alt))) alt) alt else plFail alt)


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
      (let kk49 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify (Jit.cons v1 Jit.nil) k48 ctx alt then (match !pending_wakeups with [] -> kk49 alt | _ -> flush_wakeups kk49 alt) else plFail alt))) alt) alt else plFail alt)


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

let () = Jit.register "3dab5875fe1911195aa74969d2292880" (fun () ->
  let batch = "3dab5875fe1911195aa74969d2292880" in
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
