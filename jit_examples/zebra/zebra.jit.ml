[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* water *)
let k1 : plTerm = (`Atom "water" : plTerm)
let m2 = Jit.module_ "user"
let r3 = Jit.find_ref "user" "member" 2
(* zebra *)
let k4 : plTerm = (`Atom "zebra" : plTerm)
(* norwegian *)
let k5 : plTerm = (`Atom "norwegian" : plTerm)
(* blue *)
let k6 : plTerm = (`Atom "blue" : plTerm)
(* norwegian *)
let k7 : plTerm = (`Atom "norwegian" : plTerm)
(* blue *)
let k8 : plTerm = (`Atom "blue" : plTerm)
(* japanese *)
let k9 : plTerm = (`Atom "japanese" : plTerm)
(* parliaments *)
let k10 : plTerm = (`Atom "parliaments" : plTerm)
(* orange_juice *)
let k11 : plTerm = (`Atom "orange_juice" : plTerm)
(* lucky_strikes *)
let k12 : plTerm = (`Atom "lucky_strikes" : plTerm)
(* kools *)
let k13 : plTerm = (`Atom "kools" : plTerm)
(* horse *)
let k14 : plTerm = (`Atom "horse" : plTerm)
(* kools *)
let k15 : plTerm = (`Atom "kools" : plTerm)
(* horse *)
let k16 : plTerm = (`Atom "horse" : plTerm)
(* chesterfields *)
let k17 : plTerm = (`Atom "chesterfields" : plTerm)
(* fox *)
let k18 : plTerm = (`Atom "fox" : plTerm)
(* chesterfields *)
let k19 : plTerm = (`Atom "chesterfields" : plTerm)
(* fox *)
let k20 : plTerm = (`Atom "fox" : plTerm)
(* norwegian *)
let k21 : plTerm = (`Atom "norwegian" : plTerm)
(* milk *)
let k23 : plTerm = (`Atom "milk" : plTerm)
(* yellow *)
let k25 : plTerm = (`Atom "yellow" : plTerm)
(* kools *)
let k26 : plTerm = (`Atom "kools" : plTerm)
(* snails *)
let k27 : plTerm = (`Atom "snails" : plTerm)
(* winstons *)
let k28 : plTerm = (`Atom "winstons" : plTerm)
(* green *)
let k29 : plTerm = (`Atom "green" : plTerm)
(* ivory *)
let k30 : plTerm = (`Atom "ivory" : plTerm)
(* green *)
let k31 : plTerm = (`Atom "green" : plTerm)
(* ivory *)
let k32 : plTerm = (`Atom "ivory" : plTerm)
(* ukrainian *)
let k33 : plTerm = (`Atom "ukrainian" : plTerm)
(* tea *)
let k34 : plTerm = (`Atom "tea" : plTerm)
(* green *)
let k35 : plTerm = (`Atom "green" : plTerm)
(* coffee *)
let k36 : plTerm = (`Atom "coffee" : plTerm)
(* spanish *)
let k37 : plTerm = (`Atom "spanish" : plTerm)
(* dog *)
let k38 : plTerm = (`Atom "dog" : plTerm)
(* red *)
let k39 : plTerm = (`Atom "red" : plTerm)
(* english *)
let k40 : plTerm = (`Atom "english" : plTerm)



(* ==========================================================================
   user:next_to/3

   %% clause 0:  next_to(V0,V1,[V0,V1|V2]).
   %% clause 1:  next_to(V0,V1,[V1,V0|V2]).
   %% clause 2:  next_to(V0,V1,[V3|V2]):-next_to(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  next_to(V0,V1,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V0,V1|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h41 = head_of_CONS c and t42 = tail_of_CONS c in
        match Jit.unify_sync v0 h41 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v2 = match pl_deref t42 with
          | #is_CONS as c ->
              (let h43 = head_of_CONS c and v2 = tail_of_CONS c in
              match Jit.unify_sync v1 h43 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  next_to(V0,V1,[V1,V0|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V1,V0|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h44 = head_of_CONS c and t45 = tail_of_CONS c in
        match Jit.unify_sync v1 h44 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v2 = match pl_deref t45 with
          | #is_CONS as c ->
              (let h46 = head_of_CONS c and v2 = tail_of_CONS c in
              match Jit.unify_sync v0 h46 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 (Jit.cons v0 v2)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v1 (Jit.cons v0 v2)) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  next_to(V0,V1,[V3|V2]):-next_to(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c2_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:right_of/3

   %% clause 0:  right_of(V0,V1,[V1,V0|V2]).
   %% clause 1:  right_of(V0,V1,[V3|V2]):-right_of(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  right_of(V0,V1,[V1,V0|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V1,V0|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h57 = head_of_CONS c and t58 = tail_of_CONS c in
        match Jit.unify_sync v1 h57 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v2 = match pl_deref t58 with
          | #is_CONS as c ->
              (let h59 = head_of_CONS c and v2 = tail_of_CONS c in
              match Jit.unify_sync v0 h59 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 (Jit.cons v0 v2)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v1 (Jit.cons v0 v2)) (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  right_of(V0,V1,[V3|V2]):-right_of(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c1_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-member(house(red,english,V76,V77,V78),V1),member(house(V73,spanish,dog,V74,V75),V1),member(house(green,V70,V71,coffee,V72),V1),member(house(V67,ukrainian,V68,tea,V69),V1),right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V64,V65,V66),V1),member(house(V56,V57,snails,V58,winstons),V1),member(house(yellow,V53,V54,V55,kools),V1),V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51],V1=[house(V41,norwegian,V42,V43,V44)|V40],next_to(house(V32,V33,V34,V35,chesterfields),house(V36,V37,fox,V38,V39),V1),next_to(house(V24,V25,V26,V27,kools),house(V28,V29,horse,V30,V31),V1),member(house(V21,V22,V23,orange_juice,lucky_strikes),V1),member(house(V18,japanese,V19,V20,parliaments),V1),next_to(house(V10,norwegian,V11,V12,V13),house(blue,V14,V15,V16,V17),V1),member(house(V6,V7,zebra,V8,V9),V1),member(house(V2,V3,V4,water,V5),V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-member(house(red,english,V76,V77,V78),V1),member(house(V73,spanish,dog,V74,V75),V1),member(house(green,V70,V71,coffee,V72),V1),member(house(V67,ukrainian,V68,tea,V69),V1),right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V64,V65,V66),V1),member(house(V56,V57,snails,V58,winstons),V1),member(house(yellow,V53,V54,V55,kools),V1),V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51],V1=[house(V41,norwegian,V42,V43,V44)|V40],next_to(house(V32,V33,V34,V35,chesterfields),house(V36,V37,fox,V38,V39),V1),next_to(house(V24,V25,V26,V27,kools),house(V28,V29,horse,V30,V31),V1),member(house(V21,V22,V23,orange_juice,lucky_strikes),V1),member(house(V18,japanese,V19,V20,parliaments),V1),next_to(house(V10,norwegian,V11,V12,V13),house(blue,V14,V15,V16,V17),V1),member(house(V6,V7,zebra,V8,V9),V1),member(house(V2,V3,V4,water,V5),V1). *)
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
  let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v23 = plFreshVar () in let v22 = plFreshVar () in let v21 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v26 = plFreshVar () in let v25 = plFreshVar () in let v24 = plFreshVar () in let v39 = plFreshVar () in let v38 = plFreshVar () in let v37 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v40 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v41 = plFreshVar () in let v51 = plFreshVar () in let v50 = plFreshVar () in let v49 = plFreshVar () in let v48 = plFreshVar () in let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v52 = plFreshVar () in let v55 = plFreshVar () in let v54 = plFreshVar () in let v53 = plFreshVar () in let v58 = plFreshVar () in let v57 = plFreshVar () in let v56 = plFreshVar () in let v66 = plFreshVar () in let v65 = plFreshVar () in let v64 = plFreshVar () in let v63 = plFreshVar () in let v62 = plFreshVar () in let v61 = plFreshVar () in let v60 = plFreshVar () in let v59 = plFreshVar () in let v69 = plFreshVar () in let v68 = plFreshVar () in let v67 = plFreshVar () in let v72 = plFreshVar () in let v71 = plFreshVar () in let v70 = plFreshVar () in let v75 = plFreshVar () in let v74 = plFreshVar () in let v73 = plFreshVar () in let v78 = plFreshVar () in let v77 = plFreshVar () in let v76 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k39; k40; v76; v77; v78 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v73; k37; k38; v74; v75 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k35; v70; v71; k36; v72 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v67; k33; v68; k34; v69 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (((pl_callable "house" [| k31; v59; v60; v61; v62 |]) :> plTerm)) (((pl_callable "house" [| k32; v63; v64; v65; v66 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v56; v57; k27; v58; k28 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k25; v53; v54; v55; k26 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk24 = (fun alt ->
      (let kk22 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v32; v33; v34; v35; k19 |]) :> plTerm)) (((pl_callable "house" [| v36; v37; k20; v38; v39 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v24; v25; v26; v27; k15 |]) :> plTerm)) (((pl_callable "house" [| v28; v29; k16; v30; v31 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v21; v22; v23; k11; k12 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v18; k9; v19; v20; k10 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v10; k7; v11; v12; v13 |]) :> plTerm)) (((pl_callable "house" [| k8; v14; v15; v16; v17 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v6; v7; k4; v8; v9 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v2; v3; v4; k1; v5 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v1 (Jit.cons ((pl_callable "house" [| v41; k21; v42; v43; v44 |]) :> plTerm) v40) ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt))) in (if pl_unify v1 (Jit.cons v52 (Jit.cons v45 (Jit.cons ((pl_callable "house" [| v46; v47; v48; k23; v49 |]) :> plTerm) (Jit.cons v50 (Jit.cons v51 Jit.nil))))) ctx alt then (match !pending_wakeups with [] -> kk24 alt | _ -> flush_wakeups kk24 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | #is_CONS -> p2_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  data([house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)] *)
  let st, v20, v21, v22, v23, v24, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h47 = head_of_CONS c and t48 = tail_of_CONS c in
        let st, v20, v21, v22, v23, v24 = match pl_deref h47 with
          | `CompoundN ("house", xs) when Array.length xs = 5 ->
              let v20 = xs.(0) in let v21 = xs.(1) in let v22 = xs.(2) in let v23 = xs.(3) in let v24 = xs.(4) in
              (Ok, v20, v21, v22, v23, v24)
          | `V _ as v ->
              let v20 = plFreshVar () and v21 = plFreshVar () and v22 = plFreshVar () and v23 = plFreshVar () and v24 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm); (Ok, v20, v21, v22, v23, v24)
          | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t48 with
          | #is_CONS as c ->
              (let h49 = head_of_CONS c and t50 = tail_of_CONS c in
              let st, v0, v1, v2, v3, v4 = match pl_deref h49 with
                | `CompoundN ("house", xs) when Array.length xs = 5 ->
                    let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in let v4 = xs.(4) in
                    (Ok, v0, v1, v2, v3, v4)
                | `V _ as v ->
                    let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm); (Ok, v0, v1, v2, v3, v4)
                | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t50 with
                | #is_CONS as c ->
                    (let h51 = head_of_CONS c and t52 = tail_of_CONS c in
                    let st, v5, v6, v7, v8, v9 = match pl_deref h51 with
                      | `CompoundN ("house", xs) when Array.length xs = 5 ->
                          let v5 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in let v9 = xs.(4) in
                          (Ok, v5, v6, v7, v8, v9)
                      | `V _ as v ->
                          let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm); (Ok, v5, v6, v7, v8, v9)
                      | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t52 with
                      | #is_CONS as c ->
                          (let h53 = head_of_CONS c and t54 = tail_of_CONS c in
                          let st, v10, v11, v12, v13, v14 = match pl_deref h53 with
                            | `CompoundN ("house", xs) when Array.length xs = 5 ->
                                let v10 = xs.(0) in let v11 = xs.(1) in let v12 = xs.(2) in let v13 = xs.(3) in let v14 = xs.(4) in
                                (Ok, v10, v11, v12, v13, v14)
                            | `V _ as v ->
                                let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm); (Ok, v10, v11, v12, v13, v14)
                            | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          let st, v15, v16, v17, v18, v19 = match pl_deref t54 with
                            | #is_CONS as c ->
                                (let h55 = head_of_CONS c and t56 = tail_of_CONS c in
                                let st, v15, v16, v17, v18, v19 = match pl_deref h55 with
                                  | `CompoundN ("house", xs) when Array.length xs = 5 ->
                                      let v15 = xs.(0) in let v16 = xs.(1) in let v17 = xs.(2) in let v18 = xs.(3) in let v19 = xs.(4) in
                                      (Ok, v15, v16, v17, v18, v19)
                                  | `V _ as v ->
                                      let v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm); (Ok, v15, v16, v17, v18, v19)
                                  | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                match Jit.match_atomic t56 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                (Ok, v15, v16, v17, v18, v19))
                            | `V _ as v ->
                                let v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil); (Ok, v15, v16, v17, v18, v19)
                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
                      | `V _ as v ->
                          let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil)); (Ok, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
                | `V _ as v ->
                    let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))); (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil)))); (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v20, v21, v22, v23, v24, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
    | `V _ as v ->
        let v20 = plFreshVar () and v21 = plFreshVar () and v22 = plFreshVar () and v23 = plFreshVar () and v24 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))))); (Ok, v20, v21, v22, v23, v24, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  p2_c0_body v20 v21 v22 v23 v24 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  let v20 = plFreshVar () in let v21 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v24 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in let v19 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))))) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v20 v21 v22 v23 v24 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v20 v21 v22 v23 v24 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "e1e68c580808a32595f3fad07c87eef2" (fun () ->
  let batch = "e1e68c580808a32595f3fad07c87eef2" in
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "next_to" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "right_of" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  ())
