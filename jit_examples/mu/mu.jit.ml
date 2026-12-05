[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* i *)
let k2 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k5 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k8 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k9 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k10 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k11 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k12 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k13 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k14 : plTerm = (`Atom "i" : plTerm)
(* u *)
let k16 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k18 : plTerm = (`Atom "u" : plTerm)
(* i *)
let k19 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k20 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k21 : plTerm = (`Atom "i" : plTerm)
(* u *)
let k22 : plTerm = (`Atom "u" : plTerm)
let m23 = Jit.module_ "user"
(* 1 *)
let k25 : plTerm = (plIntTerm 1)
(* 1 *)
let k26 : plTerm = (plIntTerm 1)
(* 2 *)
let k27 : plTerm = (plIntTerm 2)
(* 2 *)
let k28 : plTerm = (plIntTerm 2)
(* 3 *)
let k29 : plTerm = (plIntTerm 3)
(* 3 *)
let k30 : plTerm = (plIntTerm 3)
(* 4 *)
let k31 : plTerm = (plIntTerm 4)
(* 4 *)
let k32 : plTerm = (plIntTerm 4)
let k33 : Z.t = (Z.of_string "4")
let k34 : Z.t = (Z.of_string "3")
let k35 : Z.t = (Z.of_string "2")
let k36 : Z.t = (Z.of_string "1")
(* u *)
let k38 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k41 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k42 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k43 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k44 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k45 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k46 : plTerm = (`Atom "u" : plTerm)
let r49 = Jit.find_ref "user" "length" 2
(* [i] *)
let k50 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [i,u] *)
let k51 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* [i] *)
let k52 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [i,u] *)
let k53 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* [m,i] *)
let k55 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [[a,m,i]] *)
let k56 : plTerm = (Jit.cons_chain [(Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))] (`Nil () : plTerm))
(* [m,i] *)
let k57 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [[a,m,i]] *)
let k58 : plTerm = (Jit.cons_chain [(Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))] (`Nil () : plTerm))
let o60 = Jit.op2 "-"
let k61 : is_number = (Jit.num_const (plIntTerm 1))
let k62 : Z.t = (Z.of_string "1")
let k64 : plTerm = (Jit.me_cmp ">")
let k65 : is_number = (Jit.num_const (plIntTerm 0))
let k66 : Z.t = (Z.of_string "0")
(* [m,u,i,i,u] *)
let k69 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* [m,u,i,i,u] *)
let k70 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* m *)
let k72 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k73 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k75 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k76 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k77 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k78 : plTerm = (`Atom "m" : plTerm)



(* ==========================================================================
   user:rule3/2

   %% clause 0:  rule3([i,i,i|V0],[u|V0]).
   %% clause 1:  rule3([V1|V2],[V1|V0]):-rule3(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | _ -> plFail alt

(* clause 0:  rule3([i,i,i|V0],[u|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [i,i,i|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h1 = head_of_CONS c and t3 = tail_of_CONS c in
        match Jit.match_atomic h1 k2 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v0 = match pl_deref t3 with
          | #is_CONS as c ->
              (let h4 = head_of_CONS c and t6 = tail_of_CONS c in
              match Jit.match_atomic h4 k5 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              let st, v0 = match pl_deref t6 with
                | #is_CONS as c ->
                    (let h7 = head_of_CONS c and v0 = tail_of_CONS c in
                    match Jit.match_atomic h7 k8 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k9 v0); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k11 (Jit.cons k10 v0)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k14 (Jit.cons k13 (Jit.cons k12 v0))); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h15 = head_of_CONS c and t17 = tail_of_CONS c in
        match Jit.match_atomic h15 k16 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 t17 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons k18 v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k21 (Jit.cons k20 (Jit.cons k19 v0))) (fun alt -> Jit.unify a1 (Jit.cons k22 v0) (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  rule3([V1|V2],[V1|V0]):-rule3(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h24 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h24 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v0) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule4/2

   %% clause 0:  rule4([u,u|V0],V0).
   %% clause 1:  rule4([V1|V2],[V1|V0]):-rule4(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc alt) alt)
  | _ -> plFail alt

(* clause 0:  rule4([u,u|V0],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [u,u|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h37 = head_of_CONS c and t39 = tail_of_CONS c in
        match Jit.match_atomic h37 k38 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v0 = match pl_deref t39 with
          | #is_CONS as c ->
              (let h40 = head_of_CONS c and v0 = tail_of_CONS c in
              match Jit.match_atomic h40 k41 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k42 v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k44 (Jit.cons k43 v0)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k46 (Jit.cons k45 v0)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  rule4([V1|V2],[V1|V0]):-rule4(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h47 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h47 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  p2_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v0) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule1/2

   %% clause 0:  rule1([i],[i,u]).
   %% clause 1:  rule1([V1|V2],[V1|V0]):-rule1(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p5_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 ctx cc alt) alt)
  | _ -> plFail alt

(* clause 0:  rule1([i],[i,u]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [i] *)
  match Jit.match_ground a0 k50 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k51 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 ctx cc alt | Ok ->
  p5_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k52 (fun alt -> Jit.unify a1 k53 (fun alt -> flush_wakeups (fun alt -> p5_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  rule1([V1|V2],[V1|V0]):-rule1(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h54 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h54 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 ctx cc alt | Ok ->
  p5_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v0) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:concatenate/3

   %% clause 0:  concatenate([],V0,V0).
   %% clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  concatenate([],V0,V0). *)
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

(* clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3). *)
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
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h48 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h48 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule2/2

   %% clause 0:  rule2([m|V1],[m|V0]):-concatenate(V1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc alt
  | #is_CONS -> p8_c0 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  rule2([m|V1],[m|V0]):-concatenate(V1,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [m|V1] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h71 = head_of_CONS c and v1 = tail_of_CONS c in
        match Jit.match_atomic h71 k72 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k73 v1); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [m|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h74 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.match_atomic h74 k75 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k76 v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 ctx cc alt | Ok ->
  p8_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k77 v1) (fun alt -> Jit.unify a1 (Jit.cons k78 v0) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v1) (v0) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:rule/3

   %% clause 0:  rule(1,V0,V1):-rule1(V0,V1).
   %% clause 1:  rule(2,V0,V1):-rule2(V0,V1).
   %% clause 2:  rule(3,V0,V1):-rule3(V0,V1).
   %% clause 3:  rule(4,V0,V1):-rule4(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Int z -> if Z.equal z k36 then p1_c0 a0 a1 a2 ctx cc alt else if Z.equal z k35 then p1_c1 a0 a1 a2 ctx cc alt else if Z.equal z k34 then p1_c2 a0 a1 a2 ctx cc alt else if Z.equal z k33 then p1_c3 a0 a1 a2 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  rule(1,V0,V1):-rule1(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k25 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k26 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  rule(2,V0,V1):-rule2(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k27 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k28 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v1) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  rule(3,V0,V1):-rule3(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k29 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k30 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  rule(4,V0,V1):-rule4(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k31 with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k32 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:theorem/3

   %% clause 0:  theorem([m,i],V0,[[a,m,i]]).
   %% clause 1:  theorem(V0,V1,[[V3|V0]|V2]):-V1>0,V5isV1-1,theorem(V4,V5,V2),rule(V3,V4,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p6_c1 a0 a1 a2 ctx cc alt

(* clause 0:  theorem([m,i],V0,[[a,m,i]]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [m,i] *)
  match Jit.match_ground a0 k55 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [[a,m,i]] *)
  match Jit.match_ground a2 k56 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k57 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k58 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  theorem(V0,V1,[[V3|V0]|V2]):-V1>0,V5isV1-1,theorem(V4,V5,V2),rule(V3,V4,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [[V3|V0]|V2] *)
  let st, v3, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h67 = head_of_CONS c and v2 = tail_of_CONS c in
        let st, v3 = match pl_deref h67 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t68 = tail_of_CONS c in
              match Jit.unify_sync v0 t68 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v3 v0), v3)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v0) v2), v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c1_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons (Jit.cons v3 v0) v2) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk63 = (fun alt ->
      (let kk59 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v4) (v5) (v2) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v3) (v4) (v0) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v1) k62) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k61 in o60 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) k66) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk63 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k65 in let n1 = (BasicArithmetic.num ~me:k64 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k64 n1 (>) n2 then kk63 alt else plFail alt) in general ()))


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-length(V1,V2),theorem(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-length(V1,V2),theorem(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r49 [| v1; v2 |] { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v2) (v0) { source_module = m23; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([m,u,i,i,u]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc alt
  | #is_CONS -> p7_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  data([m,u,i,i,u]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [m,u,i,i,u] *)
  match Jit.match_ground a0 k69 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 ctx cc alt | Ok ->
  p7_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k70 (fun alt -> flush_wakeups (fun alt -> p7_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "37e467f9dfffd7ce120f35e4b9e6e43e" (fun () ->
  let batch = "37e467f9dfffd7ce120f35e4b9e6e43e" in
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
