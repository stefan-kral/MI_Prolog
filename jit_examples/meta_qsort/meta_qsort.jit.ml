[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
(* [27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,3 ... *)
let k5 : plTerm = (`List ((`Int (Z.of_int (27)) : plTerm), [(`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (8)) : plTerm)]) : plTerm)



(* ==========================================================================
   user:define/2

   %% clause 0:  define(qsort,qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[])).
   %% clause 1:  define(qsort([V3|V6],V1,V5),(partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]))).
   %% clause 2:  define(qsort([],V0,V0),true).
   %% clause 3:  define(partition([V4|V0],V1,[V4|V2],V3),(V4=<V1,!,partition(V0,V1,V2,V3))).
   %% clause 4:  define(partition([V4|V0],V1,V2,[V4|V3]),partition(V0,V1,V2,V3)).
   %% clause 5:  define(partition([],V0,[],[]),true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt) in Jit.bind_plain v (`Atom "qsort" : plTerm); p2_c0_k a0 a1 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "qsort" -> p2_c0_k a0 a1 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("partition", 4) -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt) | ("qsort", 3) -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  define(qsort,qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 1: qsort *)
  let[@local] ok6 () =
  (* arg 2: qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[]) *)
  let st, v0 = ((* jit: qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28 ... => unify_sync -- head subterm of more than 40 nodes (jit_big_head) *)
      let v0 = plFreshVar () in (Jit.unify_sync a1 ((pl_callable "qsort" [| k5; v0; Jit.nil |]) :> plTerm), v0)) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "qsort" || Stdlib.String.equal a "qsort" then ok6 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "qsort" : plTerm); ok6 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: qsort *)
and p2_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 2: qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[]) *)
  let st, v0 = ((* jit: qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28 ... => unify_sync -- head subterm of more than 40 nodes (jit_big_head) *)
      let v0 = plFreshVar () in (Jit.unify_sync a1 ((pl_callable "qsort" [| k5; v0; Jit.nil |]) :> plTerm), v0)) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "qsort" : plTerm) (fun alt -> Jit.unify a1 ((pl_callable "qsort" [| k5; v0; Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  define(qsort([V3|V6],V1,V5),(partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 ctx cc alt in
  (* arg 1: qsort([V3|V6],V1,V5) *)
  let st, v3, v6, v1, v5 = match pl_deref a0 with
    | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
        (let x7 = xs.(0) in let v1 = xs.(1) in let v5 = xs.(2) in
        let st, v3, v6 = match pl_deref x7 with
          | #is_CONS as c ->
              let v3 = head_of_CONS c and v6 = tail_of_CONS c in
              (Ok, v3, v6)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v6); (Ok, v3, v6)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v3, v6, v1, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| (Jit.cons v3 v6); v1; v5 |]) :> plTerm); (Ok, v3, v6, v1, v5)
    | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]) *)
  let st, v0, v4, v2 = match pl_deref a1 with
    | `Compound2 (",", x8, x11) ->
        (let st, v0, v4 = match pl_deref x8 with
          | `CompoundN ("partition", xs) when Array.length xs = 4 ->
              (let x9 = xs.(0) in let x10 = xs.(1) in let v0 = xs.(2) in let v4 = xs.(3) in
              match Jit.unify_sync v6 x9 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              ((Jit.unify_sync v3 x10), v0, v4))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm), v0, v4)
          | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x11 with
          | `Compound2 (",", x12, x15) ->
              (let st, v2 = match pl_deref x12 with
                | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
                    (let x13 = xs.(0) in let v2 = xs.(1) in let x14 = xs.(2) in
                    match Jit.unify_sync v4 x13 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    ((Jit.unify_sync v5 x14), v2))
                | `V _ as v ->
                    let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm), v2)
                | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              ((match pl_deref x15 with
                | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
                    (let x16 = xs.(0) in let x17 = xs.(1) in let x18 = xs.(2) in
                    match Jit.unify_sync v0 x16 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x17 with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x18 with
                      | #is_CONS as c ->
                          (let h19 = head_of_CONS c and t20 = tail_of_CONS c in
                          match Jit.unify_sync v3 h19 with (Fail | Slow) as st -> st | Ok ->
                          Jit.unify_sync v2 t20)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
                      | `AV _ | `Mut _ -> Slow
                      | _ -> Fail)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "qsort" 3), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
        (st, v0, v4, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v0, v4, v2)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v3 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) and v2 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 ((pl_callable "qsort" [| (Jit.cons v3 v6); v1; v5 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "," [| ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  define(qsort([],V0,V0),true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 a1 ctx cc alt in
  (* arg 1: qsort([],V0,V0) *)
  let st, v0 = match pl_deref a0 with
    | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
        (let x21 = xs.(0) in let v0 = xs.(1) in let x22 = xs.(2) in
        match Jit.match_nil x21 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((Jit.unify_sync v0 x22), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| Jit.nil; v0; v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: true *)
  (match pl_deref a1 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "qsort" [| Jit.nil; v0; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "true" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  define(partition([V4|V0],V1,[V4|V2],V3),(V4=<V1,!,partition(V0,V1,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c3_slow a0 a1 ctx cc alt in
  (* arg 1: partition([V4|V0],V1,[V4|V2],V3) *)
  let st, v4, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x23 = xs.(0) in let v1 = xs.(1) in let x24 = xs.(2) in let v3 = xs.(3) in
        let st, v4, v0 = match pl_deref x23 with
          | #is_CONS as c ->
              let v4 = head_of_CONS c and v0 = tail_of_CONS c in
              (Ok, v4, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v0); (Ok, v4, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x24 with
          | #is_CONS as c ->
              (let h25 = head_of_CONS c and v2 = tail_of_CONS c in
              ((Jit.unify_sync v4 h25), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v4, v0, v1, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| (Jit.cons v4 v0); v1; (Jit.cons v4 v2); v3 |]) :> plTerm); (Ok, v4, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V4=<V1,!,partition(V0,V1,V2,V3) *)
  let st = match pl_deref a1 with
    | `Compound2 (",", x26, x29) ->
        (let st = match pl_deref x26 with
          | `Compound2 ("=<", x27, x28) ->
              (match Jit.unify_sync v4 x27 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x28)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| v4; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=<" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x29 with
          | `Compound2 (",", x30, x31) ->
              (match Jit.match_atom x30 (`Atom "!" : plTerm) "!" with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x31 with
                | `CompoundN ("partition", xs) when Array.length xs = 4 ->
                    (let x32 = xs.(0) in let x33 = xs.(1) in let x34 = xs.(2) in let x35 = xs.(3) in
                    match Jit.unify_sync v0 x32 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x33 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x34 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v3 x35)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "partition" 4)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| (`Atom "!" : plTerm); ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=<" [| v4; v1 |]) :> plTerm); ((pl_callable "," [| (`Atom "!" : plTerm); ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "," 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "partition" [| (Jit.cons v4 v0); v1; (Jit.cons v4 v2); v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "," [| ((pl_callable "=<" [| v4; v1 |]) :> plTerm); ((pl_callable "," [| (`Atom "!" : plTerm); ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  define(partition([V4|V0],V1,V2,[V4|V3]),partition(V0,V1,V2,V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c4_slow a0 a1 ctx cc alt in
  (* arg 1: partition([V4|V0],V1,V2,[V4|V3]) *)
  let st, v4, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x36 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let x37 = xs.(3) in
        let st, v4, v0 = match pl_deref x36 with
          | #is_CONS as c ->
              let v4 = head_of_CONS c and v0 = tail_of_CONS c in
              (Ok, v4, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v0); (Ok, v4, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v3 = match pl_deref x37 with
          | #is_CONS as c ->
              (let h38 = head_of_CONS c and v3 = tail_of_CONS c in
              ((Jit.unify_sync v4 h38), v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 v3), v3)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        (st, v4, v0, v1, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| (Jit.cons v4 v0); v1; v2; (Jit.cons v4 v3) |]) :> plTerm); (Ok, v4, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: partition(V0,V1,V2,V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x39 = xs.(0) in let x40 = xs.(1) in let x41 = xs.(2) in let x42 = xs.(3) in
        match Jit.unify_sync v0 x39 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x40 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x41 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v3 x42)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "partition" 4 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "partition" [| (Jit.cons v4 v0); v1; v2; (Jit.cons v4 v3) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  define(partition([],V0,[],[]),true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c5_slow a0 a1 ctx cc alt in
  (* arg 1: partition([],V0,[],[]) *)
  let st, v0 = match pl_deref a0 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x43 = xs.(0) in let v0 = xs.(1) in let x44 = xs.(2) in let x45 = xs.(3) in
        match Jit.match_nil x43 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_nil x44 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((Jit.match_nil x45), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| Jit.nil; v0; Jit.nil; Jit.nil |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: true *)
  (match pl_deref a1 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "partition" [| Jit.nil; v0; Jit.nil; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "true" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:is_built_in/1

   %% clause 0:  is_built_in(true).
   %% clause 1:  is_built_in(V1=<V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p4_c1 a0 ctx cc alt) alt) in Jit.bind_plain v (`Atom "true" : plTerm); p4_c0_k a0 ctx cc alt)
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p4_c0_k a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=<", 2) -> p4_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_built_in(true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 ctx cc alt in
  (* arg 1: true *)
  (match pl_deref a0 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: true *)
and p4_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "true" : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 1:  is_built_in(V1=<V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 ctx cc alt in
  (* arg 1: V1=<V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=<", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "=<" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=<" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "=<" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:interpret_built_in/1

   %% clause 0:  interpret_built_in(true).
   %% clause 1:  interpret_built_in(V1=<V0):-V1=<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt) in Jit.bind_plain v (`Atom "true" : plTerm); p6_c0_k a0 ctx cc alt)
  | #is_var -> p6_c0 a0 ctx cc (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p6_c0_k a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=<", 2) -> p6_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  interpret_built_in(true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 ctx cc alt in
  (* arg 1: true *)
  (match pl_deref a0 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: true *)
and p6_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "true" : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 1:  interpret_built_in(V1=<V0):-V1=<V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 ctx cc alt in
  (* arg 1: V1=<V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=<", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "=<" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=<" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "=<" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V1=<V0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:interpret/1

   %% clause 0:  interpret(V0):-interpret(V0,V1),(nonvar(V1)->interpret(V1);true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 ctx cc alt

(* clause 0:  interpret(V0):-interpret(V0,V1),(nonvar(V1)->interpret(V1);true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: interpret(V0,V1) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> cc alt) alt1 in (* jit: nonvar(V1) => inline_test *)
      (if pl_is_nonvar (v1) then (fun _ -> scc_prune alt1; let alt = alt1 in (* jit: interpret(V1) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else plFail alt))) alt) alt else plFail alt)

(* ==========================================================================
   user:interpret/2

   %% clause 0:  interpret(V1,V0):-var(V1),!,fail.
   %% clause 1:  interpret((V2,V1),V0):-!,interpret(V2,V3),(nonvar(V3)->V0=(V3,V1);interpret(V1,V0)).
   %% clause 2:  interpret((V2;V1),V0):-!,interpret_disjunction(V2,V1,V0).
   %% clause 3:  interpret((V2->V1),V0):-!,interpret_disjunction((V2->V1),fail,V0).
   %% clause 4:  interpret(\+V1,V0):-!,interpret_disjunction((V1->fail),true,V0).
   %% clause 5:  interpret(!,true):-!.
   %% clause 6:  interpret(V1,V0):-number(V1),!,fail.
   %% clause 7:  interpret(V1,V0):-is_built_in(V1),!,interpret_built_in(V1).
   %% clause 8:  interpret(V1,V0):-define(V1,V2),interpret(V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt) in Jit.bind_plain v (`Atom "!" : plTerm); p1_c5_k a0 a1 ctx cc alt)) alt)) alt)) alt)) alt)) alt)
  | #is_var -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "!" -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5_k a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | ("->", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | (";", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | ("\\+", 1) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt))
  | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)

(* clause 0:  interpret(V1,V0):-var(V1),!,fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: var(V1) => inline_test *)
      (if pl_is_var (v1) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) alt else plFail alt)

(* clause 1:  interpret((V2,V1),V0):-!,interpret(V2,V3),(nonvar(V3)->V0=(V3,V1);interpret(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V2,V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 (",", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "," [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: interpret(V2,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt3 = alt in let alt = plPushAlt (fun alt -> (* jit: interpret(V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt3 in (* jit: nonvar(V3) => inline_test *)
      (if pl_is_nonvar (v3) then (fun _ -> scc_prune alt3; let alt = alt3 in (* jit: V0=(V3,V1) => inline_unify *)
      (if pl_unify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) ctx alt then cc alt else plFail alt)) alt else plFail alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: interpret(V2,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt3 = alt in let alt = plPushAlt (fun alt -> (* jit: interpret(V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt3 in (* jit: nonvar(V3) => inline_test *)
      (if pl_is_nonvar (v3) then (fun _ -> scc_prune alt3; let alt = alt3 in (* jit: V0=(V3,V1) => inline_unify *)
      (if pl_unify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) ctx alt then cc alt else plFail alt)) alt else plFail alt))) alt) alt else plFail alt)), cp)))

(* clause 2:  interpret((V2;V1),V0):-!,interpret_disjunction(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c2_slow a0 a1 ctx cc alt in
  (* arg 1: V2;V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 (";", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c2_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: interpret_disjunction(V2,V1,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: interpret_disjunction(V2,V1,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 3:  interpret((V2->V1),V0):-!,interpret_disjunction((V2->V1),fail,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c3_slow a0 a1 ctx cc alt in
  (* arg 1: V2->V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("->", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c3_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "->" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c3_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: interpret_disjunction((V2->V1),fail,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) ((`Atom "fail" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: interpret_disjunction((V2->V1),fail,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) ((`Atom "fail" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 4:  interpret(\+V1,V0):-!,interpret_disjunction((V1->fail),true,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c4_slow a0 a1 ctx cc alt in
  (* arg 1: \+V1 *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("\\+", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "\\+" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "\\+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "\\+" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: interpret_disjunction((V1->fail),true,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; (`Atom "fail" : plTerm) |]) :> plTerm)) ((`Atom "true" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: interpret_disjunction((V1->fail),true,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; (`Atom "fail" : plTerm) |]) :> plTerm)) ((`Atom "true" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 5:  interpret(!,true):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c5_slow a0 a1 ctx cc alt in
  (* arg 1: ! *)
  let[@local] ok4 () =
  (* arg 2: true *)
  (match pl_deref a1 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then p1_c5_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); p1_c5_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "!" || Stdlib.String.equal a "!" then ok4 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "!" : plTerm); ok4 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ! *)
and p1_c5_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c5_slow a0 a1 ctx cc alt in
  (* arg 2: true *)
  (match pl_deref a1 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then p1_c5_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); p1_c5_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "!" : plTerm) (fun alt -> Jit.unify a1 (`Atom "true" : plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  interpret(V1,V0):-number(V1),!,fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c6_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: number(V1) => inline_test *)
      (if pl_is_number (v1) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) alt else plFail alt)

(* clause 7:  interpret(V1,V0):-is_built_in(V1),!,interpret_built_in(V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c7 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c7_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c7_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: is_built_in(V1) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: interpret_built_in(V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: interpret_built_in(V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 8:  interpret(V1,V0):-define(V1,V2),interpret(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c8 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c8_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c8_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c8_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: define(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: interpret(V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:interpret_disjunction/3

   %% clause 0:  interpret_disjunction((V1->V0),V2,V3):-interpret(V1,V4),!,(nonvar(V4)->V3=(V4->V0);interpret(V0,V3)).
   %% clause 1:  interpret_disjunction((V1->V0),V2,V3):-!,interpret(V2,V3).
   %% clause 2:  interpret_disjunction(V0,V1,V2):-interpret(V0,V2).
   %% clause 3:  interpret_disjunction(V0,V1,V2):-interpret(V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("->", 2) -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt))
  | _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  interpret_disjunction((V1->V0),V2,V3):-interpret(V1,V4),!,(nonvar(V4)->V3=(V4->V0);interpret(V0,V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1->V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("->", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "->" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: interpret(V1,V4) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let alt46 = alt in let alt = plPushAlt (fun alt -> (* jit: interpret(V0,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt46 in (* jit: nonvar(V4) => inline_test *)
      (if pl_is_nonvar (v4) then (fun _ -> scc_prune alt46; let alt = alt46 in (* jit: V3=(V4->V0) => inline_unify *)
      (if pl_unify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) ctx alt then cc alt else plFail alt)) alt else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let alt46 = alt in let alt = plPushAlt (fun alt -> (* jit: interpret(V0,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt46 in (* jit: nonvar(V4) => inline_test *)
      (if pl_is_nonvar (v4) then (fun _ -> scc_prune alt46; let alt = alt46 in (* jit: V3=(V4->V0) => inline_unify *)
      (if pl_unify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) ctx alt then cc alt else plFail alt)) alt else plFail alt))), cp)))) alt) alt else plFail alt)

(* clause 1:  interpret_disjunction((V1->V0),V2,V3):-!,interpret(V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1->V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("->", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "->" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: interpret(V2,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: interpret(V2,V3) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 2:  interpret_disjunction(V0,V1,V2):-interpret(V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p7_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p7_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: interpret(V0,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  interpret_disjunction(V0,V1,V2):-interpret(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p7_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p7_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: interpret(V1,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-interpret(qsort).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-interpret(qsort). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: interpret(qsort) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 ((`Atom "qsort" : plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "df120cf8c4b51303b1a54a319f53ea50" (fun () ->
  let batch = "df120cf8c4b51303b1a54a319f53ea50" in
  Jit.install batch "user" "interpret" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "interpret" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "define" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "is_built_in" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "interpret_built_in" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "interpret_disjunction" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  ())
