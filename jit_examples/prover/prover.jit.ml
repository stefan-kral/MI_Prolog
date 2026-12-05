[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* fs([],[],[],[]) *)
let k1 : plTerm = ((pl_callable "fs" [| (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm) |]) :> plTerm)
let m2 = Jit.module_ "user"
(* fs([],[],[],[]) *)
let k3 : plTerm = ((pl_callable "fs" [| (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* 1 *)
let k4 : plTerm = (plIntTerm 1)
(* -a *)
let k5 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* +a *)
let k6 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* 1 *)
let k7 : plTerm = (plIntTerm 1)
(* -a *)
let k8 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* +a *)
let k9 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* 2 *)
let k10 : plTerm = (plIntTerm 2)
(* +a *)
let k11 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* -a& -a *)
let k12 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 2 *)
let k13 : plTerm = (plIntTerm 2)
(* +a *)
let k14 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* -a& -a *)
let k15 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 3 *)
let k16 : plTerm = (plIntTerm 3)
(* -a *)
let k17 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* +to_be# -to_be *)
let k18 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "to_be" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "to_be" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 3 *)
let k19 : plTerm = (plIntTerm 3)
(* -a *)
let k20 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* +to_be# -to_be *)
let k21 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "to_be" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "to_be" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 4 *)
let k22 : plTerm = (plIntTerm 4)
(* -a& -a *)
let k23 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* -a *)
let k24 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* 4 *)
let k25 : plTerm = (plIntTerm 4)
(* -a& -a *)
let k26 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* -a *)
let k27 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* 5 *)
let k28 : plTerm = (plIntTerm 5)
(* -a *)
let k29 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* +b# -a *)
let k30 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 5 *)
let k31 : plTerm = (plIntTerm 5)
(* -a *)
let k32 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* +b# -a *)
let k33 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 6 *)
let k34 : plTerm = (plIntTerm 6)
(* -a& -b *)
let k35 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* -b& -a *)
let k36 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 6 *)
let k37 : plTerm = (plIntTerm 6)
(* -a& -b *)
let k38 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* -b& -a *)
let k39 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 7 *)
let k40 : plTerm = (plIntTerm 7)
(* -a *)
let k41 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* -b# +b& -a *)
let k42 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* 7 *)
let k43 : plTerm = (plIntTerm 7)
(* -a *)
let k44 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
(* -b# +b& -a *)
let k45 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* 8 *)
let k46 : plTerm = (plIntTerm 8)
(* -a# -b# +c *)
let k47 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* -b# -a# +c *)
let k48 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* 8 *)
let k49 : plTerm = (plIntTerm 8)
(* -a# -b# +c *)
let k50 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* -b# -a# +c *)
let k51 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* 9 *)
let k52 : plTerm = (plIntTerm 9)
(* -a# +b *)
let k53 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* +b& -c# -a# +c *)
let k54 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* 9 *)
let k55 : plTerm = (plIntTerm 9)
(* -a# +b *)
let k56 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* +b& -c# -a# +c *)
let k57 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* 10 *)
let k58 : plTerm = (plIntTerm 10)
(* (-a# +c)&(-b# +c) *)
let k59 : plTerm = ((pl_callable "&" [| ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* -a& -b# +c *)
let k60 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* 10 *)
let k61 : plTerm = (plIntTerm 10)
(* (-a# +c)&(-b# +c) *)
let k62 : plTerm = ((pl_callable "&" [| ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* -a& -b# +c *)
let k63 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k64 : Z.t = (Z.of_string "10")
let k65 : Z.t = (Z.of_string "9")
let k66 : Z.t = (Z.of_string "8")
let k67 : Z.t = (Z.of_string "7")
let k68 : Z.t = (Z.of_string "6")
let k69 : Z.t = (Z.of_string "5")
let k70 : Z.t = (Z.of_string "4")
let k71 : Z.t = (Z.of_string "3")
let k72 : Z.t = (Z.of_string "2")
let k73 : Z.t = (Z.of_string "1")
(* refuted *)
let k74 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k75 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k78 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k79 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k80 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k81 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k82 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k83 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k90 : plTerm = (`Atom "refuted" : plTerm)
(* refuted *)
let k91 : plTerm = (`Atom "refuted" : plTerm)



(* ==========================================================================
   user:includes/2

   %% clause 0:  includes([V0|V1],V0):-!.
   %% clause 1:  includes([V2|V1],V0):-includes(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | _ -> plFail alt

(* clause 0:  includes([V0|V1],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0|V1] *)
  let st, v0, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v0 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 v1); (Ok, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  p7_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  includes([V2|V1],V0):-includes(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:extend/6

   %% clause 0:  extend(V0,V1,V2,V3,V4,refuted):-includes(V2,V0),!.
   %% clause 1:  extend(V0,V1,V2,V1,V3,V3):-includes(V1,V0),!.
   %% clause 2:  extend(V0,V1,V2,[V0|V1],V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  extend(V0,V1,V2,V3,V4,refuted):-includes(V2,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  match Jit.match_atomic a5 k74 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p2_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 k75 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  extend(V0,V1,V2,V1,V3,V3):-includes(V1,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p2_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 2:  extend(V0,V1,V2,[V0|V1],V3,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h76 = head_of_CONS c and t77 = tail_of_CONS c in
        match Jit.unify_sync v0 h76 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 t77 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p2_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:opposite/2

   %% clause 0:  opposite(V3&V2,V1#V0):-!,opposite(V3,V1),opposite(V2,V0).
   %% clause 1:  opposite(V3#V2,V1&V0):-!,opposite(V3,V1),opposite(V2,V0).
   %% clause 2:  opposite(+V0,-V0):-!.
   %% clause 3:  opposite(-V0,+V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 2) -> p6_c1 a0 a1 ctx cc alt | ("&", 2) -> p6_c0 a0 a1 ctx cc alt | ("+", 1) -> p6_c2 a0 a1 ctx cc alt | ("-", 1) -> p6_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  opposite(V3&V2,V1#V0):-!,opposite(V3,V1),opposite(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V3&V2 *)
  let st, v3, v2 = match pl_deref a0 with
    | `Compound2 ("&", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1#V0 *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("#", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "#" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 ctx cc alt | Ok ->
  p6_c0_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "&" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "#" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c0_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 1:  opposite(V3#V2,V1&V0):-!,opposite(V3,V1),opposite(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V3#V2 *)
  let st, v3, v2 = match pl_deref a0 with
    | `Compound2 ("#", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "#" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1&V0 *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 ctx cc alt | Ok ->
  p6_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 2:  opposite(+V0,-V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: +V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("+", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: -V0 *)
  let st = match pl_deref a1 with
    | `Compound1 ("-", x88) ->
        (match Jit.unify_sync v0 x88 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "-" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 ctx cc alt | Ok ->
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
  match !pending_wakeups with _ :: _ -> p6_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: -V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("-", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: +V0 *)
  let st = match pl_deref a1 with
    | `Compound1 ("+", x89) ->
        (match Jit.unify_sync v0 x89 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "+" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 ctx cc alt | Ok ->
  p6_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c3_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c3_body v0 (ctx:pl_context) cc alt =
  cc alt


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
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 2) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4 a0 a1 a2 ctx cc alt) alt) | ("&", 2) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("+", 1) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5 a0 a1 a2 ctx cc alt) alt) | ("-", 1) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6 a0 a1 a2 ctx cc alt) alt) | _ -> p5_c0 a0 a1 a2 ctx cc alt)
  | _ -> p5_c0 a0 a1 a2 ctx cc alt

(* clause 0:  expand(V0,refuted,refuted):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: refuted *)
  match Jit.match_atomic a1 k78 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: refuted *)
  match Jit.match_atomic a2 k79 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k80 (fun alt -> Jit.unify a2 k81 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  expand(V1&V0,fs(V2,V3,V4,V5),refuted):-includes(V2,V1&V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1&V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: refuted *)
  match Jit.match_atomic a2 k82 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 k83 (fun alt -> flush_wakeups (fun alt -> p5_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 2:  expand(V1&V0,fs(V2,V3,V4,V5),fs(V2,V3,V4,V5)):-includes(V3,V1&V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1&V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fs(V2,V3,V4,V5) *)
  let st = match pl_deref a2 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        (let x84 = xs.(0) in let x85 = xs.(1) in let x86 = xs.(2) in let x87 = xs.(3) in
        match Jit.unify_sync v2 x84 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x85 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v4 x86 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v5 x87 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fs" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c2_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 3:  expand(V1&V0,fs(V2,V3,V4,V5),V6):-!,expand(V1,fs(V2,[V1&V0|V3],V4,V5),V7),expand(V0,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1&V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("&", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V6 *)
  let v6 = a2 in
  p5_c3_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p5_c3_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c3_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 4:  expand(V1#V0,fs(V2,V3,V4,V5),V6):-!,opposite(V1#V0,V7),extend(V7,V2,V3,V8,fs(V8,V3,V4,V5),V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1#V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("#", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "#" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: fs(V2,V3,V4,V5) *)
  let st, v2, v3, v4, v5 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v2 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        (Ok, v2, v3, v4, v5)
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm); (Ok, v2, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V6 *)
  let v6 = a2 in
  p5_c4_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "#" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p5_c4_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c4_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 5:  expand(+V0,fs(V1,V2,V3,V4),V5):-!,extend(V0,V3,V4,V6,fs(V1,V2,V6,V4),V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: +V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("+", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: fs(V1,V2,V3,V4) *)
  let st, v1, v2, v3, v4 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in let v4 = xs.(3) in
        (Ok, v1, v2, v3, v4)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm); (Ok, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V5 *)
  let v5 = a2 in
  p5_c5_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm) (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p5_c5_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c5_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 6:  expand(-V0,fs(V1,V2,V3,V4),V5):-extend(V0,V4,V3,V6,fs(V1,V2,V3,V6),V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: -V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("-", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: fs(V1,V2,V3,V4) *)
  let st, v1, v2, v3, v4 = match pl_deref a1 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        let v1 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in let v4 = xs.(3) in
        (Ok, v1, v2, v3, v4)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm); (Ok, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V5 *)
  let v5 = a2 in
  p5_c6_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm) (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p5_c6_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c6_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v4) (v3) (v6) (((pl_callable "fs" [| v1; v2; v3; v6 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:add_conjunction/3

   %% clause 0:  add_conjunction(V0,V1,V2):-expand(V0,V2,V4),expand(V1,V4,V3),refute(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p10_c0 a0 a1 a2 ctx cc alt

(* clause 0:  add_conjunction(V0,V1,V2):-expand(V0,V2,V4),expand(V1,V4,V3),refute(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p10_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:refute/1

   %% clause 0:  refute(refuted):-!.
   %% clause 1:  refute(fs([V2&V1|V0],V3,V4,V5)):-opposite(V2,V8),opposite(V1,V6),V7=fs(V0,V3,V4,V5),add_conjunction(V8,V1,V7),add_conjunction(V8,V6,V7),add_conjunction(V2,V6,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 ctx cc (plPushAlt (fun alt -> p8_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "refuted" -> p8_c0 a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("fs", 4) -> p8_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  refute(refuted):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: refuted *)
  match Jit.match_atomic a0 k90 with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 ctx cc alt | Ok ->
  p8_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k91 (fun alt -> flush_wakeups (fun alt -> p8_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  refute(fs([V2&V1|V0],V3,V4,V5)):-opposite(V2,V8),opposite(V1,V6),V7=fs(V0,V3,V4,V5),add_conjunction(V8,V1,V7),add_conjunction(V8,V6,V7),add_conjunction(V2,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: fs([V2&V1|V0],V3,V4,V5) *)
  let st, v2, v1, v0, v3, v4, v5 = match pl_deref a0 with
    | `CompoundN ("fs", xs) when Array.length xs = 4 ->
        (let x93 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        let st, v2, v1, v0 = match pl_deref x93 with
          | #is_CONS as c ->
              (let h94 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h94 with
                | `Compound2 ("&", v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "&" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v1, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0, v3, v4, v5))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); v3; v4; v5 |]) :> plTerm); (Ok, v2, v1, v0, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "fs" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 ctx cc alt | Ok ->
  p8_c1_body v2 v1 v0 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fs" [| (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v2 v1 v0 v3 v4 v5 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v2 v1 v0 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk92 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v1) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v2) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 ((pl_callable "fs" [| v0; v3; v4; v5 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk92 alt | _ -> flush_wakeups kk92 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:implies/2

   %% clause 0:  implies(V1,V0):-opposite(V0,V2),add_conjunction(V1,V2,fs([],[],[],[])).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 ctx cc alt

(* clause 0:  implies(V1,V0):-opposite(V0,V2),add_conjunction(V1,V2,fs([],[],[],[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v2) (k3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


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
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Int z -> if Z.equal z k73 then p1_c0 a0 a1 a2 ctx cc alt else if Z.equal z k72 then p1_c1 a0 a1 a2 ctx cc alt else if Z.equal z k71 then p1_c2 a0 a1 a2 ctx cc alt else if Z.equal z k70 then p1_c3 a0 a1 a2 ctx cc alt else if Z.equal z k69 then p1_c4 a0 a1 a2 ctx cc alt else if Z.equal z k68 then p1_c5 a0 a1 a2 ctx cc alt else if Z.equal z k67 then p1_c6 a0 a1 a2 ctx cc alt else if Z.equal z k66 then p1_c7 a0 a1 a2 ctx cc alt else if Z.equal z k65 then p1_c8 a0 a1 a2 ctx cc alt else if Z.equal z k64 then p1_c9 a0 a1 a2 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  problem(1,-a,+a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 1 *)
  match Jit.match_atomic a0 k4 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a *)
  match Jit.match_ground a1 k5 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: +a *)
  match Jit.match_ground a2 k6 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k7 (fun alt -> Jit.unify a1 k8 (fun alt -> Jit.unify a2 k9 (fun alt -> flush_wakeups (fun alt -> p1_c0_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  problem(2,+a,-a& -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 2 *)
  match Jit.match_atomic a0 k10 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: +a *)
  match Jit.match_ground a1 k11 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: -a& -a *)
  match Jit.match_ground a2 k12 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k13 (fun alt -> Jit.unify a1 k14 (fun alt -> Jit.unify a2 k15 (fun alt -> flush_wakeups (fun alt -> p1_c1_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  problem(3,-a,+to_be# -to_be). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 3 *)
  match Jit.match_atomic a0 k16 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a *)
  match Jit.match_ground a1 k17 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: +to_be# -to_be *)
  match Jit.match_ground a2 k18 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k19 (fun alt -> Jit.unify a1 k20 (fun alt -> Jit.unify a2 k21 (fun alt -> flush_wakeups (fun alt -> p1_c2_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  problem(4,-a& -a,-a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 4 *)
  match Jit.match_atomic a0 k22 with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a& -a *)
  match Jit.match_ground a1 k23 with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: -a *)
  match Jit.match_ground a2 k24 with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k25 (fun alt -> Jit.unify a1 k26 (fun alt -> Jit.unify a2 k27 (fun alt -> flush_wakeups (fun alt -> p1_c3_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  problem(5,-a,+b# -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 5 *)
  match Jit.match_atomic a0 k28 with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a *)
  match Jit.match_ground a1 k29 with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: +b# -a *)
  match Jit.match_ground a2 k30 with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k31 (fun alt -> Jit.unify a1 k32 (fun alt -> Jit.unify a2 k33 (fun alt -> flush_wakeups (fun alt -> p1_c4_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  problem(6,-a& -b,-b& -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 6 *)
  match Jit.match_atomic a0 k34 with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a& -b *)
  match Jit.match_ground a1 k35 with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: -b& -a *)
  match Jit.match_ground a2 k36 with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k37 (fun alt -> Jit.unify a1 k38 (fun alt -> Jit.unify a2 k39 (fun alt -> flush_wakeups (fun alt -> p1_c5_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  problem(7,-a,-b# +b& -a). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 7 *)
  match Jit.match_atomic a0 k40 with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a *)
  match Jit.match_ground a1 k41 with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: -b# +b& -a *)
  match Jit.match_ground a2 k42 with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k43 (fun alt -> Jit.unify a1 k44 (fun alt -> Jit.unify a2 k45 (fun alt -> flush_wakeups (fun alt -> p1_c6_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  problem(8,-a# -b# +c,-b# -a# +c). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 8 *)
  match Jit.match_atomic a0 k46 with
  | Fail -> plFail alt | Slow -> p1_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a# -b# +c *)
  match Jit.match_ground a1 k47 with
  | Fail -> plFail alt | Slow -> p1_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: -b# -a# +c *)
  match Jit.match_ground a2 k48 with
  | Fail -> plFail alt | Slow -> p1_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k49 (fun alt -> Jit.unify a1 k50 (fun alt -> Jit.unify a2 k51 (fun alt -> flush_wakeups (fun alt -> p1_c7_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  problem(9,-a# +b,+b& -c# -a# +c). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c8_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 9 *)
  match Jit.match_atomic a0 k52 with
  | Fail -> plFail alt | Slow -> p1_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: -a# +b *)
  match Jit.match_ground a1 k53 with
  | Fail -> plFail alt | Slow -> p1_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: +b& -c# -a# +c *)
  match Jit.match_ground a2 k54 with
  | Fail -> plFail alt | Slow -> p1_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k55 (fun alt -> Jit.unify a1 k56 (fun alt -> Jit.unify a2 k57 (fun alt -> flush_wakeups (fun alt -> p1_c8_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  problem(10,(-a# +c)&(-b# +c),-a& -b# +c). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c9_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 10 *)
  match Jit.match_atomic a0 k58 with
  | Fail -> plFail alt | Slow -> p1_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: (-a# +c)&(-b# +c) *)
  match Jit.match_ground a1 k59 with
  | Fail -> plFail alt | Slow -> p1_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: -a& -b# +c *)
  match Jit.match_ground a2 k60 with
  | Fail -> plFail alt | Slow -> p1_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k61 (fun alt -> Jit.unify a1 k62 (fun alt -> Jit.unify a2 k63 (fun alt -> flush_wakeups (fun alt -> p1_c9_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c9_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:prover/0

   %% clause 0:  prover:-problem(V2,V1,V0),implies(V1,V0),fail.
   %% clause 1:  prover.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3  (ctx:pl_context) cc alt =
  p3_c0  ctx cc (plPushAlt (fun alt -> p3_c1  ctx cc alt) alt)

(* clause 0:  prover:-problem(V2,V1,V0),implies(V1,V0),fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow ctx cc alt | [] ->
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  prover. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow ctx cc alt | [] ->
  p3_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p3_c1_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-prover.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-prover. *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p9_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "ec09dd7167eb50afe45e360b084b6979" (fun () ->
  let batch = "ec09dd7167eb50afe45e360b084b6979" in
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
