[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "member" 2



(* ==========================================================================
   user:next_to/3

   %% clause 0:  next_to(V0,V1,[V0,V1|V2]).
   %% clause 1:  next_to(V0,V1,[V1,V0|V2]).
   %% clause 2:  next_to(V0,V1,[V3|V2]):-next_to(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  next_to(V0,V1,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V0,V1|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h5 = head_of_CONS c and t6 = tail_of_CONS c in
        match Jit.unify_sync v0 h5 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t6 with
          | #is_CONS as c ->
              (let h7 = head_of_CONS c and v2 = tail_of_CONS c in
              ((Jit.unify_sync v1 h7), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  next_to(V0,V1,[V1,V0|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V1,V0|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and t9 = tail_of_CONS c in
        match Jit.unify_sync v1 h8 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t9 with
          | #is_CONS as c ->
              (let h10 = head_of_CONS c and v2 = tail_of_CONS c in
              ((Jit.unify_sync v0 h10), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 (Jit.cons v0 v2)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v1 (Jit.cons v0 v2)) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  next_to(V0,V1,[V3|V2]):-next_to(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c2_slow a0 a1 a2 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c2_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (* jit: next_to(V0,V1,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:right_of/3

   %% clause 0:  right_of(V0,V1,[V1,V0|V2]).
   %% clause 1:  right_of(V0,V1,[V3|V2]):-right_of(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  right_of(V0,V1,[V1,V0|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V1,V0|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and t30 = tail_of_CONS c in
        match Jit.unify_sync v1 h29 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t30 with
          | #is_CONS as c ->
              (let h31 = head_of_CONS c and v2 = tail_of_CONS c in
              ((Jit.unify_sync v0 h31), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 (Jit.cons v0 v2)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v1 (Jit.cons v0 v2)) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  right_of(V0,V1,[V3|V2]):-right_of(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (* jit: right_of(V0,V1,V2) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-member(house(red,english,V76,V77,V78),V1),member(house(V73,spanish,dog,V74,V75),V1),member(house(green,V70,V71,coffee,V72),V1),member(house(V67,ukrainian,V68,tea,V69),V1),right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V64,V65,V66),V1),member(house(V56,V57,snails,V58,winstons),V1),member(house(yellow,V53,V54,V55,kools),V1),V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51 ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-member(house(red,english,V76,V77,V78),V1),member(house(V73,spanish,dog,V74,V75),V1),member(house(green,V70,V71,coffee,V72),V1),member(house(V67,ukrainian,V68,tea,V69),V1),right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V64,V65,V66),V1),member(house(V56,V57,snails,V58,winstons),V1),member(house(yellow,V53,V54,V55,kools),V1),V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51 ... *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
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
  (* jit: member(house(red,english,V76,V77,V78),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| (`Atom "red" : plTerm); (`Atom "english" : plTerm); v76; v77; v78 |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V73,spanish,dog,V74,V75),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v73; (`Atom "spanish" : plTerm); (`Atom "dog" : plTerm); v74; v75 |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(green,V70,V71,coffee,V72),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| (`Atom "green" : plTerm); v70; v71; (`Atom "coffee" : plTerm); v72 |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V67,ukrainian,V68,tea,V69),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v67; (`Atom "ukrainian" : plTerm); v68; (`Atom "tea" : plTerm); v69 |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V6 ... => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (((pl_callable "house" [| (`Atom "green" : plTerm); v59; v60; v61; v62 |]) :> plTerm)) (((pl_callable "house" [| (`Atom "ivory" : plTerm); v63; v64; v65; v66 |]) :> plTerm)) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V56,V57,snails,V58,winstons),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v56; v57; (`Atom "snails" : plTerm); v58; (`Atom "winstons" : plTerm) |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(yellow,V53,V54,V55,kools),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| (`Atom "yellow" : plTerm); v53; v54; v55; (`Atom "kools" : plTerm) |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk4 = (fun alt ->
      (let kk3 = (fun alt ->
      (* jit: next_to(house(V32,V33,V34,V35,chesterfields),house(V36,V ... => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v32; v33; v34; v35; (`Atom "chesterfields" : plTerm) |]) :> plTerm)) (((pl_callable "house" [| v36; v37; (`Atom "fox" : plTerm); v38; v39 |]) :> plTerm)) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: next_to(house(V24,V25,V26,V27,kools),house(V28,V29,horse ... => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v24; v25; v26; v27; (`Atom "kools" : plTerm) |]) :> plTerm)) (((pl_callable "house" [| v28; v29; (`Atom "horse" : plTerm); v30; v31 |]) :> plTerm)) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V21,V22,V23,orange_juice,lucky_strikes),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v21; v22; v23; (`Atom "orange_juice" : plTerm); (`Atom "lucky_strikes" : plTerm) |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V18,japanese,V19,V20,parliaments),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v18; (`Atom "japanese" : plTerm); v19; v20; (`Atom "parliaments" : plTerm) |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: next_to(house(V10,norwegian,V11,V12,V13),house(blue,V14, ... => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v10; (`Atom "norwegian" : plTerm); v11; v12; v13 |]) :> plTerm)) (((pl_callable "house" [| (`Atom "blue" : plTerm); v14; v15; v16; v17 |]) :> plTerm)) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V6,V7,zebra,V8,V9),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v6; v7; (`Atom "zebra" : plTerm); v8; v9 |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: member(house(V2,V3,V4,water,V5),V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r2 [| ((pl_callable "house" [| v2; v3; v4; (`Atom "water" : plTerm); v5 |]) :> plTerm); v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V1=[house(V41,norwegian,V42,V43,V44)|V40] => inline_unify *)
      (if pl_unify v1 (Jit.cons ((pl_callable "house" [| v41; (`Atom "norwegian" : plTerm); v42; v43; v44 |]) :> plTerm) v40) ctx alt then (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt) else plFail alt))) in (* jit: V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51] => inline_unify *)
      (if pl_unify v1 (Jit.cons v52 (Jit.cons v45 (Jit.cons ((pl_callable "house" [| v46; v47; v48; (`Atom "milk" : plTerm); v49 |]) :> plTerm) (Jit.cons v50 (Jit.cons v51 Jit.nil))))) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p2_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  data([house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1: [house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)] *)
  let st, v20, v21, v22, v23, v24, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h11 = head_of_CONS c and t12 = tail_of_CONS c in
        let st, v20, v21, v22, v23, v24 = match pl_deref h11 with
          | `CompoundN ("house", xs) when Array.length xs = 5 ->
              let v20 = xs.(0) in let v21 = xs.(1) in let v22 = xs.(2) in let v23 = xs.(3) in let v24 = xs.(4) in
              (Ok, v20, v21, v22, v23, v24)
          | `V _ as v ->
              let v20 = plFreshVar () and v21 = plFreshVar () and v22 = plFreshVar () and v23 = plFreshVar () and v24 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm); (Ok, v20, v21, v22, v23, v24)
          | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t12 with
          | #is_CONS as c ->
              (let h13 = head_of_CONS c and t14 = tail_of_CONS c in
              let st, v0, v1, v2, v3, v4 = match pl_deref h13 with
                | `CompoundN ("house", xs) when Array.length xs = 5 ->
                    let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in let v4 = xs.(4) in
                    (Ok, v0, v1, v2, v3, v4)
                | `V _ as v ->
                    let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm); (Ok, v0, v1, v2, v3, v4)
                | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t14 with
                | #is_CONS as c ->
                    (let h15 = head_of_CONS c and t16 = tail_of_CONS c in
                    let st, v5, v6, v7, v8, v9 = match pl_deref h15 with
                      | `CompoundN ("house", xs) when Array.length xs = 5 ->
                          let v5 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in let v9 = xs.(4) in
                          (Ok, v5, v6, v7, v8, v9)
                      | `V _ as v ->
                          let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm); (Ok, v5, v6, v7, v8, v9)
                      | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t16 with
                      | #is_CONS as c ->
                          (let h17 = head_of_CONS c and t18 = tail_of_CONS c in
                          let st, v10, v11, v12, v13, v14 = match pl_deref h17 with
                            | `CompoundN ("house", xs) when Array.length xs = 5 ->
                                let v10 = xs.(0) in let v11 = xs.(1) in let v12 = xs.(2) in let v13 = xs.(3) in let v14 = xs.(4) in
                                (Ok, v10, v11, v12, v13, v14)
                            | `V _ as v ->
                                let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm); (Ok, v10, v11, v12, v13, v14)
                            | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          let st, v15, v16, v17, v18, v19 = match pl_deref t18 with
                            | #is_CONS as c ->
                                (let h19 = head_of_CONS c and t20 = tail_of_CONS c in
                                let st, v15, v16, v17, v18, v19 = match pl_deref h19 with
                                  | `CompoundN ("house", xs) when Array.length xs = 5 ->
                                      let v15 = xs.(0) in let v16 = xs.(1) in let v17 = xs.(2) in let v18 = xs.(3) in let v19 = xs.(4) in
                                      (Ok, v15, v16, v17, v18, v19)
                                  | `V _ as v ->
                                      let v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm); (Ok, v15, v16, v17, v18, v19)
                                  | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                ((Jit.match_nil t20), v15, v16, v17, v18, v19))
                            | `V _ as v ->
                                let v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil); (Ok, v15, v16, v17, v18, v19)
                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                            | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          (st, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
                      | `V _ as v ->
                          let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil)); (Ok, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
                | `V _ as v ->
                    let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))); (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil)))); (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v20, v21, v22, v23, v24, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
    | `V _ as v ->
        let v20 = plFreshVar () and v21 = plFreshVar () and v22 = plFreshVar () and v23 = plFreshVar () and v24 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))))); (Ok, v20, v21, v22, v23, v24, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)] *)
and p2_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  match !pending_wakeups with _ :: _ -> slow () | [] ->
  (* arg 1, head: house(V20,V21,V22,V23,V24) *)
  let st, v20, v21, v22, v23, v24 = match pl_deref ah with
    | `CompoundN ("house", xs) when Array.length xs = 5 ->
        let v20 = xs.(0) in let v21 = xs.(1) in let v22 = xs.(2) in let v23 = xs.(3) in let v24 = xs.(4) in
        (Ok, v20, v21, v22, v23, v24)
    | `V _ as v ->
        let v20 = plFreshVar () and v21 = plFreshVar () and v22 = plFreshVar () and v23 = plFreshVar () and v24 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm); (Ok, v20, v21, v22, v23, v24)
    | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: [house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)] *)
  let st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref at with
    | #is_CONS as c ->
        (let h21 = head_of_CONS c and t22 = tail_of_CONS c in
        let st, v0, v1, v2, v3, v4 = match pl_deref h21 with
          | `CompoundN ("house", xs) when Array.length xs = 5 ->
              let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in let v4 = xs.(4) in
              (Ok, v0, v1, v2, v3, v4)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm); (Ok, v0, v1, v2, v3, v4)
          | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t22 with
          | #is_CONS as c ->
              (let h23 = head_of_CONS c and t24 = tail_of_CONS c in
              let st, v5, v6, v7, v8, v9 = match pl_deref h23 with
                | `CompoundN ("house", xs) when Array.length xs = 5 ->
                    let v5 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in let v9 = xs.(4) in
                    (Ok, v5, v6, v7, v8, v9)
                | `V _ as v ->
                    let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm); (Ok, v5, v6, v7, v8, v9)
                | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19 = match pl_deref t24 with
                | #is_CONS as c ->
                    (let h25 = head_of_CONS c and t26 = tail_of_CONS c in
                    let st, v10, v11, v12, v13, v14 = match pl_deref h25 with
                      | `CompoundN ("house", xs) when Array.length xs = 5 ->
                          let v10 = xs.(0) in let v11 = xs.(1) in let v12 = xs.(2) in let v13 = xs.(3) in let v14 = xs.(4) in
                          (Ok, v10, v11, v12, v13, v14)
                      | `V _ as v ->
                          let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm); (Ok, v10, v11, v12, v13, v14)
                      | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v15, v16, v17, v18, v19 = match pl_deref t26 with
                      | #is_CONS as c ->
                          (let h27 = head_of_CONS c and t28 = tail_of_CONS c in
                          let st, v15, v16, v17, v18, v19 = match pl_deref h27 with
                            | `CompoundN ("house", xs) when Array.length xs = 5 ->
                                let v15 = xs.(0) in let v16 = xs.(1) in let v17 = xs.(2) in let v18 = xs.(3) in let v19 = xs.(4) in
                                (Ok, v15, v16, v17, v18, v19)
                            | `V _ as v ->
                                let v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm); (Ok, v15, v16, v17, v18, v19)
                            | t -> (Jit.compound_mismatch t "house" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          ((Jit.match_nil t28), v15, v16, v17, v18, v19))
                      | `V _ as v ->
                          let v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil); (Ok, v15, v16, v17, v18, v19)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
                | `V _ as v ->
                    let v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil)); (Ok, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
          | `V _ as v ->
              let v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))); (Ok, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () and v9 = plFreshVar () and v10 = plFreshVar () and v11 = plFreshVar () and v12 = plFreshVar () and v13 = plFreshVar () and v14 = plFreshVar () and v15 = plFreshVar () and v16 = plFreshVar () and v17 = plFreshVar () and v18 = plFreshVar () and v19 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil)))); (Ok, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  let v20 = plFreshVar () in let v21 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v24 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in let v19 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.nil))))) (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "92815d7b419406ea950ddd0f358d1e84" (fun () ->
  let batch = "92815d7b419406ea950ddd0f358d1e84" in
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "next_to" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "right_of" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  ())
