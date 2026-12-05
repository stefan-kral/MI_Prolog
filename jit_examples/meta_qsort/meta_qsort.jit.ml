[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let s4 = Jit.find_semidet "user" "nonvar" 1
let s6 = Jit.find_semidet "user" "var" 1
(* fail *)
let k9 : plTerm = (`Atom "fail" : plTerm)
(* fail *)
let k10 : plTerm = (`Atom "fail" : plTerm)
(* fail *)
let k11 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k12 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k13 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k14 : plTerm = (`Atom "true" : plTerm)
(* ! *)
let k15 : plTerm = (`Atom "!" : plTerm)
(* true *)
let k16 : plTerm = (`Atom "true" : plTerm)
(* ! *)
let k17 : plTerm = (`Atom "!" : plTerm)
(* true *)
let k18 : plTerm = (`Atom "true" : plTerm)
let s20 = Jit.find_semidet "user" "number" 1
(* qsort *)
let k21 : plTerm = (`Atom "qsort" : plTerm)
(* [27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,3 ... *)
let k23 : plTerm = (Jit.cons_chain [(plIntTerm 27); (plIntTerm 74); (plIntTerm 17); (plIntTerm 33); (plIntTerm 94); (plIntTerm 18); (plIntTerm 46); (plIntTerm 83); (plIntTerm 65); (plIntTerm 2); (plIntTerm 32); (plIntTerm 53); (plIntTerm 28); (plIntTerm 85); (plIntTerm 99); (plIntTerm 47); (plIntTerm 28); (plIntTerm 82); (plIntTerm 6); (plIntTerm 11); (plIntTerm 55); (plIntTerm 29); (plIntTerm 39); (plIntTerm 81); (plIntTerm 90); (plIntTerm 37); (plIntTerm 10); (plIntTerm 0); (plIntTerm 66); (plIntTerm 51); (plIntTerm 7); (plIntTerm 21); (plIntTerm 85); (plIntTerm 27); (plIntTerm 31); (plIntTerm 63); (plIntTerm 75); (plIntTerm 4); (plIntTerm 95); (plIntTerm 99); (plIntTerm 11); (plIntTerm 28); (plIntTerm 61); (plIntTerm 74); (plIntTerm 18); (plIntTerm 92); (plIntTerm 40); (plIntTerm 53); (plIntTerm 59); (plIntTerm 8)] (`Nil () : plTerm))
(* [27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,3 ... *)
let k25 : plTerm = (Jit.cons_chain [(plIntTerm 27); (plIntTerm 74); (plIntTerm 17); (plIntTerm 33); (plIntTerm 94); (plIntTerm 18); (plIntTerm 46); (plIntTerm 83); (plIntTerm 65); (plIntTerm 2); (plIntTerm 32); (plIntTerm 53); (plIntTerm 28); (plIntTerm 85); (plIntTerm 99); (plIntTerm 47); (plIntTerm 28); (plIntTerm 82); (plIntTerm 6); (plIntTerm 11); (plIntTerm 55); (plIntTerm 29); (plIntTerm 39); (plIntTerm 81); (plIntTerm 90); (plIntTerm 37); (plIntTerm 10); (plIntTerm 0); (plIntTerm 66); (plIntTerm 51); (plIntTerm 7); (plIntTerm 21); (plIntTerm 85); (plIntTerm 27); (plIntTerm 31); (plIntTerm 63); (plIntTerm 75); (plIntTerm 4); (plIntTerm 95); (plIntTerm 99); (plIntTerm 11); (plIntTerm 28); (plIntTerm 61); (plIntTerm 74); (plIntTerm 18); (plIntTerm 92); (plIntTerm 40); (plIntTerm 53); (plIntTerm 59); (plIntTerm 8)] (`Nil () : plTerm))
(* qsort *)
let k26 : plTerm = (`Atom "qsort" : plTerm)
(* [27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,3 ... *)
let k27 : plTerm = (Jit.cons_chain [(plIntTerm 27); (plIntTerm 74); (plIntTerm 17); (plIntTerm 33); (plIntTerm 94); (plIntTerm 18); (plIntTerm 46); (plIntTerm 83); (plIntTerm 65); (plIntTerm 2); (plIntTerm 32); (plIntTerm 53); (plIntTerm 28); (plIntTerm 85); (plIntTerm 99); (plIntTerm 47); (plIntTerm 28); (plIntTerm 82); (plIntTerm 6); (plIntTerm 11); (plIntTerm 55); (plIntTerm 29); (plIntTerm 39); (plIntTerm 81); (plIntTerm 90); (plIntTerm 37); (plIntTerm 10); (plIntTerm 0); (plIntTerm 66); (plIntTerm 51); (plIntTerm 7); (plIntTerm 21); (plIntTerm 85); (plIntTerm 27); (plIntTerm 31); (plIntTerm 63); (plIntTerm 75); (plIntTerm 4); (plIntTerm 95); (plIntTerm 99); (plIntTerm 11); (plIntTerm 28); (plIntTerm 61); (plIntTerm 74); (plIntTerm 18); (plIntTerm 92); (plIntTerm 40); (plIntTerm 53); (plIntTerm 59); (plIntTerm 8)] (`Nil () : plTerm))
(* true *)
let k44 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k45 : plTerm = (`Atom "true" : plTerm)
(* ! *)
let k54 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k60 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k61 : plTerm = (`Atom "!" : plTerm)
(* ! *)
let k62 : plTerm = (`Atom "!" : plTerm)
(* true *)
let k73 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k74 : plTerm = (`Atom "true" : plTerm)
(* qsort *)
let k75 : plTerm = (`Atom "qsort" : plTerm)
(* qsort *)
let k76 : plTerm = (`Atom "qsort" : plTerm)
(* true *)
let k77 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k78 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k79 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k80 : plTerm = (`Atom "true" : plTerm)
let r81 = Jit.find_ref "user" "=<" 2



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
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "qsort" -> p2_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("partition", 4) -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt) | ("qsort", 3) -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  define(qsort,qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: qsort *)
  match Jit.match_atomic a0 k21 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[]) *)
  let st, v0 = match pl_deref a1 with
    | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
        (let x22 = xs.(0) in let v0 = xs.(1) in let x24 = xs.(2) in
        match Jit.match_ground x22 k23 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x24 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| k25; v0; Jit.nil |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k26 (fun alt -> Jit.unify a1 ((pl_callable "qsort" [| k27; v0; Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  define(qsort([V3|V6],V1,V5),(partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: qsort([V3|V6],V1,V5) *)
  let st, v3, v6, v1, v5 = match pl_deref a0 with
    | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
        (let x28 = xs.(0) in let v1 = xs.(1) in let v5 = xs.(2) in
        let st, v3, v6 = match pl_deref x28 with
          | #is_CONS as c ->
              let v3 = head_of_CONS c and v6 = tail_of_CONS c in
              (Ok, v3, v6)
          | `V _ as v ->
              let v3 = plFreshVar () and v6 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v6); (Ok, v3, v6)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v6, v1, v5))
    | `V _ as v ->
        let v3 = plFreshVar () and v6 = plFreshVar () and v1 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| (Jit.cons v3 v6); v1; v5 |]) :> plTerm); (Ok, v3, v6, v1, v5)
    | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]) *)
  let st, v0, v4, v2 = match pl_deref a1 with
    | `Compound2 (",", x29, x32) ->
        (let st, v0, v4 = match pl_deref x29 with
          | `CompoundN ("partition", xs) when Array.length xs = 4 ->
              (let x30 = xs.(0) in let x31 = xs.(1) in let v0 = xs.(2) in let v4 = xs.(3) in
              match Jit.unify_sync v6 x30 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              match Jit.unify_sync v3 x31 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v0, v4))
          | `V _ as v ->
              let v0 = plFreshVar () and v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm), v0, v4)
          | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x32 with
          | `Compound2 (",", x33, x36) ->
              (let st, v2 = match pl_deref x33 with
                | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
                    (let x34 = xs.(0) in let v2 = xs.(1) in let x35 = xs.(2) in
                    match Jit.unify_sync v4 x34 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    match Jit.unify_sync v5 x35 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v2))
                | `V _ as v ->
                    let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm), v2)
                | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              let st = match pl_deref x36 with
                | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
                    (let x37 = xs.(0) in let x38 = xs.(1) in let x39 = xs.(2) in
                    match Jit.unify_sync v0 x37 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x38 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x39 with
                      | #is_CONS as c ->
                          (let h40 = head_of_CONS c and t41 = tail_of_CONS c in
                          match Jit.unify_sync v3 h40 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v2 t41 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
                      | `AV _ | `Mut _ -> Slow
                      | _ -> Fail in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "qsort" 3 in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v4, v2))
    | `V _ as v ->
        let v0 = plFreshVar () and v4 = plFreshVar () and v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v0, v4, v2)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  p2_c1_body v3 v6 v1 v5 v0 v4 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v6 = plFreshVar () in let v1 = plFreshVar () in let v5 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "qsort" [| (Jit.cons v3 v6); v1; v5 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "," [| ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v3 v6 v1 v5 v0 v4 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v3 v6 v1 v5 v0 v4 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  define(qsort([],V0,V0),true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: qsort([],V0,V0) *)
  let st, v0 = match pl_deref a0 with
    | `CompoundN ("qsort", xs) when Array.length xs = 3 ->
        (let x42 = xs.(0) in let v0 = xs.(1) in let x43 = xs.(2) in
        match Jit.match_atomic x42 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.unify_sync v0 x43 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| Jit.nil; v0; v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "qsort" 3, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: true *)
  match Jit.match_atomic a1 k44 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  p2_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "qsort" [| Jit.nil; v0; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k45 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  define(partition([V4|V0],V1,[V4|V2],V3),(V4=<V1,!,partition(V0,V1,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: partition([V4|V0],V1,[V4|V2],V3) *)
  let st, v4, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x46 = xs.(0) in let v1 = xs.(1) in let x47 = xs.(2) in let v3 = xs.(3) in
        let st, v4, v0 = match pl_deref x46 with
          | #is_CONS as c ->
              let v4 = head_of_CONS c and v0 = tail_of_CONS c in
              (Ok, v4, v0)
          | `V _ as v ->
              let v4 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v0); (Ok, v4, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x47 with
          | #is_CONS as c ->
              (let h48 = head_of_CONS c and v2 = tail_of_CONS c in
              match Jit.unify_sync v4 h48 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 v2), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v0, v1, v2, v3))
    | `V _ as v ->
        let v4 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| (Jit.cons v4 v0); v1; (Jit.cons v4 v2); v3 |]) :> plTerm); (Ok, v4, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V4=<V1,!,partition(V0,V1,V2,V3) *)
  let st = match pl_deref a1 with
    | `Compound2 (",", x49, x52) ->
        (let st = match pl_deref x49 with
          | `Compound2 ("=<", x50, x51) ->
              (match Jit.unify_sync v4 x50 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x51 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| v4; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=<" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x52 with
          | `Compound2 (",", x53, x55) ->
              (match Jit.match_atomic x53 k54 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x55 with
                | `CompoundN ("partition", xs) when Array.length xs = 4 ->
                    (let x56 = xs.(0) in let x57 = xs.(1) in let x58 = xs.(2) in let x59 = xs.(3) in
                    match Jit.unify_sync v0 x56 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x57 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x58 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x59 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "partition" 4 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| k60; ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=<" [| v4; v1 |]) :> plTerm); ((pl_callable "," [| k61; ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "," 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  p2_c3_body v4 v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "partition" [| (Jit.cons v4 v0); v1; (Jit.cons v4 v2); v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "," [| ((pl_callable "=<" [| v4; v1 |]) :> plTerm); ((pl_callable "," [| k62; ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c3_body v4 v0 v1 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body v4 v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  define(partition([V4|V0],V1,V2,[V4|V3]),partition(V0,V1,V2,V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: partition([V4|V0],V1,V2,[V4|V3]) *)
  let st, v4, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x63 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let x64 = xs.(3) in
        let st, v4, v0 = match pl_deref x63 with
          | #is_CONS as c ->
              let v4 = head_of_CONS c and v0 = tail_of_CONS c in
              (Ok, v4, v0)
          | `V _ as v ->
              let v4 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v0); (Ok, v4, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v3 = match pl_deref x64 with
          | #is_CONS as c ->
              (let h65 = head_of_CONS c and v3 = tail_of_CONS c in
              match Jit.unify_sync v4 h65 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 v3), v3)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v0, v1, v2, v3))
    | `V _ as v ->
        let v4 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| (Jit.cons v4 v0); v1; v2; (Jit.cons v4 v3) |]) :> plTerm); (Ok, v4, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: partition(V0,V1,V2,V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x66 = xs.(0) in let x67 = xs.(1) in let x68 = xs.(2) in let x69 = xs.(3) in
        match Jit.unify_sync v0 x66 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x67 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x68 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x69 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "partition" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  p2_c4_body v4 v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "partition" [| (Jit.cons v4 v0); v1; v2; (Jit.cons v4 v3) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c4_body v4 v0 v1 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c4_body v4 v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  define(partition([],V0,[],[]),true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: partition([],V0,[],[]) *)
  let st, v0 = match pl_deref a0 with
    | `CompoundN ("partition", xs) when Array.length xs = 4 ->
        (let x70 = xs.(0) in let v0 = xs.(1) in let x71 = xs.(2) in let x72 = xs.(3) in
        match Jit.match_atomic x70 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x71 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match Jit.match_atomic x72 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| Jit.nil; v0; Jit.nil; Jit.nil |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "partition" 4, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: true *)
  match Jit.match_atomic a1 k73 with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  p2_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "partition" [| Jit.nil; v0; Jit.nil; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a1 k74 (fun alt -> flush_wakeups (fun alt -> p2_c5_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c5_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:is_built_in/1

   %% clause 0:  is_built_in(true).
   %% clause 1:  is_built_in(V1=<V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p4_c0 a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=<", 2) -> p4_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_built_in(true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: true *)
  match Jit.match_atomic a0 k77 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 ctx cc alt | Ok ->
  p4_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k78 (fun alt -> flush_wakeups (fun alt -> p4_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  is_built_in(V1=<V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: V1=<V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=<", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=<" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=<" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 ctx cc alt | Ok ->
  p4_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=<" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v1 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:interpret_built_in/1

   %% clause 0:  interpret_built_in(true).
   %% clause 1:  interpret_built_in(V1=<V0):-V1=<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p6_c0 a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=<", 2) -> p6_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  interpret_built_in(true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: true *)
  match Jit.match_atomic a0 k79 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 ctx cc alt | Ok ->
  p6_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k80 (fun alt -> flush_wakeups (fun alt -> p6_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  interpret_built_in(V1=<V0):-V1=<V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: V1=<V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=<", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=<" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=<" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 ctx cc alt | Ok ->
  p6_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=<" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then cc alt else plFail alt
 | None -> !r81 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)


(* ==========================================================================
   user:interpret/1

   %% clause 0:  interpret(V0):-interpret(V0,V1),(nonvar(V1)->interpret(V1);true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 ctx cc alt

(* clause 0:  interpret(V0):-interpret(V0,V1),(nonvar(V1)->interpret(V1);true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> cc alt) alt1 in (let kk3 = (fun _ -> scc_prune alt1; let alt = alt1 in (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if s4 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt) else plFail alt)))) alt) alt else plFail alt)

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
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "!" -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | ("->", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | (";", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | ("\\+", 1) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt))
  | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)

(* clause 0:  interpret(V1,V0):-var(V1),!,fail. *)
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
  (let kk5 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) in (if s6 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))

(* clause 1:  interpret((V2,V1),V0):-!,interpret(V2,V3),(nonvar(V3)->V0=(V3,V1);interpret(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2,V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 (",", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt7 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt7 in (let kk8 = (fun _ -> scc_prune alt7; let alt = alt7 in (if pl_unify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) ctx alt then cc alt else plFail alt)) in (if s4 [| v3 |] ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt7 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt7 in (let kk8 = (fun _ -> scc_prune alt7; let alt = alt7 in (if pl_unify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) ctx alt then cc alt else plFail alt)) in (if s4 [| v3 |] ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt)))) alt) alt else plFail alt)), cp)))

(* clause 2:  interpret((V2;V1),V0):-!,interpret_disjunction(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2;V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 (";", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c2_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c2_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 3:  interpret((V2->V1),V0):-!,interpret_disjunction((V2->V1),fail,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2->V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("->", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c3_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "->" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c3_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) (k10) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) (k10) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 4:  interpret(\+V1,V0):-!,interpret_disjunction((V1->fail),true,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: \+V1 *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("\\+", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "\\+" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "\\+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\+" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; k13 |]) :> plTerm)) (k14) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; k13 |]) :> plTerm)) (k14) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 5:  interpret(!,true):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ! *)
  match Jit.match_atomic a0 k15 with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: true *)
  match Jit.match_atomic a1 k16 with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 ctx cc alt | Ok ->
  p1_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k17 (fun alt -> Jit.unify a1 k18 (fun alt -> flush_wakeups (fun alt -> p1_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  interpret(V1,V0):-number(V1),!,fail. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c6_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body v1 v0 (ctx:pl_context) cc alt =
  (let kk19 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) in (if s20 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk19 alt | _ -> flush_wakeups kk19 alt) else plFail alt))

(* clause 7:  interpret(V1,V0):-is_built_in(V1),!,interpret_built_in(V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c7_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c7_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 8:  interpret(V1,V0):-define(V1,V2),interpret(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c8_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c8_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c8_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("->", 2) -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt))
  | _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  interpret_disjunction((V1->V0),V2,V3):-interpret(V1,V4),!,(nonvar(V4)->V3=(V4->V0);interpret(V0,V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1->V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("->", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p7_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "->" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let alt82 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt82 in (let kk83 = (fun _ -> scc_prune alt82; let alt = alt82 in (if pl_unify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) ctx alt then cc alt else plFail alt)) in (if s4 [| v4 |] ctx alt then (match !pending_wakeups with [] -> kk83 alt | _ -> flush_wakeups kk83 alt) else plFail alt)))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let alt82 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt82 in (let kk83 = (fun _ -> scc_prune alt82; let alt = alt82 in (if pl_unify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) ctx alt then cc alt else plFail alt)) in (if s4 [| v4 |] ctx alt then (match !pending_wakeups with [] -> kk83 alt | _ -> flush_wakeups kk83 alt) else plFail alt)))), cp)))) alt) alt else plFail alt)

(* clause 1:  interpret_disjunction((V1->V0),V2,V3):-!,interpret(V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1->V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("->", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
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
  Jit.unify a0 ((pl_callable "->" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 2:  interpret_disjunction(V0,V1,V2):-interpret(V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p7_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p7_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  interpret_disjunction(V0,V1,V2):-interpret(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p7_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p7_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-interpret(qsort).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-interpret(qsort). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k76) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "159930288acdd55d3622460c4fa68675" (fun () ->
  let batch = "159930288acdd55d3622460c4fa68675" in
  Jit.install batch "user" "interpret" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "interpret" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "define" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "is_built_in" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "interpret_built_in" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "interpret_disjunction" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  ())
