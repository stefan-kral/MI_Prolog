[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* 0 *)
let k1 : plTerm = (plIntTerm 0)
(* 1 *)
let k2 : plTerm = (plIntTerm 1)
(* 0 *)
let k3 : plTerm = (plIntTerm 0)
(* 1 *)
let k4 : plTerm = (plIntTerm 1)
let m5 = Jit.module_ "user"
let o7 = Jit.op2 ">>"
let k8 : is_number = (Jit.num_const (plIntTerm 1))
let k10 : plTerm = (Jit.me_cmp "=:=")
let o11 = Jit.op2 "/\\"
let k12 : is_number = (Jit.num_const (plIntTerm 1))
let k13 : is_number = (Jit.num_const (plIntTerm 0))
let k14 : Z.t = (Z.of_string "0")
let o16 = Jit.op2 "-"
let k17 : is_number = (Jit.num_const (plIntTerm 1))
let k18 : Z.t = (Z.of_string "1")
let k19 : Z.t = (Z.of_string "0")
let k20 : Z.t = (Z.of_string "0")
let k21 : Z.t = (Z.of_string "0")
let k22 : Z.t = (Z.of_string "0")
let k23 : Z.t = (Z.of_string "0")
let k24 : Z.t = (Z.of_string "0")
let k25 : Z.t = (Z.of_string "0")
let k26 : Z.t = (Z.of_string "0")
let k27 : Z.t = (Z.of_string "0")
(* poly(z,[term(1,1)]) *)
let k28 : plTerm = ((pl_callable "poly" [| (`Atom "z" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
(* poly(z,[term(1,1)]) *)
let k29 : plTerm = ((pl_callable "poly" [| (`Atom "z" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
(* poly(x,[term(0,1),term(1,1)]) *)
let k30 : plTerm = ((pl_callable "poly" [| (`Atom "x" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 0); (plIntTerm 1) |]) :> plTerm); ((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
(* poly(y,[term(1,1)]) *)
let k31 : plTerm = ((pl_callable "poly" [| (`Atom "y" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
(* poly(x,[term(0,1),term(1,1)]) *)
let k32 : plTerm = ((pl_callable "poly" [| (`Atom "x" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 0); (plIntTerm 1) |]) :> plTerm); ((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
(* poly(y,[term(1,1)]) *)
let k33 : plTerm = ((pl_callable "poly" [| (`Atom "y" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
let k40 : plTerm = (Jit.me_cmp "<")
(* 10 *)
let k50 : plTerm = (plIntTerm 10)
(* 10 *)
let k51 : plTerm = (plIntTerm 10)
let o53 = Jit.op2 "+"
(* poly(y,[term(1,1)]) *)
let k59 : plTerm = ((pl_callable "poly" [| (`Atom "y" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
let s63 = Jit.find_semidet "user" "@<" 2
let o73 = Jit.op2 "*"
(* 0 *)
let k76 : plTerm = (plIntTerm 0)
(* 0 *)
let k77 : plTerm = (plIntTerm 0)
(* 0 *)
let k78 : plTerm = (plIntTerm 0)
(* 0 *)
let k81 : plTerm = (plIntTerm 0)
(* 0 *)
let k82 : plTerm = (plIntTerm 0)
(* 0 *)
let k84 : plTerm = (plIntTerm 0)
(* 0 *)
let k85 : plTerm = (plIntTerm 0)
(* 0 *)
let k86 : plTerm = (plIntTerm 0)
(* 0 *)
let k89 : plTerm = (plIntTerm 0)
(* 0 *)
let k91 : plTerm = (plIntTerm 0)
(* 0 *)
let k93 : plTerm = (plIntTerm 0)
(* 0 *)
let k94 : plTerm = (plIntTerm 0)
(* poly(x,[term(0,1),term(1,1)]) *)
let k95 : plTerm = ((pl_callable "poly" [| (`Atom "x" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 0); (plIntTerm 1) |]) :> plTerm); ((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)
(* poly(z,[term(1,1)]) *)
let k96 : plTerm = ((pl_callable "poly" [| (`Atom "z" : plTerm); (Jit.cons_chain [((pl_callable "term" [| (plIntTerm 1); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm)) |]) :> plTerm)



(* ==========================================================================
   user:term_add/3

   %% clause 0:  term_add([],V0,V0):-!.
   %% clause 1:  term_add(V0,[],V0):-!.
   %% clause 2:  term_add([term(V2,V1)|V0],[term(V2,V4)|V3],[term(V2,V6)|V5]):-!,poly_add(V1,V4,V6),term_add(V0,V3,V5).
   %% clause 3:  term_add([term(V2,V1)|V0],[term(V5,V4)|V3],[term(V2,V1)|V6]):-V2<V5,!,term_add(V0,[term(V5,V4)|V3],V6).
   %% clause 4:  term_add(V0,[term(V3,V2)|V1],[term(V3,V2)|V4]):-term_add(V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | _ -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  term_add([],V0,V0):-!. *)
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
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  term_add(V0,[],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  term_add([term(V2,V1)|V0],[term(V2,V4)|V3],[term(V2,V6)|V5]):-!,poly_add(V1,V4,V6),term_add(V0,V3,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h34 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h34 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [term(V2,V4)|V3] *)
  let st, v4, v3 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h35 = head_of_CONS c and v3 = tail_of_CONS c in
        let st, v4 = match pl_deref h35 with
          | `Compound2 ("term", x36, v4) ->
              (match Jit.unify_sync v2 x36 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v4 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v3))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v4 |]) :> plTerm) v3), v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [term(V2,V6)|V5] *)
  let st, v6, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h37 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v6 = match pl_deref h37 with
          | `Compound2 ("term", x38, v6) ->
              (match Jit.unify_sync v2 x38 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v6))
          | `V _ as v ->
              let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v6 |]) :> plTerm), v6)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v5))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v6 |]) :> plTerm) v5), v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c2_body v2 v1 v0 v4 v3 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "term" [| v2; v4 |]) :> plTerm) v3) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v2; v6 |]) :> plTerm) v5) (fun alt -> flush_wakeups (fun alt -> p3_c2_body v2 v1 v0 v4 v3 v6 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body v2 v1 v0 v4 v3 v6 v5 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 3:  term_add([term(V2,V1)|V0],[term(V5,V4)|V3],[term(V2,V1)|V6]):-V2<V5,!,term_add(V0,[term(V5,V4)|V3],V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h41 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h41 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [term(V5,V4)|V3] *)
  let st, v5, v4, v3 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h42 = head_of_CONS c and v3 = tail_of_CONS c in
        let st, v5, v4 = match pl_deref h42 with
          | `Compound2 ("term", v5, v4) ->
              (Ok, v5, v4)
          | `V _ as v ->
              let v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v5; v4 |]) :> plTerm); (Ok, v5, v4)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v4, v3))
    | `V _ as v ->
        let v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3); (Ok, v5, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [term(V2,V1)|V6] *)
  let st, v6 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h43 = head_of_CONS c and v6 = tail_of_CONS c in
        let st = match pl_deref h43 with
          | `Compound2 ("term", x44, x45) ->
              (match Jit.unify_sync v2 x44 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x45 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v6))
    | `V _ as v ->
        let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v6), v6)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c3_body v2 v1 v0 v5 v4 v3 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt -> p3_c3_body v2 v1 v0 v5 v4 v3 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c3_body v2 v1 v0 v5 v4 v3 v6 (ctx:pl_context) cc alt =
  (let kk39 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk39 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k40 v5) in let n1 = (BasicArithmetic.num ~me:k40 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k40 n1 (<) n2 then kk39 alt else plFail alt) in general ()))

(* clause 4:  term_add(V0,[term(V3,V2)|V1],[term(V3,V2)|V4]):-term_add(V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [term(V3,V2)|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h46 = head_of_CONS c and v1 = tail_of_CONS c in
        let st, v3, v2 = match pl_deref h46 with
          | `Compound2 ("term", v3, v2) ->
              (Ok, v3, v2)
          | `V _ as v ->
              let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v1); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [term(V3,V2)|V4] *)
  let st, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h47 = head_of_CONS c and v4 = tail_of_CONS c in
        let st = match pl_deref h47 with
          | `Compound2 ("term", x48, x49) ->
              (match Jit.unify_sync v3 x48 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x49 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v3; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c4_body v0 v3 v2 v1 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v1) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v4) (fun alt -> flush_wakeups (fun alt -> p3_c4_body v0 v3 v2 v1 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c4_body v0 v3 v2 v1 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:poly_add/3

   %% clause 0:  poly_add(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_add(V0,V2,V3).
   %% clause 1:  poly_add(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,add_to_order_zero_term(V0,poly(V3,V2),V4).
   %% clause 2:  poly_add(V0,poly(V2,V1),poly(V2,V3)):-!,add_to_order_zero_term(V1,V0,V3).
   %% clause 3:  poly_add(poly(V1,V0),V2,poly(V1,V3)):-!,add_to_order_zero_term(V0,V2,V3).
   %% clause 4:  poly_add(V0,V1,V2):-V2isV0+V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("poly", 2) -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt))
  | _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_add(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_add(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: poly(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("poly", x60, v2) ->
        (match Jit.unify_sync v1 x60 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x61, v3) ->
        (match Jit.unify_sync v1 x61 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 1:  poly_add(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,add_to_order_zero_term(V0,poly(V3,V2),V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: poly(V3,V2) *)
  let st, v3, v2 = match pl_deref a1 with
    | `Compound2 ("poly", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: poly(V1,V4) *)
  let st, v4 = match pl_deref a2 with
    | `Compound2 ("poly", x64, v4) ->
        (match Jit.unify_sync v1 x64 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v4 |]) :> plTerm), v4)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c1_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (let kk62 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s63 [| v1; v3 |] ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt))

(* clause 2:  poly_add(V0,poly(V2,V1),poly(V2,V3)):-!,add_to_order_zero_term(V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: poly(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("poly", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: poly(V2,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x65, v3) ->
        (match Jit.unify_sync v2 x65 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v2; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c2_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 3:  poly_add(poly(V1,V0),V2,poly(V1,V3)):-!,add_to_order_zero_term(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x66, v3) ->
        (match Jit.unify_sync v1 x66 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c3_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 4:  poly_add(V0,V1,V2):-V2isV0+V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p8_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p8_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o53 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* ==========================================================================
   user:add_to_order_zero_term/3

   %% clause 0:  add_to_order_zero_term([term(0,V1)|V0],V2,[term(0,V3)|V0]):-!,poly_add(V1,V2,V3).
   %% clause 1:  add_to_order_zero_term(V0,V1,[term(0,V1)|V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p10_c1 a0 a1 a2 ctx cc alt

(* clause 0:  add_to_order_zero_term([term(0,V1)|V0],V2,[term(0,V3)|V0]):-!,poly_add(V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [term(0,V1)|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h74 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v1 = match pl_deref h74 with
          | `Compound2 ("term", x75, v1) ->
              (match Jit.match_atomic x75 k76 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| k77; v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| k78; v1 |]) :> plTerm) v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [term(0,V3)|V0] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h79 = head_of_CONS c and t83 = tail_of_CONS c in
        let st, v3 = match pl_deref h79 with
          | `Compound2 ("term", x80, v3) ->
              (match Jit.match_atomic x80 k81 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v3))
          | `V _ as v ->
              let v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| k82; v3 |]) :> plTerm); (Ok, v3)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.unify_sync v0 t83 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| k84; v3 |]) :> plTerm) v0), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p10_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| k85; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| k86; v3 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 1:  add_to_order_zero_term(V0,V1,[term(0,V1)|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [term(0,V1)|V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h87 = head_of_CONS c and t92 = tail_of_CONS c in
        let st = match pl_deref h87 with
          | `Compound2 ("term", x88, x90) ->
              (match Jit.match_atomic x88 k89 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x90 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| k91; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 t92 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| k93; v1 |]) :> plTerm) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p10_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| k94; v1 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:poly_mul/3

   %% clause 0:  poly_mul(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_mul(V0,V2,V3).
   %% clause 1:  poly_mul(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,mul_through(V0,poly(V3,V2),V4).
   %% clause 2:  poly_mul(V0,poly(V2,V1),poly(V2,V3)):-!,mul_through(V1,V0,V3).
   %% clause 3:  poly_mul(poly(V1,V0),V2,poly(V1,V3)):-!,mul_through(V0,V2,V3).
   %% clause 4:  poly_mul(V0,V1,V2):-V2isV0*V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("poly", 2) -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt))
  | _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_mul(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_mul(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: poly(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("poly", x67, v2) ->
        (match Jit.unify_sync v1 x67 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x68, v3) ->
        (match Jit.unify_sync v1 x68 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p9_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 1:  poly_mul(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,mul_through(V0,poly(V3,V2),V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: poly(V3,V2) *)
  let st, v3, v2 = match pl_deref a1 with
    | `Compound2 ("poly", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: poly(V1,V4) *)
  let st, v4 = match pl_deref a2 with
    | `Compound2 ("poly", x70, v4) ->
        (match Jit.unify_sync v1 x70 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v4 |]) :> plTerm), v4)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p9_c1_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (let kk69 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s63 [| v1; v3 |] ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt))

(* clause 2:  poly_mul(V0,poly(V2,V1),poly(V2,V3)):-!,mul_through(V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: poly(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("poly", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: poly(V2,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x71, v3) ->
        (match Jit.unify_sync v2 x71 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v2; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p9_c2_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c2_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 3:  poly_mul(poly(V1,V0),V2,poly(V1,V3)):-!,mul_through(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x72, v3) ->
        (match Jit.unify_sync v1 x72 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p9_c3_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c3_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c3_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 4:  poly_mul(V0,V1,V2):-V2isV0*V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p9_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p9_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (match (try Some (Z.mul (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o73 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* ==========================================================================
   user:term_mul/3

   %% clause 0:  term_mul([],V0,[]):-!.
   %% clause 1:  term_mul(V0,[],[]):-!.
   %% clause 2:  term_mul([V1|V0],V2,V3):-single_term_mul(V2,V1,V4),term_mul(V0,V2,V5),term_add(V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc alt) alt)
  | _ -> p2_c1 a0 a1 a2 ctx cc alt

(* clause 0:  term_mul([],V0,[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  term_mul(V0,[],[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  term_mul([V1|V0],V2,V3):-single_term_mul(V2,V1,V4),term_mul(V0,V2,V5),term_add(V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p2_c2_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:single_term_mul/3

   %% clause 0:  single_term_mul([],V0,[]).
   %% clause 1:  single_term_mul([term(V2,V1)|V0],term(V4,V3),[term(V7,V6)|V5]):-V7isV2+V4,poly_mul(V1,V3,V6),single_term_mul(V0,term(V4,V3),V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p5_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  single_term_mul([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  single_term_mul([term(V2,V1)|V0],term(V4,V3),[term(V7,V6)|V5]):-V7isV2+V4,poly_mul(V1,V3,V6),single_term_mul(V0,term(V4,V3),V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h54 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h54 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: term(V4,V3) *)
  let st, v4, v3 = match pl_deref a1 with
    | `Compound2 ("term", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [term(V7,V6)|V5] *)
  let st, v7, v6, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h55 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v7, v6 = match pl_deref h55 with
          | `Compound2 ("term", v7, v6) ->
              (Ok, v7, v6)
          | `V _ as v ->
              let v7 = plFreshVar () and v6 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v7; v6 |]) :> plTerm); (Ok, v7, v6)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v7, v6, v5))
    | `V _ as v ->
        let v7 = plFreshVar () and v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v7; v6 |]) :> plTerm) v5); (Ok, v7, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 ((pl_callable "term" [| v4; v3 |]) :> plTerm) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v7; v6 |]) :> plTerm) v5) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 (ctx:pl_context) cc alt =
  (let kk52 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (((pl_callable "term" [| v4; v3 |]) :> plTerm)) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v2) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o53 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt) in general ()))

(* ==========================================================================
   user:mul_through/3

   %% clause 0:  mul_through([],V0,[]).
   %% clause 1:  mul_through([term(V2,V1)|V0],V3,[term(V2,V5)|V4]):-poly_mul(V1,V3,V5),mul_through(V0,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p6_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  mul_through([],V0,[]). *)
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
  cc alt

(* clause 1:  mul_through([term(V2,V1)|V0],V3,[term(V2,V5)|V4]):-poly_mul(V1,V3,V5),mul_through(V0,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h56 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h56 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: [term(V2,V5)|V4] *)
  let st, v5, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h57 = head_of_CONS c and v4 = tail_of_CONS c in
        let st, v5 = match pl_deref h57 with
          | `Compound2 ("term", x58, v5) ->
              (match Jit.unify_sync v2 x58 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v5))
          | `V _ as v ->
              let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v5 |]) :> plTerm), v5)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v4))
    | `V _ as v ->
        let v5 = plFreshVar () and v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v5 |]) :> plTerm) v4), v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c1_body v2 v1 v0 v3 v5 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v2; v5 |]) :> plTerm) v4) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v2 v1 v0 v3 v5 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v2 v1 v0 v3 v5 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v3) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:poly_exp/3

   %% clause 0:  poly_exp(0,V0,1):-!.
   %% clause 1:  poly_exp(V0,V1,V2):-V0/\1=:=0,!,V4isV0>>1,poly_exp(V4,V1,V3),poly_mul(V3,V3,V2).
   %% clause 2:  poly_exp(V0,V1,V2):-V4isV0-1,poly_exp(V4,V1,V3),poly_mul(V1,V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> if Z.equal z k22 then p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt) else p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)
  | _ -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_exp(0,V0,1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 k2 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k3 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k4 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  poly_exp(V0,V1,V2):-V0/\1=:=0,!,V4isV0>>1,poly_exp(V4,V1,V3),poly_mul(V3,V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk6 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k8 in o7 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk6 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k8 in o7 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt))), cp)))) in (let n2 = k13 in let n1 = (let n1 = (BasicArithmetic.num ~me:k10 v0) in let n2 = k12 in o11 ~me:k10 n1 n2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k10 n1 (=) n2 then kk9 alt else plFail alt))

(* clause 2:  poly_exp(V0,V1,V2):-V4isV0-1,poly_exp(V4,V1,V3),poly_mul(V1,V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk15 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k18) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk15 alt | _ -> flush_wakeups kk15 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k17 in o16 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk15 alt | _ -> flush_wakeups kk15 alt) else plFail alt) in general ()))


(* ==========================================================================
   user:test_poly/1

   %% clause 0:  test_poly(V0):-poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1)]),V1),poly_add(poly(z,[term(1,1)]),V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 ctx cc alt

(* clause 0:  test_poly(V0):-poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1)]),V1),poly_add(poly(z,[term(1,1)]),V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p1_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k32) (k33) (v1) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k29) (v1) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-poly_exp(10,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-poly_exp(10,V1,V0). *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k51) (v1) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:test_poly2/1

   %% clause 0:  test_poly2(V0):-V0=poly(y,[term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p7_c0 a0 ctx cc alt

(* clause 0:  test_poly2(V0):-V0=poly(y,[term(1,1)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p7_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  (if pl_unify v0 k59 ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:test_poly1/1

   %% clause 0:  test_poly1(V0):-V0=poly(x,[term(0,1),term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 ctx cc alt

(* clause 0:  test_poly1(V0):-V0=poly(x,[term(0,1),term(1,1)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p11_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 (ctx:pl_context) cc alt =
  (if pl_unify v0 k95 ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0):-test_poly(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p12_c0 a0 ctx cc alt

(* clause 0:  data(V0):-test_poly(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:test_poly3/1

   %% clause 0:  test_poly3(V0):-V0=poly(z,[term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p13_c0 a0 ctx cc alt

(* clause 0:  test_poly3(V0):-V0=poly(z,[term(1,1)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (if pl_unify v0 k96 ctx alt then cc alt else plFail alt)

let () = Jit.register "5144ee0414b5bf4ecdfb038d1ae7df48" (fun () ->
  let batch = "5144ee0414b5bf4ecdfb038d1ae7df48" in
  Jit.install batch "user" "poly_exp" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "test_poly" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install batch "user" "term_mul" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "term_add" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "single_term_mul" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "mul_through" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "test_poly2" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install batch "user" "poly_add" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "poly_mul" 3 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "add_to_order_zero_term" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "test_poly1" 1 (fun args ctx cc alt -> p11 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install batch "user" "test_poly3" 1 (fun args ctx cc alt -> p13 args.(0) ctx cc alt);
  ())
