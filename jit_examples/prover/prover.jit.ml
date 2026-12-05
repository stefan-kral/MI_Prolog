[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = ((pl_callable "fs" [| (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm) |]) :> plTerm)
let m2 = Jit.module_ "user"
let k3 : plTerm = ((pl_callable "fs" [| (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm); (`Nil () : plTerm) |]) :> plTerm)
let k4 : plTerm = (plIntTerm (1))
let k5 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k6 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k7 : plTerm = (plIntTerm (1))
let k8 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k9 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k10 : plTerm = (plIntTerm (2))
let k11 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k12 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k13 : plTerm = (plIntTerm (2))
let k14 : plTerm = ((pl_callable "+" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k15 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k16 : plTerm = (plIntTerm (3))
let k17 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k18 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "to_be" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "to_be" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k19 : plTerm = (plIntTerm (3))
let k20 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k21 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "to_be" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "to_be" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k22 : plTerm = (plIntTerm (4))
let k23 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k24 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k25 : plTerm = (plIntTerm (4))
let k26 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k27 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k28 : plTerm = (plIntTerm (5))
let k29 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k30 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k31 : plTerm = (plIntTerm (5))
let k32 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k33 : plTerm = ((pl_callable "#" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k34 : plTerm = (plIntTerm (6))
let k35 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k36 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k37 : plTerm = (plIntTerm (6))
let k38 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k39 : plTerm = ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k40 : plTerm = (plIntTerm (7))
let k41 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k42 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k43 : plTerm = (plIntTerm (7))
let k44 : plTerm = ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm)
let k45 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k46 : plTerm = (plIntTerm (8))
let k47 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k48 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k49 : plTerm = (plIntTerm (8))
let k50 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k51 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k52 : plTerm = (plIntTerm (9))
let k53 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k54 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k55 : plTerm = (plIntTerm (9))
let k56 : plTerm = ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k57 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "+" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k58 : plTerm = (plIntTerm (10))
let k59 : plTerm = ((pl_callable "&" [| ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k60 : plTerm = ((pl_callable "#" [| ((pl_callable "&" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k61 : plTerm = (plIntTerm (10))
let k62 : plTerm = ((pl_callable "&" [| ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "a" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "#" [| ((pl_callable "-" [| (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "+" [| (`Atom "c" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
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
let k74 : plTerm = (`Atom "refuted" : plTerm)
let k75 : plTerm = (`Atom "refuted" : plTerm)
let k78 : plTerm = (`Atom "refuted" : plTerm)
let k79 : plTerm = (`Atom "refuted" : plTerm)
let k80 : plTerm = (`Atom "refuted" : plTerm)
let k81 : plTerm = (`Atom "refuted" : plTerm)
let k88 : plTerm = (`Atom "refuted" : plTerm)
let k89 : plTerm = (`Atom "refuted" : plTerm)
let k138 : plTerm = (`Atom "refuted" : plTerm)
let k139 : plTerm = (`Atom "refuted" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:implies/2

   %% clause 0:  implies(V1,V0):-opposite(V0,V2),add_conjunction(V1,V2,fs([],[],[],[])).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc alt
  | `Nil _ -> p0_c0 a0 a1 ctx cc alt
  | #is_CONS -> p0_c0 a0 a1 ctx cc alt
  | `Atom s -> p0_c0 a0 a1 ctx cc alt
  | `Int z -> p0_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p0_c0 a0 a1 ctx cc alt
  | _ -> p0_c0 a0 a1 ctx cc alt

(* clause 0:  implies(V1,V0):-opposite(V0,V2),add_conjunction(V1,V2,fs([],[],[],[])). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v2) (k3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v2) (k3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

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
and p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k73 then p1_c0 a0 a1 a2 ctx cc alt else if Z.equal z k72 then p1_c1 a0 a1 a2 ctx cc alt else if Z.equal z k71 then p1_c2 a0 a1 a2 ctx cc alt else if Z.equal z k70 then p1_c3 a0 a1 a2 ctx cc alt else if Z.equal z k69 then p1_c4 a0 a1 a2 ctx cc alt else if Z.equal z k68 then p1_c5 a0 a1 a2 ctx cc alt else if Z.equal z k67 then p1_c6 a0 a1 a2 ctx cc alt else if Z.equal z k66 then p1_c7 a0 a1 a2 ctx cc alt else if Z.equal z k65 then p1_c8 a0 a1 a2 ctx cc alt else if Z.equal z k64 then p1_c9 a0 a1 a2 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  problem(1,-a,+a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k4; 1 | t -> Jit.atomic_status t k4) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k5; 1 | t -> Jit.unify_sync t k5) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k6; 1 | t -> Jit.unify_sync t k6) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k7 (fun alt -> plUnify a1 k8 (fun alt -> plUnify a2 k9 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  problem(2,+a,-a& -a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k10; 1 | t -> Jit.atomic_status t k10) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k11; 1 | t -> Jit.unify_sync t k11) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k12; 1 | t -> Jit.unify_sync t k12) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k13 (fun alt -> plUnify a1 k14 (fun alt -> plUnify a2 k15 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 2:  problem(3,-a,+to_be# -to_be). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k16; 1 | t -> Jit.atomic_status t k16) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k17; 1 | t -> Jit.unify_sync t k17) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k18; 1 | t -> Jit.unify_sync t k18) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k19 (fun alt -> plUnify a1 k20 (fun alt -> plUnify a2 k21 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 3:  problem(4,-a& -a,-a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k22; 1 | t -> Jit.atomic_status t k22) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k23; 1 | t -> Jit.unify_sync t k23) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k24; 1 | t -> Jit.unify_sync t k24) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k25 (fun alt -> plUnify a1 k26 (fun alt -> plUnify a2 k27 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 4:  problem(5,-a,+b# -a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k28; 1 | t -> Jit.atomic_status t k28) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k29; 1 | t -> Jit.unify_sync t k29) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k30; 1 | t -> Jit.unify_sync t k30) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k31 (fun alt -> plUnify a1 k32 (fun alt -> plUnify a2 k33 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 5:  problem(6,-a& -b,-b& -a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k34; 1 | t -> Jit.atomic_status t k34) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k35; 1 | t -> Jit.unify_sync t k35) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k36; 1 | t -> Jit.unify_sync t k36) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k37 (fun alt -> plUnify a1 k38 (fun alt -> plUnify a2 k39 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 6:  problem(7,-a,-b# +b& -a). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k40; 1 | t -> Jit.atomic_status t k40) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k41; 1 | t -> Jit.unify_sync t k41) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k42; 1 | t -> Jit.unify_sync t k42) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k43 (fun alt -> plUnify a1 k44 (fun alt -> plUnify a2 k45 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 7:  problem(8,-a# -b# +c,-b# -a# +c). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c7_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k46; 1 | t -> Jit.atomic_status t k46) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k47; 1 | t -> Jit.unify_sync t k47) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k48; 1 | t -> Jit.unify_sync t k48) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c7_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k49 (fun alt -> plUnify a1 k50 (fun alt -> plUnify a2 k51 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 8:  problem(9,-a# +b,+b& -c# -a# +c). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c8_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k52; 1 | t -> Jit.atomic_status t k52) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k53; 1 | t -> Jit.unify_sync t k53) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k54; 1 | t -> Jit.unify_sync t k54) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c8_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k55 (fun alt -> plUnify a1 k56 (fun alt -> plUnify a2 k57 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 9:  problem(10,(-a# +c)&(-b# +c),-a& -b# +c). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c9_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k58; 1 | t -> Jit.atomic_status t k58) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k59; 1 | t -> Jit.unify_sync t k59) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k60; 1 | t -> Jit.unify_sync t k60) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c9_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k61 (fun alt -> plUnify a1 k62 (fun alt -> plUnify a2 k63 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:extend/6

   %% clause 0:  extend(V0,V1,V2,V3,V4,refuted):-includes(V2,V0),!.
   %% clause 1:  extend(V0,V1,V2,V1,V3,V3):-includes(V1,V0),!.
   %% clause 2:  extend(V0,V1,V2,[V0|V1],V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_CONS -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Int z -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_compound as c -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | _ -> p2_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  extend(V0,V1,V2,V3,V4,refuted):-includes(V2,V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k74; 1 | t -> Jit.atomic_status t k74) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 k75 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  extend(V0,V1,V2,V1,V3,V3):-includes(V1,V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  extend(V0,V1,V2,[V0|V1],V3,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h76 = head_of_CONS c and t77 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h76) in if s <> 1 then s else (Jit.unify_sync !rv1 t77)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv1))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 (Jit.cons v0 v1) (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v3 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:prover/0

   %% clause 0:  prover:-problem(V2,V1,V0),implies(V1,V0),fail.
   %% clause 1:  prover.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3  (ctx:pl_context) cc alt =
  p3_c0  ctx cc (plPushAlt (fun alt -> p3_c1  ctx cc alt) alt)

(* clause 0:  prover:-problem(V2,V1,V0),implies(V1,V0),fail. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow  ctx cc alt | [] ->
  
  let st = (1) in
  if st = 1 then begin
    let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c0_slow  ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow  (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt

(* clause 1:  prover. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow  ctx cc alt | [] ->
  
  let st = (1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c1_slow  ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow  (ctx:pl_context) cc alt =
  
  flush_wakeups (fun alt -> cc alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-prover.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc alt
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c0 a0 a1 ctx cc alt
  | `Atom s -> p4_c0 a0 a1 ctx cc alt
  | `Int z -> p4_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p4_c0 a0 a1 ctx cc alt
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-prover. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p3  { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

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
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p5_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p5_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 2) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c4 a0 a1 a2 ctx cc alt) alt) | ("&", 2) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("+", 1) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c5 a0 a1 a2 ctx cc alt) alt) | ("-", 1) -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c6 a0 a1 a2 ctx cc alt) alt) | _ -> p5_c0 a0 a1 a2 ctx cc alt)
  | _ -> p5_c0 a0 a1 a2 ctx cc alt

(* clause 0:  expand(V0,refuted,refuted):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k78; 1 | t -> Jit.atomic_status t k78) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k79; 1 | t -> Jit.atomic_status t k79) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k80 (fun alt -> plUnify a2 k81 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  expand(V1&V0,fs(V2,V3,V4,V5),refuted):-includes(V2,V1&V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("&", x82, x83) -> let s = (rv1 := x82; 1) in if s <> 1 then s else let s = (rv0 := x83; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "&" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x84 = xs.(0) in let x85 = xs.(1) in let x86 = xs.(2) in let x87 = xs.(3) in let s = (rv2 := x84; 1) in if s <> 1 then s else let s = (rv3 := x85; 1) in if s <> 1 then s else let s = (rv4 := x86; 1) in if s <> 1 then s else let s = (rv5 := x87; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| !rv2; !rv3; !rv4; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k88; 1 | t -> Jit.atomic_status t k88) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> plUnify a2 k89 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  expand(V1&V0,fs(V2,V3,V4,V5),fs(V2,V3,V4,V5)):-includes(V3,V1&V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("&", x90, x91) -> let s = (rv1 := x90; 1) in if s <> 1 then s else let s = (rv0 := x91; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "&" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x92 = xs.(0) in let x93 = xs.(1) in let x94 = xs.(2) in let x95 = xs.(3) in let s = (rv2 := x92; 1) in if s <> 1 then s else let s = (rv3 := x93; 1) in if s <> 1 then s else let s = (rv4 := x94; 1) in if s <> 1 then s else let s = (rv5 := x95; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| !rv2; !rv3; !rv4; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x96 = xs.(0) in let x97 = xs.(1) in let x98 = xs.(2) in let x99 = xs.(3) in let s = (Jit.unify_sync !rv2 x96) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x97) in if s <> 1 then s else let s = (Jit.unify_sync !rv4 x98) in if s <> 1 then s else let s = (Jit.unify_sync !rv5 x99) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fs" [| !rv2; !rv3; !rv4; !rv5 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (((pl_callable "&" [| v1; v0 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 3:  expand(V1&V0,fs(V2,V3,V4,V5),V6):-!,expand(V1,fs(V2,[V1&V0|V3],V4,V5),V7),expand(V0,V7,V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("&", x100, x101) -> let s = (rv1 := x100; 1) in if s <> 1 then s else let s = (rv0 := x101; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "&" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x102 = xs.(0) in let x103 = xs.(1) in let x104 = xs.(2) in let x105 = xs.(3) in let s = (rv2 := x102; 1) in if s <> 1 then s else let s = (rv3 := x103; 1) in if s <> 1 then s else let s = (rv4 := x104; 1) in if s <> 1 then s else let s = (rv5 := x105; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| !rv2; !rv3; !rv4; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    let s = (rv6 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p5_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> plUnify a2 v6 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (((pl_callable "fs" [| v2; (Jit.cons ((pl_callable "&" [| v1; v0 |]) :> plTerm) v3); v4; v5 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 4:  expand(V1#V0,fs(V2,V3,V4,V5),V6):-!,opposite(V1#V0,V7),extend(V7,V2,V3,V8,fs(V8,V3,V4,V5),V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("#", x106, x107) -> let s = (rv1 := x106; 1) in if s <> 1 then s else let s = (rv0 := x107; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "#" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x108 = xs.(0) in let x109 = xs.(1) in let x110 = xs.(2) in let x111 = xs.(3) in let s = (rv2 := x108; 1) in if s <> 1 then s else let s = (rv3 := x109; 1) in if s <> 1 then s else let s = (rv4 := x110; 1) in if s <> 1 then s else let s = (rv5 := x111; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| !rv2; !rv3; !rv4; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    let s = (rv6 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v8 = plFreshVar () in let v7 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p5_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 ((pl_callable "#" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "fs" [| v2; v3; v4; v5 |]) :> plTerm) (fun alt -> plUnify a2 v6 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (((pl_callable "#" [| v1; v0 |]) :> plTerm)) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v7) (v2) (v3) (v8) (((pl_callable "fs" [| v8; v3; v4; v5 |]) :> plTerm)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 5:  expand(+V0,fs(V1,V2,V3,V4),V5):-!,extend(V0,V3,V4,V6,fs(V1,V2,V6,V4),V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c5_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("+", x112) -> let s = (rv0 := x112; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "+" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x113 = xs.(0) in let x114 = xs.(1) in let x115 = xs.(2) in let x116 = xs.(3) in let s = (rv1 := x113; 1) in if s <> 1 then s else let s = (rv2 := x114; 1) in if s <> 1 then s else let s = (rv3 := x115; 1) in if s <> 1 then s else let s = (rv4 := x116; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| !rv1; !rv2; !rv3; !rv4 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    let s = (rv5 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p5_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm) (fun alt -> plUnify a2 v5 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) (v4) (v6) (((pl_callable "fs" [| v1; v2; v6; v4 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 6:  expand(-V0,fs(V1,V2,V3,V4),V5):-extend(V0,V4,V3,V6,fs(V1,V2,V3,V6),V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c6_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("-", x117) -> let s = (rv0 := x117; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x118 = xs.(0) in let x119 = xs.(1) in let x120 = xs.(2) in let x121 = xs.(3) in let s = (rv1 := x118; 1) in if s <> 1 then s else let s = (rv2 := x119; 1) in if s <> 1 then s else let s = (rv3 := x120; 1) in if s <> 1 then s else let s = (rv4 := x121; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| !rv1; !rv2; !rv3; !rv4 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    let s = (rv5 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v4) (v3) (v6) (((pl_callable "fs" [| v1; v2; v3; v6 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "fs" [| v1; v2; v3; v4 |]) :> plTerm) (fun alt -> plUnify a2 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v4) (v3) (v6) (((pl_callable "fs" [| v1; v2; v3; v6 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:opposite/2

   %% clause 0:  opposite(V3&V2,V1#V0):-!,opposite(V3,V1),opposite(V2,V0).
   %% clause 1:  opposite(V3#V2,V1&V0):-!,opposite(V3,V1),opposite(V2,V0).
   %% clause 2:  opposite(+V0,-V0):-!.
   %% clause 3:  opposite(-V0,+V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("#", 2) -> p6_c1 a0 a1 ctx cc alt | ("&", 2) -> p6_c0 a0 a1 ctx cc alt | ("+", 1) -> p6_c2 a0 a1 ctx cc alt | ("-", 1) -> p6_c3 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  opposite(V3&V2,V1#V0):-!,opposite(V3,V1),opposite(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("&", x122, x123) -> let s = (rv3 := x122; 1) in if s <> 1 then s else let s = (rv2 := x123; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "&" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("#", x124, x125) -> let s = (rv1 := x124; 1) in if s <> 1 then s else let s = (rv0 := x125; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "#" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "&" [| v3; v2 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "#" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt

(* clause 1:  opposite(V3#V2,V1&V0):-!,opposite(V3,V1),opposite(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("#", x126, x127) -> let s = (rv3 := x126; 1) in if s <> 1 then s else let s = (rv2 := x127; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "#" [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "#" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("&", x128, x129) -> let s = (rv1 := x128; 1) in if s <> 1 then s else let s = (rv0 := x129; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "&" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "#" [| v3; v2 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "&" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt

(* clause 2:  opposite(+V0,-V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("+", x130) -> let s = (rv0 := x130; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "+" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("-", x131) -> let s = (Jit.unify_sync !rv0 x131) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p6_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 3:  opposite(-V0,+V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c3_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("-", x132) -> let s = (rv0 := x132; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("+", x133) -> let s = (Jit.unify_sync !rv0 x133) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "+" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p6_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "+" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:includes/2

   %% clause 0:  includes([V0|V1],V0):-!.
   %% clause 1:  includes([V2|V1],V0):-includes(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  includes([V0|V1],V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h134 = head_of_CONS c and t135 = tail_of_CONS c in
                     let s = (rv0 := h134; 1) in if s <> 1 then s else (rv1 := t135; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv0 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 (Jit.cons v0 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 1:  includes([V2|V1],V0):-includes(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h136 = head_of_CONS c and t137 = tail_of_CONS c in
                     let s = (rv2 := h136; 1) in if s <> 1 then s else (rv1 := t137; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:refute/1

   %% clause 0:  refute(refuted):-!.
   %% clause 1:  refute(fs([V2&V1|V0],V3,V4,V5)):-opposite(V2,V8),opposite(V1,V6),V7=fs(V0,V3,V4,V5),add_conjunction(V8,V1,V7),add_conjunction(V8,V6,V7),add_conjunction(V2,V6,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 ctx cc (plPushAlt (fun alt -> p8_c1 a0 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "refuted" -> p8_c0 a0 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("fs", 4) -> p8_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  refute(refuted):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k138; 1 | t -> Jit.atomic_status t k138) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k139 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt

(* clause 1:  refute(fs([V2&V1|V0],V3,V4,V5)):-opposite(V2,V8),opposite(V1,V6),V7=fs(V0,V3,V4,V5),add_conjunction(V8,V1,V7),add_conjunction(V8,V6,V7),add_conjunction(V2,V6,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("fs", xs) when Array.length xs = 4 -> let x140 = xs.(0) in let x141 = xs.(1) in let x142 = xs.(2) in let x143 = xs.(3) in let s = (match pl_deref x140 with
  | #is_CONS as c -> let h144 = head_of_CONS c and t145 = tail_of_CONS c in
                     let s = (match pl_deref h144 with
  | `Compound2 ("&", x146, x147) -> let s = (rv2 := x146; 1) in if s <> 1 then s else let s = (rv1 := x147; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "&" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "&" 2) in if s <> 1 then s else (rv0 := t145; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "&" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else let s = (rv3 := x141; 1) in if s <> 1 then s else let s = (rv4 := x142; 1) in if s <> 1 then s else let s = (rv5 := x143; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fs" [| (Jit.cons ((pl_callable "&" [| !rv2; !rv1 |]) :> plTerm) !rv0); !rv3; !rv4; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fs" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 ((pl_callable "fs" [| v0; v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v1) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v2) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 ((pl_callable "fs" [| (Jit.cons ((pl_callable "&" [| v2; v1 |]) :> plTerm) v0); v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 ((pl_callable "fs" [| v0; v3; v4; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v1) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v8) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v2) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 ctx cc alt
  | `Nil _ -> p9_c0 a0 ctx cc alt
  | #is_CONS -> p9_c0 a0 ctx cc alt
  | `Atom s -> p9_c0 a0 ctx cc alt
  | `Int z -> p9_c0 a0 ctx cc alt
  | #is_compound as c -> p9_c0 a0 ctx cc alt
  | _ -> p9_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:add_conjunction/3

   %% clause 0:  add_conjunction(V0,V1,V2):-expand(V0,V2,V4),expand(V1,V4,V3),refute(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p10_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p10_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p10_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p10_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p10_c0 a0 a1 a2 ctx cc alt
  | _ -> p10_c0 a0 a1 a2 ctx cc alt

(* clause 0:  add_conjunction(V0,V1,V2):-expand(V0,V2,V4),expand(V1,V4,V3),refute(V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

let () = Jit.register "45fa4a466e4683093344dadac3e78f97" (fun () ->
  Jit.install "user" "implies" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "problem" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "extend" 6 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "prover" 0 (fun args ctx cc alt -> p3  ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "expand" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "opposite" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "includes" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "refute" 1 (fun args ctx cc alt -> p8 args.(0) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install "user" "add_conjunction" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  ())
