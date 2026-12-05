[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = (`Atom "water" : plTerm)
let m2 = Jit.module_ "user"
let r3 = Jit.find_ref "user" "member" 2
let k4 : plTerm = (`Atom "zebra" : plTerm)
let k5 : plTerm = (`Atom "norwegian" : plTerm)
let k6 : plTerm = (`Atom "blue" : plTerm)
let k7 : plTerm = (`Atom "norwegian" : plTerm)
let k8 : plTerm = (`Atom "blue" : plTerm)
let k9 : plTerm = (`Atom "japanese" : plTerm)
let k10 : plTerm = (`Atom "parliaments" : plTerm)
let k11 : plTerm = (`Atom "orange_juice" : plTerm)
let k12 : plTerm = (`Atom "lucky_strikes" : plTerm)
let k13 : plTerm = (`Atom "kools" : plTerm)
let k14 : plTerm = (`Atom "horse" : plTerm)
let k15 : plTerm = (`Atom "kools" : plTerm)
let k16 : plTerm = (`Atom "horse" : plTerm)
let k17 : plTerm = (`Atom "chesterfields" : plTerm)
let k18 : plTerm = (`Atom "fox" : plTerm)
let k19 : plTerm = (`Atom "chesterfields" : plTerm)
let k20 : plTerm = (`Atom "fox" : plTerm)
let k21 : plTerm = (`Atom "norwegian" : plTerm)
let k22 : plTerm = (`Atom "milk" : plTerm)
let k23 : plTerm = (`Atom "yellow" : plTerm)
let k24 : plTerm = (`Atom "kools" : plTerm)
let k25 : plTerm = (`Atom "snails" : plTerm)
let k26 : plTerm = (`Atom "winstons" : plTerm)
let k27 : plTerm = (`Atom "green" : plTerm)
let k28 : plTerm = (`Atom "ivory" : plTerm)
let k29 : plTerm = (`Atom "green" : plTerm)
let k30 : plTerm = (`Atom "ivory" : plTerm)
let k31 : plTerm = (`Atom "ukrainian" : plTerm)
let k32 : plTerm = (`Atom "tea" : plTerm)
let k33 : plTerm = (`Atom "green" : plTerm)
let k34 : plTerm = (`Atom "coffee" : plTerm)
let k35 : plTerm = (`Atom "spanish" : plTerm)
let k36 : plTerm = (`Atom "dog" : plTerm)
let k37 : plTerm = (`Atom "red" : plTerm)
let k38 : plTerm = (`Atom "english" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-member(house(red,english,V76,V77,V78),V1),member(house(V73,spanish,dog,V74,V75),V1),member(house(green,V70,V71,coffee,V72),V1),member(house(V67,ukrainian,V68,tea,V69),V1),right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V64,V65,V66),V1),member(house(V56,V57,snails,V58,winstons),V1),member(house(yellow,V53,V54,V55,kools),V1),V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51],V1=[house(V41,norwegian,V42,V43,V44)|V40],next_to(house(V32,V33,V34,V35,chesterfields),house(V36,V37,fox,V38,V39),V1),next_to(house(V24,V25,V26,V27,kools),house(V28,V29,horse,V30,V31),V1),member(house(V21,V22,V23,orange_juice,lucky_strikes),V1),member(house(V18,japanese,V19,V20,parliaments),V1),next_to(house(V10,norwegian,V11,V12,V13),house(blue,V14,V15,V16,V17),V1),member(house(V6,V7,zebra,V8,V9),V1),member(house(V2,V3,V4,water,V5),V1).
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

(* clause 0:  benchmark(V1,V0):-member(house(red,english,V76,V77,V78),V1),member(house(V73,spanish,dog,V74,V75),V1),member(house(green,V70,V71,coffee,V72),V1),member(house(V67,ukrainian,V68,tea,V69),V1),right_of(house(green,V59,V60,V61,V62),house(ivory,V63,V64,V65,V66),V1),member(house(V56,V57,snails,V58,winstons),V1),member(house(yellow,V53,V54,V55,kools),V1),V1=[V52,V45,house(V46,V47,V48,milk,V49),V50,V51],V1=[house(V41,norwegian,V42,V43,V44)|V40],next_to(house(V32,V33,V34,V35,chesterfields),house(V36,V37,fox,V38,V39),V1),next_to(house(V24,V25,V26,V27,kools),house(V28,V29,horse,V30,V31),V1),member(house(V21,V22,V23,orange_juice,lucky_strikes),V1),member(house(V18,japanese,V19,V20,parliaments),V1),next_to(house(V10,norwegian,V11,V12,V13),house(blue,V14,V15,V16,V17),V1),member(house(V6,V7,zebra,V8,V9),V1),member(house(V2,V3,V4,water,V5),V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v23 = plFreshVar () in let v22 = plFreshVar () in let v21 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v26 = plFreshVar () in let v25 = plFreshVar () in let v24 = plFreshVar () in let v39 = plFreshVar () in let v38 = plFreshVar () in let v37 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v40 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v41 = plFreshVar () in let v51 = plFreshVar () in let v50 = plFreshVar () in let v49 = plFreshVar () in let v48 = plFreshVar () in let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v52 = plFreshVar () in let v55 = plFreshVar () in let v54 = plFreshVar () in let v53 = plFreshVar () in let v58 = plFreshVar () in let v57 = plFreshVar () in let v56 = plFreshVar () in let v66 = plFreshVar () in let v65 = plFreshVar () in let v64 = plFreshVar () in let v63 = plFreshVar () in let v62 = plFreshVar () in let v61 = plFreshVar () in let v60 = plFreshVar () in let v59 = plFreshVar () in let v69 = plFreshVar () in let v68 = plFreshVar () in let v67 = plFreshVar () in let v72 = plFreshVar () in let v71 = plFreshVar () in let v70 = plFreshVar () in let v75 = plFreshVar () in let v74 = plFreshVar () in let v73 = plFreshVar () in let v78 = plFreshVar () in let v77 = plFreshVar () in let v76 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k37; k38; v76; v77; v78 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v73; k35; k36; v74; v75 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k33; v70; v71; k34; v72 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v67; k31; v68; k32; v69 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (((pl_callable "house" [| k29; v59; v60; v61; v62 |]) :> plTerm)) (((pl_callable "house" [| k30; v63; v64; v65; v66 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v56; v57; k25; v58; k26 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k23; v53; v54; v55; k24 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 (Jit.cons v52 (Jit.cons v45 (Jit.cons ((pl_callable "house" [| v46; v47; v48; k22; v49 |]) :> plTerm) (Jit.cons v50 (Jit.cons v51 Jit.dummy))))) (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 (Jit.cons ((pl_callable "house" [| v41; k21; v42; v43; v44 |]) :> plTerm) v40) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v32; v33; v34; v35; k19 |]) :> plTerm)) (((pl_callable "house" [| v36; v37; k20; v38; v39 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v24; v25; v26; v27; k15 |]) :> plTerm)) (((pl_callable "house" [| v28; v29; k16; v30; v31 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v21; v22; v23; k11; k12 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v18; k9; v19; v20; k10 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v10; k7; v11; v12; v13 |]) :> plTerm)) (((pl_callable "house" [| k8; v14; v15; v16; v17 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v6; v7; k4; v8; v9 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v2; v3; v4; k1; v5 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v23 = plFreshVar () in let v22 = plFreshVar () in let v21 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v26 = plFreshVar () in let v25 = plFreshVar () in let v24 = plFreshVar () in let v39 = plFreshVar () in let v38 = plFreshVar () in let v37 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v40 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v41 = plFreshVar () in let v51 = plFreshVar () in let v50 = plFreshVar () in let v49 = plFreshVar () in let v48 = plFreshVar () in let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v52 = plFreshVar () in let v55 = plFreshVar () in let v54 = plFreshVar () in let v53 = plFreshVar () in let v58 = plFreshVar () in let v57 = plFreshVar () in let v56 = plFreshVar () in let v66 = plFreshVar () in let v65 = plFreshVar () in let v64 = plFreshVar () in let v63 = plFreshVar () in let v62 = plFreshVar () in let v61 = plFreshVar () in let v60 = plFreshVar () in let v59 = plFreshVar () in let v69 = plFreshVar () in let v68 = plFreshVar () in let v67 = plFreshVar () in let v72 = plFreshVar () in let v71 = plFreshVar () in let v70 = plFreshVar () in let v75 = plFreshVar () in let v74 = plFreshVar () in let v73 = plFreshVar () in let v78 = plFreshVar () in let v77 = plFreshVar () in let v76 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k37; k38; v76; v77; v78 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v73; k35; k36; v74; v75 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k33; v70; v71; k34; v72 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v67; k31; v68; k32; v69 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (((pl_callable "house" [| k29; v59; v60; v61; v62 |]) :> plTerm)) (((pl_callable "house" [| k30; v63; v64; v65; v66 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v56; v57; k25; v58; k26 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| k23; v53; v54; v55; k24 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 (Jit.cons v52 (Jit.cons v45 (Jit.cons ((pl_callable "house" [| v46; v47; v48; k22; v49 |]) :> plTerm) (Jit.cons v50 (Jit.cons v51 Jit.dummy))))) (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 (Jit.cons ((pl_callable "house" [| v41; k21; v42; v43; v44 |]) :> plTerm) v40) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v32; v33; v34; v35; k19 |]) :> plTerm)) (((pl_callable "house" [| v36; v37; k20; v38; v39 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v24; v25; v26; v27; k15 |]) :> plTerm)) (((pl_callable "house" [| v28; v29; k16; v30; v31 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v21; v22; v23; k11; k12 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v18; k9; v19; v20; k10 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (((pl_callable "house" [| v10; k7; v11; v12; v13 |]) :> plTerm)) (((pl_callable "house" [| k8; v14; v15; v16; v17 |]) :> plTerm)) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v6; v7; k4; v8; v9 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "house" [| v2; v3; v4; k1; v5 |]) :> plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:next_to/3

   %% clause 0:  next_to(V0,V1,[V0,V1|V2]).
   %% clause 1:  next_to(V0,V1,[V1,V0|V2]).
   %% clause 2:  next_to(V0,V1,[V3|V2]):-next_to(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  next_to(V0,V1,[V0,V1|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h39 = head_of_CONS c and t40 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h39) in if s <> 1 then s else (match pl_deref t40 with
  | #is_CONS as c -> let h41 = head_of_CONS c and t42 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h41) in if s <> 1 then s else (rv2 := t42; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 (Jit.cons !rv1 !rv2)))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  next_to(V0,V1,[V1,V0|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h43 = head_of_CONS c and t44 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h43) in if s <> 1 then s else (match pl_deref t44 with
  | #is_CONS as c -> let h45 = head_of_CONS c and t46 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h45) in if s <> 1 then s else (rv2 := t46; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 (Jit.cons !rv0 !rv2)))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v1 (Jit.cons v0 v2)) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 2:  next_to(V0,V1,[V3|V2]):-next_to(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h47 = head_of_CONS c and t48 = tail_of_CONS c in
                     let s = (rv3 := h47; 1) in if s <> 1 then s else (rv2 := t48; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v3 = !rv3 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v3 v2) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data([house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p2_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data([house(V20,V21,V22,V23,V24),house(V0,V1,V2,V3,V4),house(V5,V6,V7,V8,V9),house(V10,V11,V12,V13,V14),house(V15,V16,V17,V18,V19)]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  let rv20 = ref Jit.dummy in let rv21 = ref Jit.dummy in let rv22 = ref Jit.dummy in let rv23 = ref Jit.dummy in let rv24 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in let rv11 = ref Jit.dummy in let rv12 = ref Jit.dummy in let rv13 = ref Jit.dummy in let rv14 = ref Jit.dummy in let rv15 = ref Jit.dummy in let rv16 = ref Jit.dummy in let rv17 = ref Jit.dummy in let rv18 = ref Jit.dummy in let rv19 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h49 = head_of_CONS c and t50 = tail_of_CONS c in
                     let s = (match pl_deref h49 with
  | `CompoundN ("house", xs) when Array.length xs = 5 -> let x51 = xs.(0) in let x52 = xs.(1) in let x53 = xs.(2) in let x54 = xs.(3) in let x55 = xs.(4) in let s = (rv20 := x51; 1) in if s <> 1 then s else let s = (rv21 := x52; 1) in if s <> 1 then s else let s = (rv22 := x53; 1) in if s <> 1 then s else let s = (rv23 := x54; 1) in if s <> 1 then s else let s = (rv24 := x55; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv24 := plFreshVar (); rv23 := plFreshVar (); rv22 := plFreshVar (); rv21 := plFreshVar (); rv20 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| !rv20; !rv21; !rv22; !rv23; !rv24 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "house" 5) in if s <> 1 then s else (match pl_deref t50 with
  | #is_CONS as c -> let h56 = head_of_CONS c and t57 = tail_of_CONS c in
                     let s = (match pl_deref h56 with
  | `CompoundN ("house", xs) when Array.length xs = 5 -> let x58 = xs.(0) in let x59 = xs.(1) in let x60 = xs.(2) in let x61 = xs.(3) in let x62 = xs.(4) in let s = (rv0 := x58; 1) in if s <> 1 then s else let s = (rv1 := x59; 1) in if s <> 1 then s else let s = (rv2 := x60; 1) in if s <> 1 then s else let s = (rv3 := x61; 1) in if s <> 1 then s else let s = (rv4 := x62; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| !rv0; !rv1; !rv2; !rv3; !rv4 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "house" 5) in if s <> 1 then s else (match pl_deref t57 with
  | #is_CONS as c -> let h63 = head_of_CONS c and t64 = tail_of_CONS c in
                     let s = (match pl_deref h63 with
  | `CompoundN ("house", xs) when Array.length xs = 5 -> let x65 = xs.(0) in let x66 = xs.(1) in let x67 = xs.(2) in let x68 = xs.(3) in let x69 = xs.(4) in let s = (rv5 := x65; 1) in if s <> 1 then s else let s = (rv6 := x66; 1) in if s <> 1 then s else let s = (rv7 := x67; 1) in if s <> 1 then s else let s = (rv8 := x68; 1) in if s <> 1 then s else let s = (rv9 := x69; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| !rv5; !rv6; !rv7; !rv8; !rv9 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "house" 5) in if s <> 1 then s else (match pl_deref t64 with
  | #is_CONS as c -> let h70 = head_of_CONS c and t71 = tail_of_CONS c in
                     let s = (match pl_deref h70 with
  | `CompoundN ("house", xs) when Array.length xs = 5 -> let x72 = xs.(0) in let x73 = xs.(1) in let x74 = xs.(2) in let x75 = xs.(3) in let x76 = xs.(4) in let s = (rv10 := x72; 1) in if s <> 1 then s else let s = (rv11 := x73; 1) in if s <> 1 then s else let s = (rv12 := x74; 1) in if s <> 1 then s else let s = (rv13 := x75; 1) in if s <> 1 then s else let s = (rv14 := x76; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| !rv10; !rv11; !rv12; !rv13; !rv14 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "house" 5) in if s <> 1 then s else (match pl_deref t71 with
  | #is_CONS as c -> let h77 = head_of_CONS c and t78 = tail_of_CONS c in
                     let s = (match pl_deref h77 with
  | `CompoundN ("house", xs) when Array.length xs = 5 -> let x79 = xs.(0) in let x80 = xs.(1) in let x81 = xs.(2) in let x82 = xs.(3) in let x83 = xs.(4) in let s = (rv15 := x79; 1) in if s <> 1 then s else let s = (rv16 := x80; 1) in if s <> 1 then s else let s = (rv17 := x81; 1) in if s <> 1 then s else let s = (rv18 := x82; 1) in if s <> 1 then s else let s = (rv19 := x83; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv19 := plFreshVar (); rv18 := plFreshVar (); rv17 := plFreshVar (); rv16 := plFreshVar (); rv15 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "house" [| !rv15; !rv16; !rv17; !rv18; !rv19 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "house" 5) in if s <> 1 then s else (match pl_deref t78 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (rv19 := plFreshVar (); rv18 := plFreshVar (); rv17 := plFreshVar (); rv16 := plFreshVar (); rv15 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| !rv15; !rv16; !rv17; !rv18; !rv19 |]) :> plTerm) Jit.dummy); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv19 := plFreshVar (); rv18 := plFreshVar (); rv17 := plFreshVar (); rv16 := plFreshVar (); rv15 := plFreshVar (); rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| !rv10; !rv11; !rv12; !rv13; !rv14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv15; !rv16; !rv17; !rv18; !rv19 |]) :> plTerm) Jit.dummy)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv19 := plFreshVar (); rv18 := plFreshVar (); rv17 := plFreshVar (); rv16 := plFreshVar (); rv15 := plFreshVar (); rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| !rv5; !rv6; !rv7; !rv8; !rv9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv10; !rv11; !rv12; !rv13; !rv14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv15; !rv16; !rv17; !rv18; !rv19 |]) :> plTerm) Jit.dummy))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv19 := plFreshVar (); rv18 := plFreshVar (); rv17 := plFreshVar (); rv16 := plFreshVar (); rv15 := plFreshVar (); rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| !rv0; !rv1; !rv2; !rv3; !rv4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv5; !rv6; !rv7; !rv8; !rv9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv10; !rv11; !rv12; !rv13; !rv14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv15; !rv16; !rv17; !rv18; !rv19 |]) :> plTerm) Jit.dummy)))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv19 := plFreshVar (); rv18 := plFreshVar (); rv17 := plFreshVar (); rv16 := plFreshVar (); rv15 := plFreshVar (); rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); rv24 := plFreshVar (); rv23 := plFreshVar (); rv22 := plFreshVar (); rv21 := plFreshVar (); rv20 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "house" [| !rv20; !rv21; !rv22; !rv23; !rv24 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv0; !rv1; !rv2; !rv3; !rv4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv5; !rv6; !rv7; !rv8; !rv9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv10; !rv11; !rv12; !rv13; !rv14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| !rv15; !rv16; !rv17; !rv18; !rv19 |]) :> plTerm) Jit.dummy))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v20 = !rv20 in let v21 = !rv21 in let v22 = !rv22 in let v23 = !rv23 in let v24 = !rv24 in let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v10 = !rv10 in let v11 = !rv11 in let v12 = !rv12 in let v13 = !rv13 in let v14 = !rv14 in let v15 = !rv15 in let v16 = !rv16 in let v17 = !rv17 in let v18 = !rv18 in let v19 = !rv19 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  let v20 = plFreshVar () in let v21 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v24 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in let v19 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "house" [| v20; v21; v22; v23; v24 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v0; v1; v2; v3; v4 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v5; v6; v7; v8; v9 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v10; v11; v12; v13; v14 |]) :> plTerm) (Jit.cons ((pl_callable "house" [| v15; v16; v17; v18; v19 |]) :> plTerm) Jit.dummy))))) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:right_of/3

   %% clause 0:  right_of(V0,V1,[V1,V0|V2]).
   %% clause 1:  right_of(V0,V1,[V3|V2]):-right_of(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  right_of(V0,V1,[V1,V0|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h84 = head_of_CONS c and t85 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h84) in if s <> 1 then s else (match pl_deref t85 with
  | #is_CONS as c -> let h86 = head_of_CONS c and t87 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h86) in if s <> 1 then s else (rv2 := t87; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 (Jit.cons !rv0 !rv2)))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v1 (Jit.cons v0 v2)) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  right_of(V0,V1,[V3|V2]):-right_of(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h88 = head_of_CONS c and t89 = tail_of_CONS c in
                     let s = (rv3 := h88; 1) in if s <> 1 then s else (rv2 := t89; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v3 = !rv3 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v3 v2) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

let () = Jit.register "a4037b147e1ab002bef277ac9defbf64" (fun () ->
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "next_to" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install "user" "right_of" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  ())
