[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let o3 = Jit.op2 "-"
(* cons(zero,[]) *)
let k415 : plTerm = (`Compound2 ("cons", (`Atom "zero" : plTerm), (`Nil () : plTerm)) : plTerm)
(* add1(zero) *)
let k504 : plTerm = (`Compound1 ("add1", (`Atom "zero" : plTerm)) : plTerm)
(* lessp(remainder(a,b),boyer_member(a,length(b))) *)
let k565 : plTerm = (`Compound2 ("lessp", (`Compound2 ("remainder", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("boyer_member", (`Atom "a" : plTerm), (`Compound1 ("length", (`Atom "b" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* equal(plus(a,b),boyer_difference(x,y)) *)
let k566 : plTerm = (`Compound2 ("equal", (`Compound2 ("plus", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("boyer_difference", (`Atom "x" : plTerm), (`Atom "y" : plTerm)) : plTerm)) : plTerm)
(* f(reverse(append(append(a,b),[]))) *)
let k568 : plTerm = (`Compound1 ("f", (`Compound1 ("reverse", (`Compound2 ("append", (`Compound2 ("append", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* f(times(times(a,b),plus(c,d))) *)
let k570 : plTerm = (`Compound1 ("f", (`Compound2 ("times", (`Compound2 ("times", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("plus", (`Atom "c" : plTerm), (`Atom "d" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* f(plus(plus(a,b),plus(c,zero))) *)
let k572 : plTerm = (`Compound1 ("f", (`Compound2 ("plus", (`Compound2 ("plus", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("plus", (`Atom "c" : plTerm), (`Atom "zero" : plTerm)) : plTerm)) : plTerm)) : plTerm)



(* ==========================================================================
   user:lessp/3

   %% clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!.
   %% clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!.
   %% clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!.
   %% clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!.
   %% clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!.
   %% clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!.
   %% clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("length", 1) -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt) | ("plus", 2) -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("quotient", 2) -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt)) alt) | ("times", 2) -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | _ -> p1_c5 a0 a1 a2 ctx cc alt)
  | _ -> p1_c5 a0 a1 a2 ctx cc alt

(* clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: not(zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x4) ->
        (match pl_deref x4 with
          | `Compound1 ("zerop", x5) ->
              (Jit.unify_sync v0 x5)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: quotient(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("quotient", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x6, x9) ->
        (let st = match pl_deref x6 with
          | `Compound1 ("not", x7) ->
              (match pl_deref x7 with
                | `Compound1 ("zerop", x8) ->
                    (Jit.unify_sync v1 x8)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x9 with
          | `Compound2 ("or", x10, x12) ->
              (let st = match pl_deref x10 with
                | `Compound1 ("zerop", x11) ->
                    (Jit.unify_sync v0 x11)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x12 with
                | `Compound1 ("not", x13) ->
                    (match pl_deref x13 with
                      | `Compound2 ("equal", x14, x15) ->
                          (match Jit.unify_sync v0 x14 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x15 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x16, x19) ->
        (let st = match pl_deref x16 with
          | `Compound1 ("not", x17) ->
              (match pl_deref x17 with
                | `Compound1 ("zerop", x18) ->
                    (Jit.unify_sync v0 x18)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x19 with
          | `Compound2 ("and", x20, x23) ->
              (let st = match pl_deref x20 with
                | `Compound1 ("not", x21) ->
                    (match pl_deref x21 with
                      | `Compound1 ("zerop", x22) ->
                          (Jit.unify_sync v1 x22)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x23 with
                | `Compound1 ("not", x24) ->
                    (match pl_deref x24 with
                      | `Compound2 ("lessp", x25, x26) ->
                          (match Jit.unify_sync v1 x25 with (Fail | Slow) as st -> st | Ok ->
                          Jit.unify_sync v0 x26)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x27, v2) ->
        (((Jit.unify_sync v1 x27), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: lessp(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("lessp", x28, x29) ->
        (match Jit.unify_sync v0 x28 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x29)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x30) ->
        (((Jit.unify_sync v0 x30), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(not(zerop(V0)),lessp(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x31, x34) ->
        (let st = match pl_deref x31 with
          | `Compound1 ("not", x32) ->
              (match pl_deref x32 with
                | `Compound1 ("zerop", x33) ->
                    (Jit.unify_sync v0 x33)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x34 with
          | `Compound2 ("lessp", x35, x36) ->
              (match Jit.unify_sync v1 x35 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x36)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c4_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v1, x37) ->
        (((Jit.unify_sync v0 x37), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: not(zerop(V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x38) ->
        (match pl_deref x38 with
          | `Compound1 ("zerop", x39) ->
              (Jit.unify_sync v1 x39)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: length(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("length", x40) ->
        (match pl_deref x40 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x41) ->
        (Jit.unify_sync v0 x41)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_member(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x42, x43) ->
        (match Jit.unify_sync v1 x42 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x43)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:mylength/2

   %% clause 0:  mylength(reverse(V0),length(V0)).
   %% clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p10_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("cons", 2) -> p10_c1 a0 a1 ctx cc alt | ("reverse", 1) -> p10_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  mylength(reverse(V0),length(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c0_slow a0 a1 ctx cc alt in
  (* arg 1: reverse(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x119) ->
        (Jit.unify_sync v0 x119)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c1_slow a0 a1 ctx cc alt in
  (* arg 1: cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))) *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("cons", v6, x120) ->
        (let st, v5, v4, v3, v2, v1, v0 = match pl_deref x120 with
          | `Compound2 ("cons", v5, x121) ->
              (let st, v4, v3, v2, v1, v0 = match pl_deref x121 with
                | `Compound2 ("cons", v4, x122) ->
                    (let st, v3, v2, v1, v0 = match pl_deref x122 with
                      | `Compound2 ("cons", v3, x123) ->
                          (let st, v2, v1, v0 = match pl_deref x123 with
                            | `Compound2 ("cons", v2, x124) ->
                                (let st, v1, v0 = match pl_deref x124 with
                                  | `Compound2 ("cons", v1, v0) ->
                                      (Ok, v1, v0)
                                  | `V _ as v ->
                                      let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
                                  | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil) in
                                (st, v2, v1, v0))
                            | `V _ as v ->
                                let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
                            | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil) in
                          (st, v3, v2, v1, v0))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v3, v2, v1, v0)
                      | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v4, v3, v2, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v4, v3, v2, v1, v0)
                | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v5, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 6 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v1 = plFreeVarWithID (id + 4) and v0 = plFreeVarWithID (id + 5) in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v5, v4, v3, v2, v1, v0)
          | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(6,length(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x125, x126) ->
        (match Jit.match_small_int x125 (`Int (Z.of_int (6)) : plTerm) (Z.of_int (6)) with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x126 with
          | `Compound1 ("length", x127) ->
              (Jit.unify_sync v0 x127)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "length" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| (`Int (Z.of_int (6)) : plTerm); ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| (`Int (Z.of_int (6)) : plTerm); ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:nth/3

   %% clause 0:  nth(zero,V0,zero).
   %% clause 1:  nth([],V0,if(zerop(V0),[],zero)).
   %% clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p12_c2 a0 a1 a2 ctx cc alt) alt) in Jit.bind_plain v Jit.nil; p12_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "zero" : plTerm); p12_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p12_c1_k a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "zero" -> p12_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p12_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  nth(zero,V0,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: zero *)
  let[@local] ok128 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok128 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); ok128 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: zero *)
and p12_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p12_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "zero" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  nth([],V0,if(zerop(V0),[],zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok133 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: if(zerop(V0),[],zero) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x129 = xs.(0) in let x131 = xs.(1) in let x132 = xs.(2) in
        let st = match pl_deref x129 with
          | `Compound1 ("zerop", x130) ->
              (Jit.unify_sync v0 x130)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x131 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x132 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok133 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok133 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p12_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p12_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: if(zerop(V0),[],zero) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x134 = xs.(0) in let x136 = xs.(1) in let x137 = xs.(2) in
        let st = match pl_deref x134 with
          | `Compound1 ("zerop", x135) ->
              (Jit.unify_sync v0 x135)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x136 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x137 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; (`Atom "zero" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x138, x141) ->
        (let st = match pl_deref x138 with
          | `Compound2 ("nth", x139, x140) ->
              (match Jit.unify_sync v1 x139 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x140)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x141 with
          | `Compound2 ("nth", x142, x143) ->
              (match Jit.unify_sync v0 x142 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x143 with
                | `Compound2 ("boyer_difference", x144, x145) ->
                    (match Jit.unify_sync v2 x144 with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x145 with
                      | `Compound1 ("length", x146) ->
                          (Jit.unify_sync v1 x146)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "length" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "boyer_difference" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:remainder/3

   %% clause 0:  remainder(V0,1,zero):-!.
   %% clause 1:  remainder(V0,V0,zero):-!.
   %% clause 2:  remainder(times(V1,V0),V0,zero):-!.
   %% clause 3:  remainder(times(V1,V0),V1,zero).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  remainder(V0,1,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 1 *)
  let[@local] ok147 () =
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then p13_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); p13_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1)) then ok147 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok147 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a2 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  remainder(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then p13_c1_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); p13_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  remainder(times(V1,V0),V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then p13_c2_body v1 v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); p13_c2_body v1 v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  remainder(times(V1,V0),V1,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:eq/3

   %% clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!.
   %% clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!.
   %% clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!.
   %% clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!.
   %% clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!.
   %% clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!.
   %% clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!.
   %% clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!.
   %% clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!.
   %% clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!.
   %% clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!.
   %% clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!.
   %% clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!.
   %% clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) in Jit.bind_plain v (`Atom "zero" : plTerm); p16_c2_k a0 a1 a2 ctx cc alt)) alt)) alt)
  | #is_var -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "zero" -> p16_c2_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("boyer_difference", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("flatten", 1) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("greatest_factor", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("lessp", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("plus", 2) -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("times", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zero *)
  let[@local] ok160 () =
  (* arg 3: and(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x156, x158) ->
        (let st = match pl_deref x156 with
          | `Compound1 ("zerop", x157) ->
              (Jit.unify_sync v1 x157)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x158 with
          | `Compound1 ("zerop", x159) ->
              (Jit.unify_sync v0 x159)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c0_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok160 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); ok160 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "zero" : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x161, v2) ->
        (((Jit.unify_sync v1 x161), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: equal(fix(V0),fix(V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x162, x164) ->
        (let st = match pl_deref x162 with
          | `Compound1 ("fix", x163) ->
              (Jit.unify_sync v0 x163)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x164 with
          | `Compound1 ("fix", x165) ->
              (Jit.unify_sync v2 x165)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: zero *)
  let[@local] ok169 () =
  (* arg 2: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x166) ->
        (match pl_deref x166 with
          | `Compound2 ("lessp", x167, x168) ->
              (match Jit.unify_sync v0 x167 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x168)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c2_body v1 v0 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok169 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); ok169 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: zero *)
and p16_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 2: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x170) ->
        (match pl_deref x170 with
          | `Compound2 ("lessp", x171, x172) ->
              (match Jit.unify_sync v0 x171 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x172)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "zero" : plTerm) (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", x173, v1) ->
        (((Jit.unify_sync v0 x173), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(numberp(V0),and(or(equal(V0,zero),zerop(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x174, x176) ->
        (let st = match pl_deref x174 with
          | `Compound1 ("numberp", x175) ->
              (Jit.unify_sync v0 x175)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x176 with
          | `Compound1 ("and", x177) ->
              (match pl_deref x177 with
                | `Compound2 ("or", x178, x181) ->
                    (let st = match pl_deref x178 with
                      | `Compound2 ("equal", x179, x180) ->
                          (match Jit.unify_sync v0 x179 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_atom x180 (`Atom "zero" : plTerm) "zero")
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x181 with
                      | `Compound1 ("zerop", x182) ->
                          (Jit.unify_sync v1 x182)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zero *)
  let[@local] ok187 () =
  (* arg 3: or(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x183, x185) ->
        (let st = match pl_deref x183 with
          | `Compound1 ("zerop", x184) ->
              (Jit.unify_sync v1 x184)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x185 with
          | `Compound1 ("zerop", x186) ->
              (Jit.unify_sync v0 x186)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c4_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok187 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); ok187 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "zero" : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c4_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c4_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("append", x188, v2) ->
        (((Jit.unify_sync v1 x188), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: equal(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x189, x190) ->
        (match Jit.unify_sync v0 x189 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x190)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c5_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c5_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c5_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: flatten(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: cons(V1,[]) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("cons", v1, x191) ->
        (((Jit.match_nil x191), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(nlistp(V0),equal(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x192, x194) ->
        (let st = match pl_deref x192 with
          | `Compound1 ("nlistp", x193) ->
              (Jit.unify_sync v0 x193)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nlistp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nlistp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x194 with
          | `Compound2 ("equal", x195, x196) ->
              (match Jit.unify_sync v0 x195 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x196)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c6_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "flatten" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c6_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c6_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c7_slow a0 a1 a2 ctx cc alt in
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zero *)
  let[@local] ok206 () =
  (* arg 3: and(or(zerop(V0),equal(V0,1)),equal(V1,zero)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x197, x203) ->
        (let st = match pl_deref x197 with
          | `Compound2 ("or", x198, x200) ->
              (let st = match pl_deref x198 with
                | `Compound1 ("zerop", x199) ->
                    (Jit.unify_sync v0 x199)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x200 with
                | `Compound2 ("equal", x201, x202) ->
                    (match Jit.unify_sync v0 x201 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_small_int x202 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x203 with
          | `Compound2 ("equal", x204, x205) ->
              (match Jit.unify_sync v1 x204 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x205 (`Atom "zero" : plTerm) "zero")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c7_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok206 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); ok206 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Atom "zero" : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c7_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c7_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c8_slow a0 a1 a2 ctx cc alt in
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 1 *)
  let[@local] ok209 () =
  (* arg 3: equal(V1,1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x207, x208) ->
        (match Jit.unify_sync v1 x207 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_small_int x208 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c8_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1)) then ok209 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok209 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c8_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c8_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c9_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", v1, x210) ->
        (((Jit.unify_sync v0 x210), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(numberp(V0),or(equal(V0,zero),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x211, x213) ->
        (let st = match pl_deref x211 with
          | `Compound1 ("numberp", x212) ->
              (Jit.unify_sync v0 x212)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x213 with
          | `Compound2 ("or", x214, x217) ->
              (let st = match pl_deref x214 with
                | `Compound2 ("equal", x215, x216) ->
                    (match Jit.unify_sync v0 x215 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom x216 (`Atom "zero" : plTerm) "zero")
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x217 with
                | `Compound2 ("equal", x218, x219) ->
                    (match Jit.unify_sync v1 x218 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_small_int x219 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c9_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c10 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c10_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", x220, v1) ->
        (((Jit.unify_sync v0 x220), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: or(equal(V0,zero),and(numberp(V0),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x221, x224) ->
        (let st = match pl_deref x221 with
          | `Compound2 ("equal", x222, x223) ->
              (match Jit.unify_sync v0 x222 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x223 (`Atom "zero" : plTerm) "zero")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x224 with
          | `Compound2 ("and", x225, x227) ->
              (let st = match pl_deref x225 with
                | `Compound1 ("numberp", x226) ->
                    (Jit.unify_sync v0 x226)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x227 with
                | `Compound2 ("equal", x228, x229) ->
                    (match Jit.unify_sync v1 x228 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_small_int x229 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c10_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c10_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c10_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c11 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c11_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 1 *)
  let[@local] ok254 () =
  (* arg 3: and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero)))))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x230, x234) ->
        (let st = match pl_deref x230 with
          | `Compound1 ("not", x231) ->
              (match pl_deref x231 with
                | `Compound2 ("equal", x232, x233) ->
                    (match Jit.unify_sync v1 x232 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom x233 (`Atom "zero" : plTerm) "zero")
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x234 with
          | `Compound2 ("and", x235, x239) ->
              (let st = match pl_deref x235 with
                | `Compound1 ("not", x236) ->
                    (match pl_deref x236 with
                      | `Compound2 ("equal", x237, x238) ->
                          (match Jit.unify_sync v0 x237 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_atom x238 (`Atom "zero" : plTerm) "zero")
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x239 with
                | `Compound2 ("and", x240, x242) ->
                    (let st = match pl_deref x240 with
                      | `Compound1 ("numberp", x241) ->
                          (Jit.unify_sync v1 x241)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x242 with
                      | `Compound2 ("and", x243, x245) ->
                          (let st = match pl_deref x243 with
                            | `Compound1 ("numberp", x244) ->
                                (Jit.unify_sync v0 x244)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "numberp" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x245 with
                            | `Compound2 ("and", x246, x250) ->
                                (let st = match pl_deref x246 with
                                  | `Compound2 ("equal", x247, x249) ->
                                      (let st = match pl_deref x247 with
                                        | `Compound1 ("decr", x248) ->
                                            (Jit.unify_sync v1 x248)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v1 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      Jit.match_atom x249 (`Atom "zero" : plTerm) "zero")
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                match pl_deref x250 with
                                  | `Compound2 ("equal", x251, x253) ->
                                      (let st = match pl_deref x251 with
                                        | `Compound1 ("decr", x252) ->
                                            (Jit.unify_sync v0 x252)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      Jit.match_atom x253 (`Atom "zero" : plTerm) "zero")
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "and" 2)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "and" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "and" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c11_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1)) then ok254 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok254 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c11_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c11_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c12 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c12_slow a0 a1 a2 ctx cc alt in
  (* arg 1: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: boyer_difference(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, x255) ->
        (((Jit.unify_sync v0 x255), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2)))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x256 = xs.(0) in let x259 = xs.(1) in let x263 = xs.(2) in
        let st = match pl_deref x256 with
          | `Compound2 ("lessp", x257, x258) ->
              (match Jit.unify_sync v1 x257 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x258)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x259 with
          | `Compound1 ("not", x260) ->
              (match pl_deref x260 with
                | `Compound2 ("lessp", x261, x262) ->
                    (match Jit.unify_sync v0 x261 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v2 x262)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x263 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x264 = xs.(0) in let x267 = xs.(1) in let x271 = xs.(2) in
              let st = match pl_deref x264 with
                | `Compound2 ("lessp", x265, x266) ->
                    (match Jit.unify_sync v2 x265 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x266)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v2; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x267 with
                | `Compound1 ("not", x268) ->
                    (match pl_deref x268 with
                      | `Compound2 ("lessp", x269, x270) ->
                          (match Jit.unify_sync v0 x269 with (Fail | Slow) as st -> st | Ok ->
                          Jit.unify_sync v1 x270)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x271 with
                | `Compound2 ("equal", x272, x274) ->
                    (let st = match pl_deref x272 with
                      | `Compound1 ("fix", x273) ->
                          (Jit.unify_sync v1 x273)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x274 with
                      | `Compound1 ("fix", x275) ->
                          (Jit.unify_sync v2 x275)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c12_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c12_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c12_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c13 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c13_slow a0 a1 a2 ctx cc alt in
  (* arg 1: lessp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("lessp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(lessp(V1,V0),equal(t,V2),equal(f,V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x276 = xs.(0) in let x279 = xs.(1) in let x282 = xs.(2) in
        let st = match pl_deref x276 with
          | `Compound2 ("lessp", x277, x278) ->
              (match Jit.unify_sync v1 x277 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x278)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x279 with
          | `Compound2 ("equal", x280, x281) ->
              (match Jit.match_atom x280 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x281)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| (`Atom "t" : plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x282 with
          | `Compound2 ("equal", x283, x284) ->
              (match Jit.match_atom x283 (`Atom "f" : plTerm) "f" with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x284)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| (`Atom "f" : plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "t" : plTerm); v2 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "f" : plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "t" : plTerm); v2 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "f" : plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:gcd/3

   %% clause 0:  gcd(V0,V1,gcd(V1,V0)):-!.
   %% clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p17_c0 a0 a1 a2 ctx cc alt)
  | _ -> p17_c0 a0 a1 a2 ctx cc alt

(* clause 0:  gcd(V0,V1,gcd(V1,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: gcd(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("gcd", x285, x286) ->
        (match Jit.unify_sync v1 x285 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x286)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "gcd" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p17_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "gcd" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x287) ->
        (((Jit.unify_sync v0 x287), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: times(V0,gcd(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x288, x289) ->
        (match Jit.unify_sync v0 x288 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x289 with
          | `Compound2 ("gcd", x290, x291) ->
              (match Jit.unify_sync v1 x290 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x291)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "gcd" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:meaning/3

   %% clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!.
   %% clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!.
   %% clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus_tree", 1) -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus_tree(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x292) ->
        (match pl_deref x292 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x293, x297) ->
        (let st = match pl_deref x293 with
          | `Compound2 ("meaning", x294, x296) ->
              (let st = match pl_deref x294 with
                | `Compound1 ("plus_tree", x295) ->
                    (Jit.unify_sync v1 x295)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x296)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x297 with
          | `Compound2 ("meaning", x298, x300) ->
              (let st = match pl_deref x298 with
                | `Compound1 ("plus_tree", x299) ->
                    (Jit.unify_sync v0 x299)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x300)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p18_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus_tree(plus_fringe(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x301) ->
        (match pl_deref x301 with
          | `Compound1 ("plus_fringe", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_fringe" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "plus_fringe" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: fix(meaning(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x302) ->
        (match pl_deref x302 with
          | `Compound2 ("meaning", x303, x304) ->
              (match Jit.unify_sync v0 x303 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x304)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p18_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus_tree(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x305) ->
        (match pl_deref x305 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x306 = xs.(0) in let x309 = xs.(1) in let x317 = xs.(2) in
        let st = match pl_deref x306 with
          | `Compound2 ("boyer_member", x307, x308) ->
              (match Jit.unify_sync v1 x307 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x308)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x309 with
          | `Compound2 ("boyer_difference", x310, x314) ->
              (let st = match pl_deref x310 with
                | `Compound2 ("meaning", x311, x313) ->
                    (let st = match pl_deref x311 with
                      | `Compound1 ("plus_tree", x312) ->
                          (Jit.unify_sync v0 x312)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "plus_tree" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v2 x313)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x314 with
                | `Compound2 ("meaning", x315, x316) ->
                    (match Jit.unify_sync v1 x315 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v2 x316)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v1; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_difference" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x317 with
          | `Compound2 ("meaning", x318, x320) ->
              (let st = match pl_deref x318 with
                | `Compound1 ("plus_tree", x319) ->
                    (Jit.unify_sync v0 x319)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x320)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:exp/3

   %% clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!.
   %% clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: times(exp(V0,V2),exp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x44, x47) ->
        (let st = match pl_deref x44 with
          | `Compound2 ("exp", x45, x46) ->
              (match Jit.unify_sync v0 x45 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x46)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x47 with
          | `Compound2 ("exp", x48, x49) ->
              (match Jit.unify_sync v0 x48 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x49)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: exp(exp(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("exp", x50, x53) ->
        (let st = match pl_deref x50 with
          | `Compound2 ("exp", x51, x52) ->
              (match Jit.unify_sync v0 x51 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x52)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x53)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:boyer_difference/3

   %% clause 0:  boyer_difference(V0,V0,zero):-!.
   %% clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!.
   %% clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!.
   %% clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!.
   %% clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!.
   %% clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!.
   %% clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add1", 1) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt) | ("plus", 2) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p20_c0 a0 a1 a2 ctx cc alt)
  | _ -> p20_c0 a0 a1 a2 ctx cc alt

(* clause 0:  boyer_difference(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then p20_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "zero" : plTerm); p20_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "zero" : plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x552) ->
        (Jit.unify_sync v0 x552)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x553) ->
        (Jit.unify_sync v1 x553)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x554, v2) ->
        (((Jit.unify_sync v1 x554), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_difference(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x555, x556) ->
        (match Jit.unify_sync v0 x555 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x556)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V2,plus(V1,V0)) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v2, x557) ->
        (let st, v1, v0 = match pl_deref x557 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(V2,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x558, x559) ->
        (match Jit.unify_sync v2 x558 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x559)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c4_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c4_body v2 v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: add1(plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x560) ->
        (match pl_deref x560 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: add1(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("add1", x561) ->
        (Jit.unify_sync v1 x561)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "add1" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c5_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c5_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: add1(add1(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x562) ->
        (match pl_deref x562 with
          | `Compound1 ("add1", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 2 *)
  let[@local] ok564 () =
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x563) ->
        (Jit.unify_sync v0 x563)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2)) then ok564 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok564 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:times/3

   %% clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!.
   %% clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!.
   %% clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!.
   %% clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(times(V0,V2),times(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x587, x590) ->
        (let st = match pl_deref x587 with
          | `Compound2 ("times", x588, x589) ->
              (match Jit.unify_sync v0 x588 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x589)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x590 with
          | `Compound2 ("times", x591, x592) ->
              (match Jit.unify_sync v0 x591 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x592)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: times(V1,times(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x593, x594) ->
        (match Jit.unify_sync v1 x593 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x594 with
          | `Compound2 ("times", x595, x596) ->
              (match Jit.unify_sync v0 x595 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x596)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_difference(times(V2,V0),times(V1,V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x597, x600) ->
        (let st = match pl_deref x597 with
          | `Compound2 ("times", x598, x599) ->
              (match Jit.unify_sync v2 x598 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x599)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x600 with
          | `Compound2 ("times", x601, x602) ->
              (match Jit.unify_sync v1 x601 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x602)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: add1(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("add1", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: if(numberp(V1),plus(V0,times(V0,V1)),fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x603 = xs.(0) in let x605 = xs.(1) in let x610 = xs.(2) in
        let st = match pl_deref x603 with
          | `Compound1 ("numberp", x604) ->
              (Jit.unify_sync v1 x604)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x605 with
          | `Compound2 ("plus", x606, x607) ->
              (match Jit.unify_sync v0 x606 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x607 with
                | `Compound2 ("times", x608, x609) ->
                    (match Jit.unify_sync v0 x608 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x609)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "times" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x610 with
          | `Compound1 ("fix", x611) ->
              (Jit.unify_sync v0 x611)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:reverse_loop/3

   %% clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!.
   %% clause 1:  reverse_loop(V0,[],reverse(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: append(reverse(V0),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x613, x615) ->
        (let st = match pl_deref x613 with
          | `Compound1 ("reverse", x614) ->
              (Jit.unify_sync v0 x614)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x615)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  reverse_loop(V0,[],reverse(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  let[@local] ok617 () =
  (* arg 3: reverse(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("reverse", x616) ->
        (Jit.unify_sync v0 x616)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok617 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok617 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify_nil a1 (fun alt -> Jit.unify a2 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:plus/3

   %% clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!.
   %% clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!.
   %% clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | _ -> p3_c2 a0 a1 a2 ctx cc alt)
  | _ -> p3_c2 a0 a1 a2 ctx cc alt

(* clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(V1,plus(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x54, x55) ->
        (match Jit.unify_sync v1 x54 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x55 with
          | `Compound2 ("plus", x56, x57) ->
              (match Jit.unify_sync v0 x56 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x57)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(V0,quotient(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x58, x59) ->
        (match Jit.unify_sync v0 x58 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x59 with
          | `Compound2 ("quotient", x60, x61) ->
              (match Jit.unify_sync v1 x60 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x61)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x62) ->
        (Jit.unify_sync v1 x62)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: add1(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("add1", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: if(numberp(V1),add1(plus(V0,V1)),add1(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x63 = xs.(0) in let x65 = xs.(1) in let x69 = xs.(2) in
        let st = match pl_deref x63 with
          | `Compound1 ("numberp", x64) ->
              (Jit.unify_sync v1 x64)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x65 with
          | `Compound1 ("add1", x66) ->
              (match pl_deref x66 with
                | `Compound2 ("plus", x67, x68) ->
                    (match Jit.unify_sync v0 x67 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x68)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x69 with
          | `Compound1 ("add1", x70) ->
              (Jit.unify_sync v0 x70)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:myboyer_member/3

   %% clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!.
   %% clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!.
   %% clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: append(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("append", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: or(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x71, x74) ->
        (let st = match pl_deref x71 with
          | `Compound2 ("boyer_member", x72, x73) ->
              (match Jit.unify_sync v0 x72 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x73)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x74 with
          | `Compound2 ("boyer_member", x75, x76) ->
              (match Jit.unify_sync v0 x75 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x76)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: reverse(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("reverse", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_member(V0,V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x77, x78) ->
        (match Jit.unify_sync v0 x77 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x78)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: intersect(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("intersect", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "intersect" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "intersect" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x79, x82) ->
        (let st = match pl_deref x79 with
          | `Compound2 ("boyer_member", x80, x81) ->
              (match Jit.unify_sync v0 x80 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x81)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x82 with
          | `Compound2 ("boyer_member", x83, x84) ->
              (match Jit.unify_sync v0 x83 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x84)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "intersect" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:quotient/3

   %% clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))).
   %% clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p6_c0 a0 a1 a2 ctx cc alt | ("times", 2) -> p6_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, x85) ->
        (let st, v0 = match pl_deref x85 with
          | `Compound2 ("plus", x86, v0) ->
              (((Jit.unify_sync v1 x86), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 2 *)
  let[@local] ok91 () =
  (* arg 3: plus(V1,quotient(V0,2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x87, x88) ->
        (match Jit.unify_sync v1 x87 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x88 with
          | `Compound2 ("quotient", x89, x90) ->
              (match Jit.unify_sync v0 x89 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_small_int x90 (`Int (Z.of_int (2)) : plTerm) (Z.of_int (2)))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2)) then ok91 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok91 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: if(zerop(V1),zero,fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x92 = xs.(0) in let x94 = xs.(1) in let x95 = xs.(2) in
        let st = match pl_deref x92 with
          | `Compound1 ("zerop", x93) ->
              (Jit.unify_sync v1 x93)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x94 (`Atom "zero" : plTerm) "zero" with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x95 with
          | `Compound1 ("fix", x96) ->
              (Jit.unify_sync v0 x96)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:power_eval/3

   %% clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!.
   %% clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!.
   %% clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!.
   %% clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("big_plus", 4) -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt) | ("big_plus1", 3) -> p8_c0 a0 a1 a2 ctx cc alt | ("power_rep", 2) -> p8_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: big_plus1(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus1", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "big_plus1" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  match Jit.unify_sync v2 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(power_eval(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x98, x101) ->
        (let st = match pl_deref x98 with
          | `Compound2 ("power_eval", x99, x100) ->
              (match Jit.unify_sync v0 x99 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x100)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "power_eval" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x101)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: power_rep(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("power_rep", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x102) ->
        (Jit.unify_sync v1 x102)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: big_plus(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V3 *)
  match Jit.unify_sync v3 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x103, x104) ->
        (match Jit.unify_sync v2 x103 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x104 with
          | `Compound2 ("plus", x105, x108) ->
              (let st = match pl_deref x105 with
                | `Compound2 ("power_eval", x106, x107) ->
                    (match Jit.unify_sync v0 x106 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v3 x107)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x108 with
                | `Compound2 ("power_eval", x109, x110) ->
                    (match Jit.unify_sync v1 x109 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v3 x110)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        (let x111 = xs.(0) in let x112 = xs.(1) in let x114 = xs.(2) in let x115 = xs.(3) in
        let st, v1, v0 = match pl_deref x111 with
          | `Compound2 ("power_rep", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x112 with
          | `Compound2 ("power_rep", v2, x113) ->
              (((Jit.unify_sync v0 x113), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atom x114 (`Atom "zero" : plTerm) "zero" with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        ((Jit.unify_sync v0 x115), v1, v0, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); (`Atom "zero" : plTerm); v0 |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(V1,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x116, x117) ->
        (match Jit.unify_sync v1 x116 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x117)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); (`Atom "zero" : plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:equal/2

   %% clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)).
   %% clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))).
   %% clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))).
   %% clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)).
   %% clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)).
   %% clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))).
   %% clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)).
   %% clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))).
   %% clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))).
   %% clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)).
   %% clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0).
   %% clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))).
   %% clause 12:  equal(dsort(V0),sort2(V0)).
   %% clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))).
   %% clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0).
   %% clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))).
   %% clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)).
   %% clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0).
   %% clause 18:  equal(fact_(V0),fact_loop(V0,1)).
   %% clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])).
   %% clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)).
   %% clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))).
   %% clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0).
   %% clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))).
   %% clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))).
   %% clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))).
   %% clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)).
   %% clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))).
   %% clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))).
   %% clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)).
   %% clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))).
   %% clause 31:  equal(length(V1),V0):-mylength(V1,V0).
   %% clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))).
   %% clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0).
   %% clause 34:  equal(listp(gopher(V0)),listp(V0)).
   %% clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)).
   %% clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0).
   %% clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0).
   %% clause 38:  equal(not(V0),if(V0,f,t)).
   %% clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0).
   %% clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))).
   %% clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)).
   %% clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0).
   %% clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0).
   %% clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))).
   %% clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))).
   %% clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0).
   %% clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0).
   %% clause 48:  equal(reverse_(V0),reverse_loop(V0,[])).
   %% clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))).
   %% clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0).
   %% clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))).
   %% clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)).
   %% clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))).
   %% clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])).
   %% clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0).
   %% clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))).
   %% clause 57:  equal(value(normalize(V1),V0),value(V1,V0)).
   %% clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c2_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c3_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c4_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c5_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c6_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c7_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c8_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c9_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c10_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c11_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c12_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c13_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c14_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c15_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c16_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c17_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c18_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c19_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c20_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c21_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c22_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c23_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c24_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c25_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c26_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c27_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c28_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c29_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c30_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c31_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c32_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c33_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c34_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c35_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c36_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c37_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c38_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c39_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c40_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c41_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c42_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c43_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c44_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c45_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c46_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c47_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c48_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c49_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c50_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c51_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c52_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c53_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c54_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c55_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c56_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c57_slow a0 a1 ctx cc (plPushAlt (fun alt -> p19_c58_slow a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c24 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c25 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c26 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c27 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c28 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c29 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c30 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c31 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c32 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c33 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c34 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c35 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c36 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c37 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c38 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c39 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c40 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c41 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c42 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c43 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c44 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c45 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c46 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c47 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c48 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c49 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c50 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c51 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c52 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c53 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c54 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c55 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c56 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c57 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c58 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("and", 2) -> p19_c0 a0 a1 ctx cc alt | ("append", 2) -> p19_c1 a0 a1 ctx cc alt | ("assignment", 2) -> p19_c2 a0 a1 ctx cc alt | ("assume_false", 2) -> p19_c3 a0 a1 ctx cc alt | ("assume_true", 2) -> p19_c4 a0 a1 ctx cc alt | ("boolean", 1) -> p19_c5 a0 a1 ctx cc alt | ("boyer_difference", 2) -> p19_c10 a0 a1 ctx cc alt | ("boyer_member", 2) -> p19_c37 a0 a1 ctx cc alt | ("car", 1) -> p19_c6 a0 a1 ctx cc alt | ("compile", 1) -> p19_c7 a0 a1 ctx cc alt | ("count_list", 2) -> p19_c8 a0 a1 ctx cc alt | ("countps_", 2) -> p19_c9 a0 a1 ctx cc alt | ("divides", 2) -> p19_c11 a0 a1 ctx cc alt | ("dsort", 1) -> p19_c12 a0 a1 ctx cc alt | ("eqp", 2) -> p19_c13 a0 a1 ctx cc alt | ("equal", 2) -> p19_c14 a0 a1 ctx cc alt | ("even1", 1) -> p19_c15 a0 a1 ctx cc alt | ("exec", 3) -> p19_c16 a0 a1 ctx cc alt | ("exp", 2) -> p19_c17 a0 a1 ctx cc alt | ("fact_", 1) -> p19_c18 a0 a1 ctx cc alt | ("falsify", 1) -> p19_c19 a0 a1 ctx cc alt | ("fix", 1) -> p19_c20 a0 a1 ctx cc alt | ("flatten", 1) -> p19_c21 a0 a1 ctx cc alt | ("gcd", 2) -> p19_c22 a0 a1 ctx cc alt | ("get", 2) -> p19_c23 a0 a1 ctx cc alt | ("greatereqp", 2) -> p19_c24 a0 a1 ctx cc alt | ("greatereqpr", 2) -> p19_c25 a0 a1 ctx cc alt | ("greaterp", 2) -> p19_c26 a0 a1 ctx cc alt | ("if", 3) -> p19_c27 a0 a1 ctx cc alt | ("iff", 2) -> p19_c28 a0 a1 ctx cc alt | ("implies", 2) -> p19_c29 a0 a1 ctx cc alt | ("last", 1) -> p19_c30 a0 a1 ctx cc alt | ("length", 1) -> p19_c31 a0 a1 ctx cc alt | ("lesseqp", 2) -> p19_c32 a0 a1 ctx cc alt | ("lessp", 2) -> p19_c33 a0 a1 ctx cc alt | ("listp", 1) -> p19_c34 a0 a1 ctx cc alt | ("mc_flatten", 2) -> p19_c35 a0 a1 ctx cc alt | ("meaning", 2) -> p19_c36 a0 a1 ctx cc alt | ("not", 1) -> p19_c38 a0 a1 ctx cc alt | ("nth", 2) -> p19_c39 a0 a1 ctx cc alt | ("numberp", 1) -> p19_c40 a0 a1 ctx cc alt | ("or", 2) -> p19_c41 a0 a1 ctx cc alt | ("plus", 2) -> p19_c42 a0 a1 ctx cc alt | ("power_eval", 2) -> p19_c43 a0 a1 ctx cc alt | ("prime", 1) -> p19_c44 a0 a1 ctx cc alt | ("prime_list", 1) -> p19_c45 a0 a1 ctx cc alt | ("quotient", 2) -> p19_c46 a0 a1 ctx cc alt | ("remainder", 2) -> p19_c47 a0 a1 ctx cc alt | ("reverse", 1) -> p19_c49 a0 a1 ctx cc alt | ("reverse_", 1) -> p19_c48 a0 a1 ctx cc alt | ("reverse_loop", 2) -> p19_c50 a0 a1 ctx cc alt | ("samefringe", 2) -> p19_c51 a0 a1 ctx cc alt | ("sigma", 2) -> p19_c52 a0 a1 ctx cc alt | ("sort2", 1) -> p19_c53 a0 a1 ctx cc alt | ("tautology_checker", 1) -> p19_c54 a0 a1 ctx cc alt | ("times", 2) -> p19_c55 a0 a1 ctx cc alt | ("times_list", 1) -> p19_c56 a0 a1 ctx cc alt | ("value", 2) -> p19_c57 a0 a1 ctx cc alt | ("zerop", 1) -> p19_c58 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c0_slow a0 a1 ctx cc alt in
  (* arg 1: and(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("and", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x321 = xs.(0) in let x322 = xs.(1) in let x326 = xs.(2) in
        match Jit.unify_sync v0 x321 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x322 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x323 = xs.(0) in let x324 = xs.(1) in let x325 = xs.(2) in
              match Jit.unify_sync v1 x323 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atom x324 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x325 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x326 (`Atom "f" : plTerm) "f")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "and" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c1_slow a0 a1 ctx cc alt in
  (* arg 1: append(append(V2,V1),V0) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", x327, v0) ->
        (let st, v2, v1 = match pl_deref x327 with
          | `Compound2 ("append", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(V2,append(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x328, x329) ->
        (match Jit.unify_sync v2 x328 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x329 with
          | `Compound2 ("append", x330, x331) ->
              (match Jit.unify_sync v1 x330 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x331)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "append" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c2_slow a0 a1 ctx cc alt in
  (* arg 1: assignment(V1,append(V0,V2)) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `Compound2 ("assignment", v1, x332) ->
        (let st, v0, v2 = match pl_deref x332 with
          | `Compound2 ("append", v0, v2) ->
              (Ok, v0, v2)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v2 |]) :> plTerm); (Ok, v0, v2)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        (st, v1, v0, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "assignment" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x333 = xs.(0) in let x336 = xs.(1) in let x339 = xs.(2) in
        let st = match pl_deref x333 with
          | `Compound2 ("assignedp", x334, x335) ->
              (match Jit.unify_sync v1 x334 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x335)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignedp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x336 with
          | `Compound2 ("assignment", x337, x338) ->
              (match Jit.unify_sync v1 x337 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x338)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x339 with
          | `Compound2 ("assignment", x340, x341) ->
              (match Jit.unify_sync v1 x340 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x341)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c3_slow a0 a1 ctx cc alt in
  (* arg 1: assume_false(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_false", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_false" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: cons(cons(V1,f),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x342, x345) ->
        (let st = match pl_deref x342 with
          | `Compound2 ("cons", x343, x344) ->
              (match Jit.unify_sync v1 x343 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x344 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x345)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "f" : plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "f" : plTerm) |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c4_slow a0 a1 ctx cc alt in
  (* arg 1: assume_true(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_true", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_true" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: cons(cons(V1,t),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x346, x349) ->
        (let st = match pl_deref x346 with
          | `Compound2 ("cons", x347, x348) ->
              (match Jit.unify_sync v1 x347 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x348 (`Atom "t" : plTerm) "t")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; (`Atom "t" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x349)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "t" : plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "t" : plTerm) |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c5_slow a0 a1 ctx cc alt in
  (* arg 1: boolean(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("boolean", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boolean" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "boolean" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: or(equal(V0,t),equal(V0,f)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x350, x353) ->
        (let st = match pl_deref x350 with
          | `Compound2 ("equal", x351, x352) ->
              (match Jit.unify_sync v0 x351 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x352 (`Atom "t" : plTerm) "t")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "t" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x353 with
          | `Compound2 ("equal", x354, x355) ->
              (match Jit.unify_sync v0 x354 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x355 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "t" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v0; (`Atom "f" : plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boolean" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "t" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v0; (`Atom "f" : plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c6_slow a0 a1 ctx cc alt in
  (* arg 1: car(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("car", x356) ->
        (match pl_deref x356 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "car" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(listp(V0),car(flatten(V0)),zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x357 = xs.(0) in let x359 = xs.(1) in let x362 = xs.(2) in
        let st = match pl_deref x357 with
          | `Compound1 ("listp", x358) ->
              (Jit.unify_sync v0 x358)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x359 with
          | `Compound1 ("car", x360) ->
              (match pl_deref x360 with
                | `Compound1 ("flatten", x361) ->
                    (Jit.unify_sync v0 x361)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "car" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x362 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c7_slow a0 a1 ctx cc alt in
  (* arg 1: compile(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("compile", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compile" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compile" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: reverse(codegen(optimize(V0),[])) *)
  let st = match pl_deref a1 with
    | `Compound1 ("reverse", x363) ->
        (match pl_deref x363 with
          | `Compound2 ("codegen", x364, x366) ->
              (let st = match pl_deref x364 with
                | `Compound1 ("optimize", x365) ->
                    (Jit.unify_sync v0 x365)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "optimize" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "optimize" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x366)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "codegen" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "compile" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c8_slow a0 a1 ctx cc alt in
  (* arg 1: count_list(V1,sort_lp(V2,V0)) *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | `Compound2 ("count_list", v1, x367) ->
        (let st, v2, v0 = match pl_deref x367 with
          | `Compound2 ("sort_lp", v2, v0) ->
              (Ok, v2, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm); (Ok, v2, v0)
          | t -> (Jit.compound_mismatch t "sort_lp" 2, Jit.nil, Jit.nil) in
        (st, v1, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v2, v0)
    | t -> (Jit.compound_mismatch t "count_list" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(count_list(V1,V2),count_list(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x368, x371) ->
        (let st = match pl_deref x368 with
          | `Compound2 ("count_list", x369, x370) ->
              (match Jit.unify_sync v1 x369 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x370)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x371 with
          | `Compound2 ("count_list", x372, x373) ->
              (match Jit.unify_sync v1 x372 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x373)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c9 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c9_slow a0 a1 ctx cc alt in
  (* arg 1: countps_(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("countps_", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "countps_" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "countps_" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: countps_loop(V0,V1,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("countps_loop", xs) when Array.length xs = 3 ->
        (let x374 = xs.(0) in let x375 = xs.(1) in let x376 = xs.(2) in
        match Jit.unify_sync v0 x374 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x375 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x376 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "countps_loop" [| v0; v1; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "countps_loop" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "countps_" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "countps_loop" [| v0; v1; (`Atom "zero" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c10 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c10_slow a0 a1 ctx cc alt in
  (* arg 1: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c10_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c10_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c10_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: boyer_difference(V2,V1,V0) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c11 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c11_slow a0 a1 ctx cc alt in
  (* arg 1: divides(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("divides", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "divides" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "divides" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zerop(remainder(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("zerop", x377) ->
        (match pl_deref x377 with
          | `Compound2 ("remainder", x378, x379) ->
              (match Jit.unify_sync v1 x378 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x379)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "remainder" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "zerop" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "divides" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 12:  equal(dsort(V0),sort2(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c12 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c12_slow a0 a1 ctx cc alt in
  (* arg 1: dsort(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("dsort", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "dsort" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "dsort" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: sort2(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("sort2", x380) ->
        (Jit.unify_sync v0 x380)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "sort2" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "dsort" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "sort2" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c13 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c13_slow a0 a1 ctx cc alt in
  (* arg 1: eqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("eqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "eqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: equal(fix(V1),fix(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x381, x383) ->
        (let st = match pl_deref x381 with
          | `Compound1 ("fix", x382) ->
              (Jit.unify_sync v1 x382)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x383 with
          | `Compound1 ("fix", x384) ->
              (Jit.unify_sync v0 x384)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "eqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c14 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c14_slow a0 a1 ctx cc alt in
  (* arg 1: equal(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("equal", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "equal" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "equal" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c14_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "equal" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c14_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c14_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: eq(V2,V1,V0) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c15 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c15_slow a0 a1 ctx cc alt in
  (* arg 1: even1(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("even1", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "even1" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "even1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(zerop(V0),t,odd(decr(V0))) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x385 = xs.(0) in let x387 = xs.(1) in let x388 = xs.(2) in
        let st = match pl_deref x385 with
          | `Compound1 ("zerop", x386) ->
              (Jit.unify_sync v0 x386)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x387 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x388 with
          | `Compound1 ("odd", x389) ->
              (match pl_deref x389 with
                | `Compound1 ("decr", x390) ->
                    (Jit.unify_sync v0 x390)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "decr" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "odd" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); (`Atom "t" : plTerm); ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "even1" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); (`Atom "t" : plTerm); ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c16 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c16_slow a0 a1 ctx cc alt in
  (* arg 1: exec(append(V1,V0),V2,V3) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x391 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v1, v0 = match pl_deref x391 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        (st, v1, v0, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "exec" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: exec(V0,exec(V1,V2,V3),V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x392 = xs.(0) in let x393 = xs.(1) in let x397 = xs.(2) in
        match Jit.unify_sync v0 x392 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x393 with
          | `CompoundN ("exec", xs) when Array.length xs = 3 ->
              (let x394 = xs.(0) in let x395 = xs.(1) in let x396 = xs.(2) in
              match Jit.unify_sync v1 x394 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x395 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x396)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exec" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v3 x397)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exec" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c17 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c17_slow a0 a1 ctx cc alt in
  (* arg 1: exp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("exp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "exp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c17_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "exp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c17_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c17_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: exp(V2,V1,V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 18:  equal(fact_(V0),fact_loop(V0,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c18 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c18_slow a0 a1 ctx cc alt in
  (* arg 1: fact_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fact_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fact_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fact_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fact_loop(V0,1) *)
  let st = match pl_deref a1 with
    | `Compound2 ("fact_loop", x398, x399) ->
        (match Jit.unify_sync v0 x398 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_small_int x399 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fact_loop" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fact_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c18_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fact_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fact_loop" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c19 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c19_slow a0 a1 ctx cc alt in
  (* arg 1: falsify(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("falsify", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "falsify" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "falsify" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: falsify1(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("falsify1", x400, x402) ->
        (let st = match pl_deref x400 with
          | `Compound1 ("normalize", x401) ->
              (Jit.unify_sync v0 x401)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil x402)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "falsify1" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c19_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "falsify" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c20 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c20_slow a0 a1 ctx cc alt in
  (* arg 1: fix(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fix", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fix" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(numberp(V0),V0,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x403 = xs.(0) in let x405 = xs.(1) in let x406 = xs.(2) in
        let st = match pl_deref x403 with
          | `Compound1 ("numberp", x404) ->
              (Jit.unify_sync v0 x404)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x405 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x406 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c20_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; (`Atom "zero" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c21 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c21_slow a0 a1 ctx cc alt in
  (* arg 1: flatten(cdr(gopher(V0))) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", x407) ->
        (match pl_deref x407 with
          | `Compound1 ("cdr", x408) ->
              (match pl_deref x408 with
                | `Compound1 ("gopher", v0) ->
                    (Ok, v0)
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
                | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "cdr" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(listp(V0),cdr(flatten(V0)),cons(zero,[])) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x409 = xs.(0) in let x411 = xs.(1) in let x414 = xs.(2) in
        let st = match pl_deref x409 with
          | `Compound1 ("listp", x410) ->
              (Jit.unify_sync v0 x410)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x411 with
          | `Compound1 ("cdr", x412) ->
              (match pl_deref x412 with
                | `Compound1 ("flatten", x413) ->
                    (Jit.unify_sync v0 x413)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cdr" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_ground x414 k415)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k415 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c21_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k415 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c22 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c22_slow a0 a1 ctx cc alt in
  (* arg 1: gcd(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("gcd", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "gcd" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "gcd" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c22_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c22_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "gcd" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c22_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c22_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: gcd(V2,V1,V0) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c23 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c23_slow a0 a1 ctx cc alt in
  (* arg 1: get(V1,set(V0,V2,V3)) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `Compound2 ("get", v1, x416) ->
        (let st, v0, v2, v3 = match pl_deref x416 with
          | `CompoundN ("set", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
              (Ok, v0, v2, v3)
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm); (Ok, v0, v2, v3)
          | t -> (Jit.compound_mismatch t "set" 3, Jit.nil, Jit.nil, Jit.nil) in
        (st, v1, v0, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(eqp(V1,V0),V2,get(V1,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x417 = xs.(0) in let x420 = xs.(1) in let x421 = xs.(2) in
        let st = match pl_deref x417 with
          | `Compound2 ("eqp", x418, x419) ->
              (match Jit.unify_sync v1 x418 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x419)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "eqp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x420 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x421 with
          | `Compound2 ("get", x422, x423) ->
              (match Jit.unify_sync v1 x422 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x423)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "get" [| v1; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "get" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c23_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c24 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c24_slow a0 a1 ctx cc alt in
  (* arg 1: greatereqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x424) ->
        (match pl_deref x424 with
          | `Compound2 ("lessp", x425, x426) ->
              (match Jit.unify_sync v1 x425 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x426)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c24_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c25 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c25_slow a0 a1 ctx cc alt in
  (* arg 1: greatereqpr(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqpr", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqpr" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x427) ->
        (match pl_deref x427 with
          | `Compound2 ("lessp", x428, x429) ->
              (match Jit.unify_sync v1 x428 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x429)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c25_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c26 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c26_slow a0 a1 ctx cc alt in
  (* arg 1: greaterp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("greaterp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "greaterp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: lessp(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("lessp", x430, x431) ->
        (match Jit.unify_sync v1 x430 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x431)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c26_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c27 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c27_slow a0 a1 ctx cc alt in
  (* arg 1: if(if(V0,V1,V4),V2,V3) *)
  let st, v0, v1, v4, v2, v3 = match pl_deref a0 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x432 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v0, v1, v4 = match pl_deref x432 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v1 = xs.(1) in let v4 = xs.(2) in
              (Ok, v0, v1, v4)
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); (Ok, v0, v1, v4)
          | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil) in
        (st, v0, v1, v4, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v0, v1, v4, v2, v3)
    | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,if(V1,V2,V3),if(V4,V2,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x433 = xs.(0) in let x434 = xs.(1) in let x438 = xs.(2) in
        match Jit.unify_sync v0 x433 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x434 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x435 = xs.(0) in let x436 = xs.(1) in let x437 = xs.(2) in
              match Jit.unify_sync v1 x435 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x436 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x437)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x438 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x439 = xs.(0) in let x440 = xs.(1) in let x441 = xs.(2) in
              match Jit.unify_sync v4 x439 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x440 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x441)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c27_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c28 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c28_slow a0 a1 ctx cc alt in
  (* arg 1: iff(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("iff", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "iff" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "iff" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: and(implies(V0,V1),implies(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x442, x445) ->
        (let st = match pl_deref x442 with
          | `Compound2 ("implies", x443, x444) ->
              (match Jit.unify_sync v0 x443 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x444)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x445 with
          | `Compound2 ("implies", x446, x447) ->
              (match Jit.unify_sync v1 x446 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x447)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c28_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "iff" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c29 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c29_slow a0 a1 ctx cc alt in
  (* arg 1: implies(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("implies", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,if(V1,t,f),t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x448 = xs.(0) in let x449 = xs.(1) in let x453 = xs.(2) in
        match Jit.unify_sync v0 x448 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x449 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x450 = xs.(0) in let x451 = xs.(1) in let x452 = xs.(2) in
              match Jit.unify_sync v1 x450 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atom x451 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x452 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x453 (`Atom "t" : plTerm) "t")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "t" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c29_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "implies" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "t" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c30 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c30_slow a0 a1 ctx cc alt in
  (* arg 1: last(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("last", x454) ->
        (match pl_deref x454 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "last" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x455 = xs.(0) in let x457 = xs.(1) in let x459 = xs.(2) in
        let st = match pl_deref x455 with
          | `Compound1 ("listp", x456) ->
              (Jit.unify_sync v0 x456)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x457 with
          | `Compound1 ("last", x458) ->
              (Jit.unify_sync v0 x458)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "last" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x459 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x460 = xs.(0) in let x462 = xs.(1) in let x466 = xs.(2) in
              let st = match pl_deref x460 with
                | `Compound1 ("listp", x461) ->
                    (Jit.unify_sync v1 x461)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "listp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x462 with
                | `Compound1 ("cons", x463) ->
                    (match pl_deref x463 with
                      | `Compound1 ("car", x464) ->
                          (match pl_deref x464 with
                            | `Compound1 ("last", x465) ->
                                (Jit.unify_sync v1 x465)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v1 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "last" 1)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "car" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "cons" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x466)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c30_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 31:  equal(length(V1),V0):-mylength(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c31 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c31_slow a0 a1 ctx cc alt in
  (* arg 1: length(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("length", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c31_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c31_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "length" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c31_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c31_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: mylength(V1,V0) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c32 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c32_slow a0 a1 ctx cc alt in
  (* arg 1: lesseqp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("lesseqp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "lesseqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x467) ->
        (match pl_deref x467 with
          | `Compound2 ("lessp", x468, x469) ->
              (match Jit.unify_sync v1 x468 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x469)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c32_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c33 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c33_slow a0 a1 ctx cc alt in
  (* arg 1: lessp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("lessp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c33_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c33_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "lessp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c33_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c33_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: lessp(V2,V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 34:  equal(listp(gopher(V0)),listp(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c34 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c34_slow a0 a1 ctx cc alt in
  (* arg 1: listp(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("listp", x470) ->
        (match pl_deref x470 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "listp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: listp(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("listp", x471) ->
        (Jit.unify_sync v0 x471)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "listp" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c34_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "listp" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c35 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c35_slow a0 a1 ctx cc alt in
  (* arg 1: mc_flatten(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("mc_flatten", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "mc_flatten" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(flatten(V1),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x472, x474) ->
        (let st = match pl_deref x472 with
          | `Compound1 ("flatten", x473) ->
              (Jit.unify_sync v1 x473)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x474)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c35_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c36 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c36_slow a0 a1 ctx cc alt in
  (* arg 1: meaning(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("meaning", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "meaning" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "meaning" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c36_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c36_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "meaning" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c36_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c36_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: meaning(V2,V1,V0) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c37 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c37_slow a0 a1 ctx cc alt in
  (* arg 1: boyer_member(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_member", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_member" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c37_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c37_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c37_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c37_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: myboyer_member(V2,V1,V0) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 38:  equal(not(V0),if(V0,f,t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c38 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c38_slow a0 a1 ctx cc alt in
  (* arg 1: not(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("not", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,f,t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x475 = xs.(0) in let x476 = xs.(1) in let x477 = xs.(2) in
        match Jit.unify_sync v0 x475 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x476 (`Atom "f" : plTerm) "f" with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x477 (`Atom "t" : plTerm) "t")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; (`Atom "f" : plTerm); (`Atom "t" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c38_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; (`Atom "f" : plTerm); (`Atom "t" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c39 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c39_slow a0 a1 ctx cc alt in
  (* arg 1: nth(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("nth", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "nth" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "nth" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c39_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c39_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "nth" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c39_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c39_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: nth(V2,V1,V0) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c40 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c40_slow a0 a1 ctx cc alt in
  (* arg 1: numberp(greatest_factor(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("numberp", x478) ->
        (match pl_deref x478 with
          | `Compound2 ("greatest_factor", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "numberp" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x479) ->
        (match pl_deref x479 with
          | `Compound2 ("and", x480, x486) ->
              (let st = match pl_deref x480 with
                | `Compound2 ("or", x481, x483) ->
                    (let st = match pl_deref x481 with
                      | `Compound1 ("zerop", x482) ->
                          (Jit.unify_sync v1 x482)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x483 with
                      | `Compound2 ("equal", x484, x485) ->
                          (match Jit.unify_sync v1 x484 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x485 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x486 with
                | `Compound1 ("not", x487) ->
                    (match pl_deref x487 with
                      | `Compound1 ("numberp", x488) ->
                          (Jit.unify_sync v0 x488)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c40_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c41 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c41_slow a0 a1 ctx cc alt in
  (* arg 1: or(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("or", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "or" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "or" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,t,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 4 ->
        (let x489 = xs.(0) in let x490 = xs.(1) in let x491 = xs.(2) in let x495 = xs.(3) in
        match Jit.unify_sync v0 x489 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x490 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x491 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x492 = xs.(0) in let x493 = xs.(1) in let x494 = xs.(2) in
              match Jit.unify_sync v1 x492 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atom x493 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x494 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x495 (`Atom "f" : plTerm) "f")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; (`Atom "t" : plTerm); ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 4 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c41_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "or" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; (`Atom "t" : plTerm); ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c42 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c42_slow a0 a1 ctx cc alt in
  (* arg 1: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c42_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c42_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c42_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c42_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: plus(V2,V1,V0) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c43 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c43_slow a0 a1 ctx cc alt in
  (* arg 1: power_eval(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("power_eval", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "power_eval" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c43_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c43_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c43_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c43_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: power_eval(V2,V1,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c44 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c44_slow a0 a1 ctx cc alt in
  (* arg 1: prime(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("prime", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "prime" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x496, x499) ->
        (let st = match pl_deref x496 with
          | `Compound1 ("not", x497) ->
              (match pl_deref x497 with
                | `Compound1 ("zerop", x498) ->
                    (Jit.unify_sync v0 x498)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x499 with
          | `Compound2 ("and", x500, x505) ->
              (let st = match pl_deref x500 with
                | `Compound1 ("not", x501) ->
                    (match pl_deref x501 with
                      | `Compound2 ("equal", x502, x503) ->
                          (match Jit.unify_sync v0 x502 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_ground x503 k504)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k504 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k504 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x505 with
                | `Compound2 ("prime1", x506, x507) ->
                    (match Jit.unify_sync v0 x506 with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x507 with
                      | `Compound1 ("decr", x508) ->
                          (Jit.unify_sync v0 x508)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "decr" 1)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "prime1" 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k504 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k504 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c44_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k504 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c45 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c45_slow a0 a1 ctx cc alt in
  (* arg 1: prime_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("prime_list", x509) ->
        (match pl_deref x509 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "prime_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: and(prime_list(V1),prime_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x510, x512) ->
        (let st = match pl_deref x510 with
          | `Compound1 ("prime_list", x511) ->
              (Jit.unify_sync v1 x511)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x512 with
          | `Compound1 ("prime_list", x513) ->
              (Jit.unify_sync v0 x513)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c45_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c46 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c46_slow a0 a1 ctx cc alt in
  (* arg 1: quotient(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("quotient", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c46_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c46_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "quotient" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c46_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c46_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: quotient(V2,V1,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c47 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c47_slow a0 a1 ctx cc alt in
  (* arg 1: remainder(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("remainder", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c47_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c47_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "remainder" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c47_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c47_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: remainder(V2,V1,V0) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 48:  equal(reverse_(V0),reverse_loop(V0,[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c48 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c48_slow a0 a1 ctx cc alt in
  (* arg 1: reverse_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: reverse_loop(V0,[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("reverse_loop", x514, x515) ->
        (match Jit.unify_sync v0 x514 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil x515)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c48_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c49 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c49_slow a0 a1 ctx cc alt in
  (* arg 1: reverse(append(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("reverse", x516) ->
        (match pl_deref x516 with
          | `Compound2 ("append", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(reverse(V1),reverse(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x517, x519) ->
        (let st = match pl_deref x517 with
          | `Compound1 ("reverse", x518) ->
              (Jit.unify_sync v1 x518)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x519 with
          | `Compound1 ("reverse", x520) ->
              (Jit.unify_sync v0 x520)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c49_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c50 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c50_slow a0 a1 ctx cc alt in
  (* arg 1: reverse_loop(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("reverse_loop", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "reverse_loop" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c50_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c50_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c50_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c50_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: reverse_loop(V2,V1,V0) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c51 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c51_slow a0 a1 ctx cc alt in
  (* arg 1: samefringe(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("samefringe", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "samefringe" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: equal(flatten(V1),flatten(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x521, x523) ->
        (let st = match pl_deref x521 with
          | `Compound1 ("flatten", x522) ->
              (Jit.unify_sync v1 x522)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x523 with
          | `Compound1 ("flatten", x524) ->
              (Jit.unify_sync v0 x524)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c51_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c52 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c52_slow a0 a1 ctx cc alt in
  (* arg 1: sigma(zero,V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("sigma", x525, v0) ->
        (((Jit.match_atom x525 (`Atom "zero" : plTerm) "zero"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sigma" [| (`Atom "zero" : plTerm); v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sigma" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: quotient(times(V0,add1(V0)),2) *)
  let st = match pl_deref a1 with
    | `Compound2 ("quotient", x526, x530) ->
        (let st = match pl_deref x526 with
          | `Compound2 ("times", x527, x528) ->
              (match Jit.unify_sync v0 x527 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x528 with
                | `Compound1 ("add1", x529) ->
                    (Jit.unify_sync v0 x529)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "add1" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_small_int x530 (`Int (Z.of_int (2)) : plTerm) (Z.of_int (2)))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "quotient" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c52_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sigma" [| (`Atom "zero" : plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c53 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c53_slow a0 a1 ctx cc alt in
  (* arg 1: sort2(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("sort2", x531) ->
        (match pl_deref x531 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "sort2" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: delete(V1,sort2(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("delete", x532, x533) ->
        (match Jit.unify_sync v1 x532 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x533 with
          | `Compound1 ("sort2", x534) ->
              (Jit.unify_sync v0 x534)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "sort2" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "delete" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c53_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c54 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c54_slow a0 a1 ctx cc alt in
  (* arg 1: tautology_checker(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("tautology_checker", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "tautology_checker" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "tautology_checker" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: tautologyp(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("tautologyp", x535, x537) ->
        (let st = match pl_deref x535 with
          | `Compound1 ("normalize", x536) ->
              (Jit.unify_sync v0 x536)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil x537)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "tautologyp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c54_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "tautology_checker" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c55 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c55_slow a0 a1 ctx cc alt in
  (* arg 1: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c55_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c55_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c55_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c55_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: times(V2,V1,V0) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c56 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c56_slow a0 a1 ctx cc alt in
  (* arg 1: times_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("times_list", x538) ->
        (match pl_deref x538 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(times_list(V1),times_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x539, x541) ->
        (let st = match pl_deref x539 with
          | `Compound1 ("times_list", x540) ->
              (Jit.unify_sync v1 x540)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x541 with
          | `Compound1 ("times_list", x542) ->
              (Jit.unify_sync v0 x542)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c56_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 57:  equal(value(normalize(V1),V0),value(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c57 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c57_slow a0 a1 ctx cc alt in
  (* arg 1: value(normalize(V1),V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("value", x543, v0) ->
        (let st, v1 = match pl_deref x543 with
          | `Compound1 ("normalize", v1) ->
              (Ok, v1)
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "normalize" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "normalize" 1, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "value" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: value(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("value", x544, x545) ->
        (match Jit.unify_sync v1 x544 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x545)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "value" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "value" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c57_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "value" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c58 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c58_slow a0 a1 ctx cc alt in
  (* arg 1: zerop(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("zerop", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "zerop" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: or(equal(V0,zero),not(numberp(V0))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x546, x549) ->
        (let st = match pl_deref x546 with
          | `Compound2 ("equal", x547, x548) ->
              (match Jit.unify_sync v0 x547 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x548 (`Atom "zero" : plTerm) "zero")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x549 with
          | `Compound1 ("not", x550) ->
              (match pl_deref x550 with
                | `Compound1 ("numberp", x551) ->
                    (Jit.unify_sync v0 x551)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c58_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "zerop" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:rewrite_args/3

   %% clause 0:  rewrite_args(0,V0,V1):-!.
   %% clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3 is V0-1,rewrite_args(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p0_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p0_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p0_c1 a0 a1 a2 ctx cc alt)
    else p0_c1 a0 a1 a2 ctx cc alt)
  | _ -> p0_c1 a0 a1 a2 ctx cc alt

(* clause 0:  rewrite_args(0,V0,V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok1 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok1 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p0_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3 is V0-1,rewrite_args(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: arg(V0,V1,V5) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v5 = fn__arg_3_iio ~me:k__arg_3 (v0) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V2,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v4 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: rewrite(V5,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V3 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: rewrite_args(V3,V1,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)

(* ==========================================================================
   user:rewrite/2

   %% clause 0:  rewrite(V0,V0):-atomic(V0),!.
   %% clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  rewrite(V0,V0):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: functor(V1,V5,V4) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v4) = fn__functor_3_ioo ~me:k__functor_3 (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: functor(V2,V5,V4) => functional(fn__functor_3_oii) -- outputs: arg 1 let-bound *)
      (let v2 = fn__functor_3_oii ~me:k__functor_3 (v5) (v4) ctx alt in
      (fun alt ->
      (* jit: rewrite_args(V4,V1,V2) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk118 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (* jit: V0=V2 => inline_unify *)
      (if pl_unify v0 v2 ctx alt then (match !pending_wakeups with [] -> kk118 alt | _ -> flush_wakeups kk118 alt) else plFail alt)) alt in (* jit: equal(V2,V3) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: rewrite(V3,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk118 alt) alt else plFail alt)) alt) alt else plFail alt)))) alt) alt else plFail alt)) alt)) alt)


(* ==========================================================================
   user:boyer_member/2

   %% clause 0:  boyer_member(V1,[V1|V0]):-!.
   %% clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  boyer_member(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h148 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h148), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p14_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: boyer_member(V2,V0) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:truep/2

   %% clause 0:  truep(t,V0):-!.
   %% clause 1:  truep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt) in Jit.bind_plain v (`Atom "t" : plTerm); p23_c0_k a0 a1 ctx cc alt)
  | #is_var -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "t" -> p23_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt) | _ -> p23_c1 a0 a1 ctx cc alt)
  | _ -> p23_c1 a0 a1 ctx cc alt

(* clause 0:  truep(t,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c0_slow a0 a1 ctx cc alt in
  (* arg 1: t *)
  let[@local] ok612 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "t" || Stdlib.String.equal a "t" then ok612 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "t" : plTerm); ok612 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: t *)
and p23_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "t" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  truep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: boyer_member(V1,V0) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:falsep/2

   %% clause 0:  falsep(f,V0):-!.
   %% clause 1:  falsep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt) in Jit.bind_plain v (`Atom "f" : plTerm); p7_c0_k a0 a1 ctx cc alt)
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "f" -> p7_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt) | _ -> p7_c1 a0 a1 ctx cc alt)
  | _ -> p7_c1 a0 a1 ctx cc alt

(* clause 0:  falsep(f,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 ctx cc alt in
  (* arg 1: f *)
  let[@local] ok97 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "f" || Stdlib.String.equal a "f" then ok97 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "f" : plTerm); ok97 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: f *)
and p7_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "f" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  falsep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: boyer_member(V1,V0) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:tautology/3

   %% clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p15_c0 a0 a1 a2 ctx cc alt

(* clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p15_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in 
  (let kk150 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt149 = alt in let alt = plPushAlt (fun alt -> (let alt151 = alt in let alt = plPushAlt (fun alt -> (let alt152 = alt in (let kk155 = (fun _ -> scc_prune alt152; let alt = alt152 in (let alt153 = alt in let alt = plPushAlt (fun alt -> (let alt154 = alt in let alt = plPushAlt (fun alt -> (* jit: tautology(V5,[V4|V1],V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) ((Jit.cons v4 v1)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tautology(V3,V1,[V4|V2]) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) ((Jit.cons v4 v2)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk150 alt) alt else plFail alt)) alt) alt else plFail alt)) alt154 in (* jit: falsep(V4,V2) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt154; let alt = alt154 in (* jit: tautology(V3,V1,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk150 alt) alt else plFail alt)) alt) alt else plFail alt))) alt153 in (* jit: truep(V4,V1) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v4) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt153; let alt = alt153 in (* jit: tautology(V5,V1,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk150 alt) alt else plFail alt)) alt) alt else plFail alt))) in (* jit: V0=if(V4,V5,V3) => inline_unify *)
      (if pl_unify v0 ((pl_callable "if" [| v4; v5; v3 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk155 alt | _ -> flush_wakeups kk155 alt) else plFail alt)))) alt151 in (* jit: falsep(V0,V2) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt151; let alt = alt151 in plFail alt) alt) alt else plFail alt))) alt149 in (* jit: truep(V0,V1) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt149; let alt = alt149 in kk150 alt) alt) alt else plFail alt)))


(* ==========================================================================
   user:tautology/1

   %% clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 ctx cc alt

(* clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: rewrite(V0,V1) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tautology(V1,[],[]) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (Jit.nil) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: rewrite(V1,V0) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tautology(V0,[],[]) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (Jit.nil) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p21_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("implies", 2) -> p21_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c0_slow a0 ctx cc alt in
  (* arg 1: implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0)) *)
  let st, v1, v4, v3, v2, v0 = match pl_deref a0 with
    | `Compound2 ("implies", x574, x584) ->
        (let st, v1, v4, v3, v2, v0 = match pl_deref x574 with
          | `Compound2 ("and", x575, x576) ->
              (let st, v1, v4 = match pl_deref x575 with
                | `Compound2 ("implies", v1, v4) ->
                    (Ok, v1, v4)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v1; v4 |]) :> plTerm); (Ok, v1, v4)
                | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2, v0 = match pl_deref x576 with
                | `Compound2 ("and", x577, x579) ->
                    (let st, v3 = match pl_deref x577 with
                      | `Compound2 ("implies", x578, v3) ->
                          (((Jit.unify_sync v4 x578), v3))
                      | `V _ as v ->
                          let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v4; v3 |]) :> plTerm), v3)
                      | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v2, v0 = match pl_deref x579 with
                      | `Compound2 ("and", x580, x582) ->
                          (let st, v2 = match pl_deref x580 with
                            | `Compound2 ("implies", x581, v2) ->
                                (((Jit.unify_sync v3 x581), v2))
                            | `V _ as v ->
                                let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v3; v2 |]) :> plTerm), v2)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          let st, v0 = match pl_deref x582 with
                            | `Compound2 ("implies", x583, v0) ->
                                (((Jit.unify_sync v2 x583), v0))
                            | `V _ as v ->
                                let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v2; v0 |]) :> plTerm), v0)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          (st, v2, v0))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm), v2, v0)
                      | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
                    (st, v3, v2, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v3, v2, v0)
                | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil) in
              (st, v1, v4, v3, v2, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
          | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        ((match pl_deref x584 with
          | `Compound2 ("implies", x585, x586) ->
              (match Jit.unify_sync v1 x585 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x586)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2), v1, v4, v3, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c0_body v1 v4 v3 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v4 v3 v2 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v4 v3 v2 v0 (ctx:pl_context) cc alt =
  (let kk573 = (fun alt ->
      (let kk571 = (fun alt ->
      (let kk569 = (fun alt ->
      (let kk567 = (fun alt ->
      (* jit: V0=lessp(remainder(a,b),boyer_member(a,length(b))) => inline_unify *)
      (if pl_unify v0 k565 ctx alt then cc alt else plFail alt)) in (* jit: V2=equal(plus(a,b),boyer_difference(x,y)) => inline_unify *)
      (if pl_unify v2 k566 ctx alt then (match !pending_wakeups with [] -> kk567 alt | _ -> flush_wakeups kk567 alt) else plFail alt))) in (* jit: V3=f(reverse(append(append(a,b),[]))) => inline_unify *)
      (if pl_unify v3 k568 ctx alt then (match !pending_wakeups with [] -> kk569 alt | _ -> flush_wakeups kk569 alt) else plFail alt))) in (* jit: V4=f(times(times(a,b),plus(c,d))) => inline_unify *)
      (if pl_unify v4 k570 ctx alt then (match !pending_wakeups with [] -> kk571 alt | _ -> flush_wakeups kk571 alt) else plFail alt))) in (* jit: V1=f(plus(plus(a,b),plus(c,zero))) => inline_unify *)
      (if pl_unify v1 k572 ctx alt then (match !pending_wakeups with [] -> kk573 alt | _ -> flush_wakeups kk573 alt) else plFail alt))

let () = Jit.register "0dc87b3049f5456e5a169700d1e997b8" (fun () ->
  let batch = "0dc87b3049f5456e5a169700d1e997b8" in
  Jit.install batch "user" "rewrite_args" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lessp" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "exp" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "plus" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "tautology" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "myboyer_member" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "quotient" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "falsep" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "power_eval" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "rewrite" 2 (fun args ctx cc alt -> p9 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "mylength" 2 (fun args ctx cc alt -> p10 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "nth" 3 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "remainder" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "boyer_member" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "tautology" 3 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eq" 3 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "gcd" 3 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "meaning" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "equal" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "boyer_difference" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p21 args.(0) ctx cc alt);
  Jit.install batch "user" "times" 3 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "truep" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "reverse_loop" 3 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) ctx cc alt);
  ())
