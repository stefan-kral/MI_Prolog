[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
(* 0 *)
let k3 : plTerm = (plIntTerm 0)
let o5 = Jit.op2 "-"
let k6 : is_number = (Jit.num_const (plIntTerm 1))
let k7 : Z.t = (Z.of_string "1")
let k9 : Z.t = (Z.of_string "0")
(* 0 *)
let k10 : plTerm = (plIntTerm 0)
(* 0 *)
let k11 : plTerm = (plIntTerm 0)
let k13 : is_number = (Jit.num_const (plIntTerm 1))
let k14 : Z.t = (Z.of_string "1")
(* dummy([]) *)
let k16 : plTerm = ((pl_callable "dummy" [| (`Nil () : plTerm) |]) :> plTerm)
(* dummy([]) *)
let k17 : plTerm = ((pl_callable "dummy" [| (`Nil () : plTerm) |]) :> plTerm)
(* dummy([]) *)
let k18 : plTerm = ((pl_callable "dummy" [| (`Nil () : plTerm) |]) :> plTerm)
let k19 : Z.t = (Z.of_string "0")
(* 0 *)
let k20 : plTerm = (plIntTerm 0)
(* 0 *)
let k21 : plTerm = (plIntTerm 0)
let k23 : is_number = (Jit.num_const (plIntTerm 1))
let k24 : Z.t = (Z.of_string "1")
let k26 : Z.t = (Z.of_string "0")
(* [b,a] *)
let k27 : plTerm = (Jit.cons_chain [(`Atom "b" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm))
(* a *)
let k28 : plTerm = (`Atom "a" : plTerm)
(* a *)
let k29 : plTerm = (`Atom "a" : plTerm)
(* [b,a] *)
let k30 : plTerm = (Jit.cons_chain [(`Atom "b" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm))
(* a *)
let k31 : plTerm = (`Atom "a" : plTerm)
(* a *)
let k32 : plTerm = (`Atom "a" : plTerm)
(* 21 *)
let k33 : plTerm = (plIntTerm 21)
(* 21 *)
let k34 : plTerm = (plIntTerm 21)
(* 100 *)
let k35 : plTerm = (plIntTerm 100)
(* 10 *)
let k36 : plTerm = (plIntTerm 10)
(* 4 *)
let k37 : plTerm = (plIntTerm 4)
(* [[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]] ... *)
let k38 : plTerm = (Jit.cons_chain [(Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm)); (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm)); (Jit.cons_chain [(`Atom "b" : plTerm); (`Atom "b" : plTerm)] (`Nil () : plTerm))] (`Nil () : plTerm)); (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (Jit.cons_chain [(`Atom "b" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm)); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm))] (`Nil () : plTerm))
(* 100 *)
let k39 : plTerm = (plIntTerm 100)
(* 10 *)
let k40 : plTerm = (plIntTerm 10)
(* 4 *)
let k41 : plTerm = (plIntTerm 4)
(* [[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]] ... *)
let k42 : plTerm = (Jit.cons_chain [(Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm)); (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm)); (Jit.cons_chain [(`Atom "b" : plTerm); (`Atom "b" : plTerm)] (`Nil () : plTerm))] (`Nil () : plTerm)); (Jit.cons_chain [(`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (Jit.cons_chain [(`Atom "b" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm)); (`Atom "b" : plTerm); (`Atom "a" : plTerm); (`Atom "b" : plTerm); (`Atom "a" : plTerm)] (`Nil () : plTerm))] (`Nil () : plTerm))
(* 1 *)
let k44 : plTerm = (plIntTerm 1)
let r45 = Jit.find_ref "user" "arg" 3
let s47 = Jit.find_semidet "user" "functor" 3
let s50 = Jit.find_semidet "user" "var" 1
let r51 = Jit.find_ref "user" "append" 3
let s54 = Jit.find_semidet "user" "nonvar" 1
let s58 = Jit.find_semidet "user" "atom" 1
(* 0 *)
let k59 : plTerm = (plIntTerm 0)
(* 0 *)
let k60 : plTerm = (plIntTerm 0)
let k64 : plTerm = (Jit.me_cmp "=:=")
let k65 : is_number = (Jit.num_const (plIntTerm 0))
let k66 : Z.t = (Z.of_string "0")
let k67 : is_number = (Jit.num_const (plIntTerm 1))
let k68 : Z.t = (Z.of_string "1")
let k70 : is_number = (Jit.num_const (plIntTerm 1))
let k71 : Z.t = (Z.of_string "1")
let k73 : Z.t = (Z.of_string "0")
let o75 = Jit.op2 "mod"
let k77 : is_number = (Jit.num_const (plIntTerm 251))
let o78 = Jit.op2 "*"
let k79 : is_number = (Jit.num_const (plIntTerm 17))
let r80 = Jit.find_ref "user" "length" 2
(* pattern *)
let k81 : plTerm = (`Atom "pattern" : plTerm)
(* pattern *)
let k82 : plTerm = (`Atom "pattern" : plTerm)



(* ==========================================================================
   user:get_pats/4

   %% clause 0:  get_pats(0,V0,[],V1):-!.
   %% clause 1:  get_pats(V0,[V2|V1],[V2|V3],V4):-V5isV0-1,get_pats(V5,V1,V3,V4).
   %% clause 2:  get_pats(V0,[],V1,V2):-get_pats(V0,V2,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Int z -> if Z.equal z k9 then p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt) else p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  get_pats(0,V0,[],V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k2 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  p1_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k3 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  get_pats(V0,[V2|V1],[V2|V3],V4):-V5isV0-1,get_pats(V5,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: [V2|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v2 h8 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V4 *)
  let v4 = a3 in
  p1_c1_body v0 v2 v1 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 (Jit.cons v2 v3) (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v2 v1 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v2 v1 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk4 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k7) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k6 in o5 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt) in general ()))

(* clause 2:  get_pats(V0,[],V1,V2):-get_pats(V0,V2,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p1_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:get_pats/3

   %% clause 0:  get_pats(V0,V1,V2):-get_pats(V0,V1,V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 a1 a2 ctx cc alt

(* clause 0:  get_pats(V0,V1,V2):-get_pats(V0,V1,V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p11_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:fill/3

   %% clause 0:  fill(0,V0,V0):-!.
   %% clause 1:  fill(V0,V1,[dummy([])|V2]):-V3isV0-1,fill(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> if Z.equal z k19 then p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt) else p2_c1 a0 a1 a2 ctx cc alt
  | _ -> p2_c1 a0 a1 a2 ctx cc alt

(* clause 0:  fill(0,V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k10 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k11 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  fill(V0,V1,[dummy([])|V2]):-V3isV0-1,fill(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [dummy([])|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h15 = head_of_CONS c and v2 = tail_of_CONS c in
        match Jit.match_ground h15 k16 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k17 v2); (Ok, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons k18 v2) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk12 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k14) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k13 in o5 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt) in general ()))


(* ==========================================================================
   user:init/6

   %% clause 0:  init(0,V0,V1,V2,V3,V4):-!.
   %% clause 1:  init(V0,V1,V2,V3,V4,[V6|V5]):-fill(V1,[],V10),get_pats(V3,V4,V11),V9isV2-V1,fill(V9,[pattern(V11)|V10],V6),V7isV0-1,(V1=:=0->V8isV2;V8isV1-1),init(V7,V8,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> if Z.equal z k73 then p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) else p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt
  | _ -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  init(0,V0,V1,V2,V3,V4):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k59 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k60 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  init(V0,V1,V2,V3,V4,[V6|V5]):-fill(V1,[],V10),get_pats(V3,V4,V11),V9isV2-V1,fill(V9,[pattern(V11)|V10],V6),V7isV0-1,(V1=:=0->V8isV2;V8isV1-1),init(V7,V8,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 v1 v2 v3 v4 v6 v5 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (Jit.nil) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v3) (v4) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk72 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) ((Jit.cons ((pl_callable "pattern" [| v11 |]) :> plTerm) v10)) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk69 = (fun alt ->
      (let kk62 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v7) (v8) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt61 = alt in let alt = plPushAlt (fun alt -> (match (try Some (Z.sub (Jit.int_of v1) k68) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k67 in o5 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt) in general ())) alt61 in (let kk63 = (fun _ -> scc_prune alt61; let alt = alt61 in (match (try Some (Jit.int_of v2) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (BasicArithmetic.num ~me:Jit.me_is v2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk62 alt | _ -> flush_wakeups kk62 alt) else plFail alt) in general ())) in (match (try Some (Z.compare (Jit.int_of v1) k66) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk63 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k65 in let n1 = (BasicArithmetic.num ~me:k64 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k64 n1 (=) n2 then kk63 alt else plFail alt) in general ()))))) in (match (try Some (Z.sub (Jit.int_of v0) k71) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k70 in o5 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk72 alt | _ -> flush_wakeups kk72 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o5 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk72 alt | _ -> flush_wakeups kk72 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init/5

   %% clause 0:  init(V0,V1,V2,V3,V4):-init(V0,V1,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  init(V0,V1,V2,V3,V4):-init(V0,V1,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:split/4

   %% clause 0:  split(0,[V1|V0],V1,V0):-!.
   %% clause 1:  split(V0,[V2|V1],V3,[V2|V4]):-V5isV0-1,split(V5,V1,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> if Z.equal z k26 then p3_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt) else p3_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> p3_c1 a0 a1 a2 a3 ctx cc alt

(* clause 0:  split(0,[V1|V0],V1,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k20 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k21 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  split(V0,[V2|V1],V3,[V2|V4]):-V5isV0-1,split(V5,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V2|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h25 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v2 h25 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p3_c1_body v0 v2 v1 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v2 v1 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v2 v1 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk22 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k24) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k23 in o5 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt) in general ()))


(* ==========================================================================
   user:match/2

   %% clause 0:  match([],[]):-!.
   %% clause 1:  match([V3|V2],[V1|V0]):-var(V1),!,V3=V1,match(V2,V0).
   %% clause 2:  match(V2,[V1|V0]):-nonvar(V1),V1=star(V4),!,append(V4,V3,V2),match(V3,V0).
   %% clause 3:  match([V3|V2],[V1|V0]):-(atom(V3)->V3=V1;match(V3,V1)),match(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p8_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 ctx cc alt) alt)) alt)
  | _ -> p8_c2 a0 a1 ctx cc alt

(* clause 0:  match([],[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 ctx cc alt | Ok ->
  p8_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups (fun alt -> p8_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  match([V3|V2],[V1|V0]):-var(V1),!,V3=V1,match(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk49 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk48 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v3 v1 ctx alt then (match !pending_wakeups with [] -> kk48 alt | _ -> flush_wakeups kk48 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk48 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v3 v1 ctx alt then (match !pending_wakeups with [] -> kk48 alt | _ -> flush_wakeups kk48 alt) else plFail alt))), cp)))) in (if s50 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk49 alt | _ -> flush_wakeups kk49 alt) else plFail alt))

(* clause 2:  match(V2,[V1|V0]):-nonvar(V1),V1=star(V4),!,append(V4,V3,V2),match(V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 ctx cc alt | Ok ->
  p8_c2_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk53 = (fun alt ->
      (let kk52 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (if pl_unify v1 ((pl_callable "star" [| v4 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt))) in (if s54 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk53 alt | _ -> flush_wakeups kk53 alt) else plFail alt))

(* clause 3:  match([V3|V2],[V1|V0]):-(atom(V3)->V3=V1;match(V3,V1)),match(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 ctx cc alt | Ok ->
  p8_c3_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk56 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt55 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk56 alt) alt else plFail alt)) alt55 in (let kk57 = (fun _ -> scc_prune alt55; let alt = alt55 in (if pl_unify v3 v1 ctx alt then (match !pending_wakeups with [] -> kk56 alt | _ -> flush_wakeups kk56 alt) else plFail alt)) in (if s58 [| v3 |] ctx alt then (match !pending_wakeups with [] -> kk57 alt | _ -> flush_wakeups kk57 alt) else plFail alt))))


(* ==========================================================================
   user:p_match/2

   %% clause 0:  p_match([],V0).
   %% clause 1:  p_match([V2|V1],V0):-(match(V0,V2),fail;true),p_match(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 a1 ctx cc alt
  | #is_CONS -> p6_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  p_match([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  p_match([V2|V1],V0):-(match(V0,V2),fail;true),p_match(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p6_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p6_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> kk43 alt) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)))


(* ==========================================================================
   user:p_investigate/2

   %% clause 0:  p_investigate([],V0).
   %% clause 1:  p_investigate([V2|V1],V0):-p_match(V0,V2),p_investigate(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  p_investigate([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  p_investigate([V2|V1],V0):-p_match(V0,V2),p_investigate(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:randomize/3

   %% clause 0:  randomize([],[],V0):-!.
   %% clause 1:  randomize(V0,[V2|V1],V3):-length(V0,V7),V5isV3*17 mod 251,V6isV5modV7,split(V6,V0,V2,V4),randomize(V4,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p10_c1 a0 a1 a2 ctx cc alt

(* clause 0:  randomize([],[],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  randomize(V0,[V2|V1],V3):-length(V0,V7),V5isV3*17 mod 251,V6isV5modV7,split(V6,V0,V2,V4),randomize(V4,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  p10_c1_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r80 [| v0; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk76 = (fun alt ->
      (let kk74 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v4) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v7) in o75 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk74 alt | _ -> flush_wakeups kk74 alt) else plFail alt))) in (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k79 in o78 ~me:Jit.me_is n1 n2) in let n2 = k77 in o75 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:property/3

   %% clause 0:  property([],V0,V1):-fail.
   %% clause 1:  property([V1|V0],V2,V3):-functor(V1,V2,V4),!,arg(1,V1,V3).
   %% clause 2:  property([V1|V0],V2,V3):-property(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)
  | _ -> plFail alt

(* clause 0:  property([],V0,V1):-fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  plFail alt

(* clause 1:  property([V1|V0],V2,V3):-functor(V1,V2,V4),!,arg(1,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk46 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r45 [| k44; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r45 [| k44; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s47 [| v1; v2; v4 |] ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt))

(* clause 2:  property([V1|V0],V2,V3):-property(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p7_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c2_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c2_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:investigate/2

   %% clause 0:  investigate([],V0):-!.
   %% clause 1:  investigate([V2|V1],V0):-property(V2,pattern,V3),p_investigate(V3,V0),investigate(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p13_c0 a0 a1 ctx cc alt
  | #is_CONS -> p13_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  investigate([],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  investigate([V2|V1],V0):-property(V2,pattern,V3),p_investigate(V3,V0),investigate(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p13_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (k82) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]],[a,a,a,b,[b,a],b,a,b,a]],V12),randomize(V12,V11,21),!,investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a,star(V2),star(V3)],[star(V3),star(V2),star(V2),star(V3),[star(V3)],[star(V2)]],[V9,V4,star(V5),[b,a],star(V6),V7,V8]]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]],[a,a,a,b,[b,a],b,a,b,a]],V12),randomize(V12,V11,21),!,investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a,star(V2),star(V3)],[star(V3),star(V2),star(V2),star(V3),[star(V3)],[star(V2)]],[V9,V4,star(V5),[b,a],star(V6),V7,V8]]). *)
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
  let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in let v2 = plFreshVar () in let v10 = plFreshVar () in let v3 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k39) (k40) (k41) (k42) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v12) (v11) (k34) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons k32 (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons k31 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.nil) Jit.nil)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k30 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.nil))))))) Jit.nil)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons k32 (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons k31 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.nil) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.nil) Jit.nil)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k30 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.nil))))))) Jit.nil)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p12_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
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
  cc alt

let () = Jit.register "3d25eb80450a21fbf8cf42d92a3c3533" (fun () ->
  let batch = "3d25eb80450a21fbf8cf42d92a3c3533" in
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
