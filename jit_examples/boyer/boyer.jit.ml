[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let o3 = Jit.op2 "-"
(* user:eq/3: keys of arguments 2..3 *)
let k284 : Jit.clause_index = Jit.clause_index [|
  [| Some (Jit.FK_atom "zero"); Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_fun ("plus", 2)); Some (Jit.FK_fun ("equal", 2)) |];
  [| Some (Jit.FK_fun ("boyer_difference", 2)); Some (Jit.FK_fun ("not", 1)) |];
  [| Some (Jit.FK_fun ("boyer_difference", 2)); Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_atom "zero"); Some (Jit.FK_fun ("or", 2)) |];
  [| Some (Jit.FK_fun ("append", 2)); Some (Jit.FK_fun ("equal", 2)) |];
  [| Some (Jit.FK_fun ("cons", 2)); Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_atom "zero"); Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_int (Z.of_int (1))); Some (Jit.FK_fun ("equal", 2)) |];
  [| Some (Jit.FK_fun ("times", 2)); Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_fun ("times", 2)); Some (Jit.FK_fun ("or", 2)) |];
  [| Some (Jit.FK_int (Z.of_int (1))); Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_fun ("boyer_difference", 2)); Some (Jit.FK_fun ("if", 3)) |];
  [| None; Some (Jit.FK_fun ("if", 3)) |];
|]
let k285 : int array = Jit.iota 14
(* cons(zero,[]) *)
let k416 : plTerm = (`Compound2 ("cons", (`Atom "zero" : plTerm), (`Nil () : plTerm)) : plTerm)
(* add1(zero) *)
let k505 : plTerm = (`Compound1 ("add1", (`Atom "zero" : plTerm)) : plTerm)
(* user:equal/2: keys of arguments 2..2 *)
let k553 : Jit.clause_index = Jit.clause_index [|
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("append", 2)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("cons", 2)) |];
  [| Some (Jit.FK_fun ("cons", 2)) |];
  [| Some (Jit.FK_fun ("or", 2)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("reverse", 1)) |];
  [| Some (Jit.FK_fun ("plus", 2)) |];
  [| Some (Jit.FK_fun ("countps_loop", 3)) |];
  [| None |];
  [| Some (Jit.FK_fun ("zerop", 1)) |];
  [| Some (Jit.FK_fun ("sort2", 1)) |];
  [| Some (Jit.FK_fun ("equal", 2)) |];
  [| None |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("exec", 3)) |];
  [| None |];
  [| Some (Jit.FK_fun ("fact_loop", 2)) |];
  [| Some (Jit.FK_fun ("falsify1", 2)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| None |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("not", 1)) |];
  [| Some (Jit.FK_fun ("not", 1)) |];
  [| Some (Jit.FK_fun ("lessp", 2)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| None |];
  [| Some (Jit.FK_fun ("not", 1)) |];
  [| None |];
  [| Some (Jit.FK_fun ("listp", 1)) |];
  [| Some (Jit.FK_fun ("append", 2)) |];
  [| None |];
  [| None |];
  [| Some (Jit.FK_fun ("if", 3)) |];
  [| None |];
  [| Some (Jit.FK_fun ("not", 1)) |];
  [| Some (Jit.FK_fun ("if", 4)) |];
  [| None |];
  [| None |];
  [| Some (Jit.FK_fun ("and", 2)) |];
  [| Some (Jit.FK_fun ("and", 2)) |];
  [| None |];
  [| None |];
  [| Some (Jit.FK_fun ("reverse_loop", 2)) |];
  [| Some (Jit.FK_fun ("append", 2)) |];
  [| None |];
  [| Some (Jit.FK_fun ("equal", 2)) |];
  [| Some (Jit.FK_fun ("quotient", 2)) |];
  [| Some (Jit.FK_fun ("delete", 2)) |];
  [| Some (Jit.FK_fun ("tautologyp", 2)) |];
  [| None |];
  [| Some (Jit.FK_fun ("times", 2)) |];
  [| Some (Jit.FK_fun ("value", 2)) |];
  [| Some (Jit.FK_fun ("or", 2)) |];
|]
let k554 : int array = Jit.iota 59
(* lessp(remainder(a,b),boyer_member(a,length(b))) *)
let k568 : plTerm = (`Compound2 ("lessp", (`Compound2 ("remainder", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("boyer_member", (`Atom "a" : plTerm), (`Compound1 ("length", (`Atom "b" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* equal(plus(a,b),boyer_difference(x,y)) *)
let k569 : plTerm = (`Compound2 ("equal", (`Compound2 ("plus", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("boyer_difference", (`Atom "x" : plTerm), (`Atom "y" : plTerm)) : plTerm)) : plTerm)
(* f(reverse(append(append(a,b),[]))) *)
let k571 : plTerm = (`Compound1 ("f", (`Compound1 ("reverse", (`Compound2 ("append", (`Compound2 ("append", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* f(times(times(a,b),plus(c,d))) *)
let k573 : plTerm = (`Compound1 ("f", (`Compound2 ("times", (`Compound2 ("times", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("plus", (`Atom "c" : plTerm), (`Atom "d" : plTerm)) : plTerm)) : plTerm)) : plTerm)
(* f(plus(plus(a,b),plus(c,zero))) *)
let k575 : plTerm = (`Compound1 ("f", (`Compound2 ("plus", (`Compound2 ("plus", (`Atom "a" : plTerm), (`Atom "b" : plTerm)) : plTerm), (`Compound2 ("plus", (`Atom "c" : plTerm), (`Atom "zero" : plTerm)) : plTerm)) : plTerm)) : plTerm)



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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
              Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "quotient" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
                    Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x9 with
          | `Compound2 ("or", x10, x12) ->
              (let st = match pl_deref x10 with
                | `Compound1 ("zerop", x11) ->
                    (Jit.unify_sync v0 x11)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x12 with
                | `Compound1 ("not", x13) ->
                    (match pl_deref x13 with
                      | `Compound2 ("equal", x14, x15) ->
                          (match Jit.unify_sync v0 x14 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x15 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p1_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
                    Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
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
                          Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x23 with
                | `Compound1 ("not", x24) ->
                    (match pl_deref x24 with
                      | `Compound2 ("lessp", x25, x26) ->
                          (match Jit.unify_sync v1 x25 with (Fail | Slow) as st -> st | Ok ->
                          Jit.unify_sync v0 x26)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p1_c2_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x27, v2) ->
        (((Jit.unify_sync v1 x27), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: lessp(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("lessp", x28, x29) ->
        (match Jit.unify_sync v0 x28 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x29)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p1_c3_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x30) ->
        (((Jit.unify_sync v0 x30), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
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
                    Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x34 with
          | `Compound2 ("lessp", x35, x36) ->
              (match Jit.unify_sync v1 x35 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x36)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c4_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p1_c4_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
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
        let v1 = plFreshVar () in (Jit.bind_checked v ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v1)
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
              Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p1_c5_body v0 v1 ctx cc alt) alt
  else plFail alt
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
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x41) ->
        (Jit.unify_sync v0 x41)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_member(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x42, x43) ->
        (match Jit.unify_sync v1 x42 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x43)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "length" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "reverse" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x119) ->
        (Jit.unify_sync v0 x119)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "reverse" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "length" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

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
                                      let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "cons" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
                                  | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil) in
                                (st, v2, v1, v0))
                            | `V _ as v ->
                                let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
                            | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil) in
                          (st, v3, v2, v1, v0))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in Jit.bind_plain v ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v3, v2, v1, v0)
                      | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v4, v3, v2, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain v ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v4, v3, v2, v1, v0)
                | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v5, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 6 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v1 = plFreeVarWithID (id + 4) and v0 = plFreeVarWithID (id + 5) in Jit.bind_plain v ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v5, v4, v3, v2, v1, v0)
          | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) in Jit.bind_plain v ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v6, v5, v4, v3, v2, v1, v0)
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
              Jit.bind_checked v ((pl_callable "length" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "length" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| (`Int (Z.of_int (6)) : plTerm); ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "plus" [| (`Int (Z.of_int (6)) : plTerm); ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok128 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); ok128 ()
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
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Atom "zero" : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Atom "zero" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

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
              Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x131 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x132 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok133 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok133 ()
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
              Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_nil x136 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x137 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; (`Atom "zero" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
              Jit.bind_checked v ((pl_callable "nth" [| v1; v2 |]) :> plTerm)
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
                          Jit.bind_checked v ((pl_callable "length" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "length" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "boyer_difference" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); p13_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1)) then ok147 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok147 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a2 (`Atom "zero" : plTerm) alt
  then flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt
  else plFail alt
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
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); p13_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Atom "zero" : plTerm) alt
  then flush_wakeups (fun alt -> p13_c1_body v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then p13_c2_body v1 v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); p13_c2_body v1 v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Atom "zero" : plTerm) alt
  then flush_wakeups (fun alt -> p13_c2_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: zero *)
  (match pl_deref a2 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 (`Atom "zero" : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
  match !pending_wakeups with _ :: _ -> p16_t2 k285 0 a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let cands = Jit.clause_candidates k284 [| pl_deref a1; pl_deref a2 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p16_t0 cands 0 v a0 a1 a2 ctx cc alt)
  | #is_var -> (let cands = Jit.clause_candidates k284 [| pl_deref a1; pl_deref a2 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p16_t1 cands 0 a0 a1 a2 ctx cc alt)
  | `Atom s -> (match s with "zero" -> p16_c2_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("boyer_difference", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("flatten", 1) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("greatest_factor", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("lessp", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("plus", 2) -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("times", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)
(* long candidate lists: one choicepoint closure of constant size per clause *)
and p16_t0 (cands:int array) i v a0 a1 a2 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p16_t0 cands (i + 1) v a0 a1 a2 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p16_c0 a0 a1 a2 ctx cc alt
  | 1 -> p16_c1 a0 a1 a2 ctx cc alt
  | 2 -> (Jit.bind_plain v (`Atom "zero" : plTerm); p16_c2_k a0 a1 a2 ctx cc alt)
  | 3 -> p16_c3 a0 a1 a2 ctx cc alt
  | 4 -> p16_c4 a0 a1 a2 ctx cc alt
  | 5 -> p16_c5 a0 a1 a2 ctx cc alt
  | 6 -> p16_c6 a0 a1 a2 ctx cc alt
  | 7 -> p16_c7 a0 a1 a2 ctx cc alt
  | 8 -> p16_c8 a0 a1 a2 ctx cc alt
  | 9 -> p16_c9 a0 a1 a2 ctx cc alt
  | 10 -> p16_c10 a0 a1 a2 ctx cc alt
  | 11 -> p16_c11 a0 a1 a2 ctx cc alt
  | 12 -> p16_c12 a0 a1 a2 ctx cc alt
  | 13 -> p16_c13 a0 a1 a2 ctx cc alt
  | _ -> assert false
and p16_t1 (cands:int array) i a0 a1 a2 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p16_t1 cands (i + 1) a0 a1 a2 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p16_c0 a0 a1 a2 ctx cc alt
  | 1 -> p16_c1 a0 a1 a2 ctx cc alt
  | 2 -> p16_c2 a0 a1 a2 ctx cc alt
  | 3 -> p16_c3 a0 a1 a2 ctx cc alt
  | 4 -> p16_c4 a0 a1 a2 ctx cc alt
  | 5 -> p16_c5 a0 a1 a2 ctx cc alt
  | 6 -> p16_c6 a0 a1 a2 ctx cc alt
  | 7 -> p16_c7 a0 a1 a2 ctx cc alt
  | 8 -> p16_c8 a0 a1 a2 ctx cc alt
  | 9 -> p16_c9 a0 a1 a2 ctx cc alt
  | 10 -> p16_c10 a0 a1 a2 ctx cc alt
  | 11 -> p16_c11 a0 a1 a2 ctx cc alt
  | 12 -> p16_c12 a0 a1 a2 ctx cc alt
  | 13 -> p16_c13 a0 a1 a2 ctx cc alt
  | _ -> assert false
and p16_t2 (cands:int array) i a0 a1 a2 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p16_t2 cands (i + 1) a0 a1 a2 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p16_c0_slow a0 a1 a2 ctx cc alt
  | 1 -> p16_c1_slow a0 a1 a2 ctx cc alt
  | 2 -> p16_c2_slow a0 a1 a2 ctx cc alt
  | 3 -> p16_c3_slow a0 a1 a2 ctx cc alt
  | 4 -> p16_c4_slow a0 a1 a2 ctx cc alt
  | 5 -> p16_c5_slow a0 a1 a2 ctx cc alt
  | 6 -> p16_c6_slow a0 a1 a2 ctx cc alt
  | 7 -> p16_c7_slow a0 a1 a2 ctx cc alt
  | 8 -> p16_c8_slow a0 a1 a2 ctx cc alt
  | 9 -> p16_c9_slow a0 a1 a2 ctx cc alt
  | 10 -> p16_c10_slow a0 a1 a2 ctx cc alt
  | 11 -> p16_c11_slow a0 a1 a2 ctx cc alt
  | 12 -> p16_c12_slow a0 a1 a2 ctx cc alt
  | 13 -> p16_c13_slow a0 a1 a2 ctx cc alt
  | _ -> assert false

(* clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zero *)
  let[@local] ok159 () =
  (* arg 3: and(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x155, x157) ->
        (let st = match pl_deref x155 with
          | `Compound1 ("zerop", x156) ->
              (Jit.unify_sync v1 x156)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x157 with
          | `Compound1 ("zerop", x158) ->
              (Jit.unify_sync v0 x158)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c0_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok159 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); ok159 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Atom "zero" : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x160, v2) ->
        (((Jit.unify_sync v1 x160), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: equal(fix(V0),fix(V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x161, x163) ->
        (let st = match pl_deref x161 with
          | `Compound1 ("fix", x162) ->
              (Jit.unify_sync v0 x162)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x163 with
          | `Compound1 ("fix", x164) ->
              (Jit.unify_sync v2 x164)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "fix" [| v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: zero *)
  let[@local] ok168 () =
  (* arg 2: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x165) ->
        (match pl_deref x165 with
          | `Compound2 ("lessp", x166, x167) ->
              (match Jit.unify_sync v0 x166 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x167)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c2_body v1 v0 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok168 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); ok168 ()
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x169) ->
        (match pl_deref x169 with
          | `Compound2 ("lessp", x170, x171) ->
              (match Jit.unify_sync v0 x170 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x171)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Atom "zero" : plTerm) alt
     && Jit.unify_b a1 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c2_body v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound2 ("boyer_difference", x172, v1) ->
        (((Jit.unify_sync v0 x172), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked v ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(numberp(V0),and(or(equal(V0,zero),zerop(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x173, x175) ->
        (let st = match pl_deref x173 with
          | `Compound1 ("numberp", x174) ->
              (Jit.unify_sync v0 x174)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x175 with
          | `Compound1 ("and", x176) ->
              (match pl_deref x176 with
                | `Compound2 ("or", x177, x180) ->
                    (let st = match pl_deref x177 with
                      | `Compound2 ("equal", x178, x179) ->
                          (match Jit.unify_sync v0 x178 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_atom x179 (`Atom "zero" : plTerm) "zero")
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x180 with
                      | `Compound1 ("zerop", x181) ->
                          (Jit.unify_sync v1 x181)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c3_body v0 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zero *)
  let[@local] ok186 () =
  (* arg 3: or(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x182, x184) ->
        (let st = match pl_deref x182 with
          | `Compound1 ("zerop", x183) ->
              (Jit.unify_sync v1 x183)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x184 with
          | `Compound1 ("zerop", x185) ->
              (Jit.unify_sync v0 x185)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c4_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok186 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); ok186 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Atom "zero" : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c4_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("append", x187, v2) ->
        (((Jit.unify_sync v1 x187), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "append" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: equal(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x188, x189) ->
        (match Jit.unify_sync v0 x188 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x189)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "equal" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c5_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "append" [| v1; v2 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "equal" [| v0; v2 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c5_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "flatten" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: cons(V1,[]) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("cons", v1, x190) ->
        (((Jit.match_nil x190), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(nlistp(V0),equal(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x191, x193) ->
        (let st = match pl_deref x191 with
          | `Compound1 ("nlistp", x192) ->
              (Jit.unify_sync v0 x192)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "nlistp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nlistp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x193 with
          | `Compound2 ("equal", x194, x195) ->
              (match Jit.unify_sync v0 x194 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x195)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c6_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "flatten" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c6_body v0 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zero *)
  let[@local] ok205 () =
  (* arg 3: and(or(zerop(V0),equal(V0,1)),equal(V1,zero)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x196, x202) ->
        (let st = match pl_deref x196 with
          | `Compound2 ("or", x197, x199) ->
              (let st = match pl_deref x197 with
                | `Compound1 ("zerop", x198) ->
                    (Jit.unify_sync v0 x198)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x199 with
                | `Compound2 ("equal", x200, x201) ->
                    (match Jit.unify_sync v0 x200 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_small_int x201 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x202 with
          | `Compound2 ("equal", x203, x204) ->
              (match Jit.unify_sync v1 x203 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x204 (`Atom "zero" : plTerm) "zero")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c7_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "zero" || Stdlib.String.equal a "zero" then ok205 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); ok205 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Atom "zero" : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c7_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 1 *)
  let[@local] ok208 () =
  (* arg 3: equal(V1,1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x206, x207) ->
        (match Jit.unify_sync v1 x206 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_small_int x207 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c8_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1)) then ok208 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok208 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c8_body v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound2 ("times", v1, x209) ->
        (((Jit.unify_sync v0 x209), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked v ((pl_callable "times" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: and(numberp(V0),or(equal(V0,zero),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x210, x212) ->
        (let st = match pl_deref x210 with
          | `Compound1 ("numberp", x211) ->
              (Jit.unify_sync v0 x211)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x212 with
          | `Compound2 ("or", x213, x216) ->
              (let st = match pl_deref x213 with
                | `Compound2 ("equal", x214, x215) ->
                    (match Jit.unify_sync v0 x214 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom x215 (`Atom "zero" : plTerm) "zero")
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x216 with
                | `Compound2 ("equal", x217, x218) ->
                    (match Jit.unify_sync v1 x217 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_small_int x218 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c9_body v0 v1 ctx cc alt) alt
  else plFail alt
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
    | `Compound2 ("times", x219, v1) ->
        (((Jit.unify_sync v0 x219), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked v ((pl_callable "times" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: or(equal(V0,zero),and(numberp(V0),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x220, x223) ->
        (let st = match pl_deref x220 with
          | `Compound2 ("equal", x221, x222) ->
              (match Jit.unify_sync v0 x221 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x222 (`Atom "zero" : plTerm) "zero")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x223 with
          | `Compound2 ("and", x224, x226) ->
              (let st = match pl_deref x224 with
                | `Compound1 ("numberp", x225) ->
                    (Jit.unify_sync v0 x225)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x226 with
                | `Compound2 ("equal", x227, x228) ->
                    (match Jit.unify_sync v1 x227 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_small_int x228 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c10_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "times" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c10_body v0 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 1 *)
  let[@local] ok253 () =
  (* arg 3: and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero)))))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x229, x233) ->
        (let st = match pl_deref x229 with
          | `Compound1 ("not", x230) ->
              (match pl_deref x230 with
                | `Compound2 ("equal", x231, x232) ->
                    (match Jit.unify_sync v1 x231 with (Fail | Slow) as st -> st | Ok ->
                    Jit.match_atom x232 (`Atom "zero" : plTerm) "zero")
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x233 with
          | `Compound2 ("and", x234, x238) ->
              (let st = match pl_deref x234 with
                | `Compound1 ("not", x235) ->
                    (match pl_deref x235 with
                      | `Compound2 ("equal", x236, x237) ->
                          (match Jit.unify_sync v0 x236 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_atom x237 (`Atom "zero" : plTerm) "zero")
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x238 with
                | `Compound2 ("and", x239, x241) ->
                    (let st = match pl_deref x239 with
                      | `Compound1 ("numberp", x240) ->
                          (Jit.unify_sync v1 x240)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "numberp" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x241 with
                      | `Compound2 ("and", x242, x244) ->
                          (let st = match pl_deref x242 with
                            | `Compound1 ("numberp", x243) ->
                                (Jit.unify_sync v0 x243)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "numberp" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          match pl_deref x244 with
                            | `Compound2 ("and", x245, x249) ->
                                (let st = match pl_deref x245 with
                                  | `Compound2 ("equal", x246, x248) ->
                                      (let st = match pl_deref x246 with
                                        | `Compound1 ("decr", x247) ->
                                            (Jit.unify_sync v1 x247)
                                        | `V _ as v ->
                                            Jit.bind_checked v ((pl_callable "decr" [| v1 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      Jit.match_atom x248 (`Atom "zero" : plTerm) "zero")
                                  | `V _ as v ->
                                      Jit.bind_checked v ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                match pl_deref x249 with
                                  | `Compound2 ("equal", x250, x252) ->
                                      (let st = match pl_deref x250 with
                                        | `Compound1 ("decr", x251) ->
                                            (Jit.unify_sync v0 x251)
                                        | `V _ as v ->
                                            Jit.bind_checked v ((pl_callable "decr" [| v0 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      Jit.match_atom x252 (`Atom "zero" : plTerm) "zero")
                                  | `V _ as v ->
                                      Jit.bind_checked v ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "and" 2)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "and" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "and" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c11_body v1 v0 ctx cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1)) then ok253 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok253 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c11_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: boyer_difference(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, x254) ->
        (((Jit.unify_sync v0 x254), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2)))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x255 = xs.(0) in let x258 = xs.(1) in let x262 = xs.(2) in
        let st = match pl_deref x255 with
          | `Compound2 ("lessp", x256, x257) ->
              (match Jit.unify_sync v1 x256 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x257)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x258 with
          | `Compound1 ("not", x259) ->
              (match pl_deref x259 with
                | `Compound2 ("lessp", x260, x261) ->
                    (match Jit.unify_sync v0 x260 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v2 x261)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x262 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x263 = xs.(0) in let x266 = xs.(1) in let x270 = xs.(2) in
              let st = match pl_deref x263 with
                | `Compound2 ("lessp", x264, x265) ->
                    (match Jit.unify_sync v2 x264 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x265)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "lessp" [| v2; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x266 with
                | `Compound1 ("not", x267) ->
                    (match pl_deref x267 with
                      | `Compound2 ("lessp", x268, x269) ->
                          (match Jit.unify_sync v0 x268 with (Fail | Slow) as st -> st | Ok ->
                          Jit.unify_sync v1 x269)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x270 with
                | `Compound2 ("equal", x271, x273) ->
                    (let st = match pl_deref x271 with
                      | `Compound1 ("fix", x272) ->
                          (Jit.unify_sync v1 x272)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "fix" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x273 with
                      | `Compound1 ("fix", x274) ->
                          (Jit.unify_sync v2 x274)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "fix" [| v2 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p16_c12_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p16_c12_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(lessp(V1,V0),equal(t,V2),equal(f,V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x275 = xs.(0) in let x278 = xs.(1) in let x281 = xs.(2) in
        let st = match pl_deref x275 with
          | `Compound2 ("lessp", x276, x277) ->
              (match Jit.unify_sync v1 x276 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x277)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x278 with
          | `Compound2 ("equal", x279, x280) ->
              (match Jit.match_atom x279 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x280)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| (`Atom "t" : plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x281 with
          | `Compound2 ("equal", x282, x283) ->
              (match Jit.match_atom x282 (`Atom "f" : plTerm) "f" with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x283)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| (`Atom "f" : plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "t" : plTerm); v2 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "f" : plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "t" : plTerm); v2 |]) :> plTerm); ((pl_callable "equal" [| (`Atom "f" : plTerm); v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
    | `Compound2 ("gcd", x286, x287) ->
        (match Jit.unify_sync v1 x286 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x287)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "gcd" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "gcd" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p17_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "gcd" [| v1; v0 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x288) ->
        (((Jit.unify_sync v0 x288), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: times(V0,gcd(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x289, x290) ->
        (match Jit.unify_sync v0 x289 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x290 with
          | `Compound2 ("gcd", x291, x292) ->
              (match Jit.unify_sync v1 x291 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x292)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "gcd" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "gcd" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
    | `Compound1 ("plus_tree", x293) ->
        (match pl_deref x293 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x294, x298) ->
        (let st = match pl_deref x294 with
          | `Compound2 ("meaning", x295, x297) ->
              (let st = match pl_deref x295 with
                | `Compound1 ("plus_tree", x296) ->
                    (Jit.unify_sync v1 x296)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "plus_tree" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x297)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x298 with
          | `Compound2 ("meaning", x299, x301) ->
              (let st = match pl_deref x299 with
                | `Compound1 ("plus_tree", x300) ->
                    (Jit.unify_sync v0 x300)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x301)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p18_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p18_c0_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus_tree(plus_fringe(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x302) ->
        (match pl_deref x302 with
          | `Compound1 ("plus_fringe", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "plus_fringe" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "plus_fringe" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: fix(meaning(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x303) ->
        (match pl_deref x303 with
          | `Compound2 ("meaning", x304, x305) ->
              (match Jit.unify_sync v0 x304 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x305)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "meaning" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p18_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p18_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus_tree(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x306) ->
        (match pl_deref x306 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x307 = xs.(0) in let x310 = xs.(1) in let x318 = xs.(2) in
        let st = match pl_deref x307 with
          | `Compound2 ("boyer_member", x308, x309) ->
              (match Jit.unify_sync v1 x308 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x309)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x310 with
          | `Compound2 ("boyer_difference", x311, x315) ->
              (let st = match pl_deref x311 with
                | `Compound2 ("meaning", x312, x314) ->
                    (let st = match pl_deref x312 with
                      | `Compound1 ("plus_tree", x313) ->
                          (Jit.unify_sync v0 x313)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "plus_tree" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v2 x314)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x315 with
                | `Compound2 ("meaning", x316, x317) ->
                    (match Jit.unify_sync v1 x316 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v2 x317)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "meaning" [| v1; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_difference" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x318 with
          | `Compound2 ("meaning", x319, x321) ->
              (let st = match pl_deref x319 with
                | `Compound1 ("plus_tree", x320) ->
                    (Jit.unify_sync v0 x320)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x321)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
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
              Jit.bind_checked v ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x47 with
          | `Compound2 ("exp", x48, x49) ->
              (match Jit.unify_sync v0 x48 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x49)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "exp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p2_c0_body v0 v2 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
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
              Jit.bind_checked v ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x53)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "times" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
   | `V _ as v -> Jit.bind_plain v (`Atom "zero" : plTerm); p20_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Atom "zero" : plTerm) alt
  then flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x555) ->
        (Jit.unify_sync v0 x555)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "fix" [| v0 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x556) ->
        (Jit.unify_sync v1 x556)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 ((pl_callable "fix" [| v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p20_c2_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x557, v2) ->
        (((Jit.unify_sync v1 x557), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_difference(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x558, x559) ->
        (match Jit.unify_sync v0 x558 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 x559)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p20_c3_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: plus(V2,plus(V1,V0)) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v2, x560) ->
        (let st, v1, v0 = match pl_deref x560 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(V2,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x561, x562) ->
        (match Jit.unify_sync v2 x561 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x562)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| v2; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c4_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "plus" [| v2; v0 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p20_c4_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: add1(plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x563) ->
        (match pl_deref x563 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: add1(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("add1", x564) ->
        (Jit.unify_sync v1 x564)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "add1" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "add1" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 ((pl_callable "add1" [| v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p20_c5_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c5_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: add1(add1(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x565) ->
        (match pl_deref x565 with
          | `Compound1 ("add1", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "add1" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: 2 *)
  let[@local] ok567 () =
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x566) ->
        (Jit.unify_sync v0 x566)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2)) then ok567 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); ok567 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (2)) : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "fix" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: plus(times(V0,V2),times(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x590, x593) ->
        (let st = match pl_deref x590 with
          | `Compound2 ("times", x591, x592) ->
              (match Jit.unify_sync v0 x591 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x592)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x593 with
          | `Compound2 ("times", x594, x595) ->
              (match Jit.unify_sync v0 x594 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x595)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p22_c0_body v0 v2 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: times(V1,times(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x596, x597) ->
        (match Jit.unify_sync v1 x596 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x597 with
          | `Compound2 ("times", x598, x599) ->
              (match Jit.unify_sync v0 x598 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x599)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p22_c1_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_difference(times(V2,V0),times(V1,V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x600, x603) ->
        (let st = match pl_deref x600 with
          | `Compound2 ("times", x601, x602) ->
              (match Jit.unify_sync v2 x601 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x602)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times" [| v2; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x603 with
          | `Compound2 ("times", x604, x605) ->
              (match Jit.unify_sync v1 x604 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x605)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p22_c2_body v0 v2 v1 ctx cc alt) alt
  else plFail alt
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
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: if(numberp(V1),plus(V0,times(V0,V1)),fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x606 = xs.(0) in let x608 = xs.(1) in let x613 = xs.(2) in
        let st = match pl_deref x606 with
          | `Compound1 ("numberp", x607) ->
              (Jit.unify_sync v1 x607)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x608 with
          | `Compound2 ("plus", x609, x610) ->
              (match Jit.unify_sync v0 x609 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x610 with
                | `Compound2 ("times", x611, x612) ->
                    (match Jit.unify_sync v0 x611 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x612)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "times" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "times" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x613 with
          | `Compound1 ("fix", x614) ->
              (Jit.unify_sync v0 x614)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "add1" [| v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
    | `Compound2 ("append", x616, x618) ->
        (let st = match pl_deref x616 with
          | `Compound1 ("reverse", x617) ->
              (Jit.unify_sync v0 x617)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x618)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p24_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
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
  let[@local] ok620 () =
  (* arg 3: reverse(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("reverse", x619) ->
        (Jit.unify_sync v0 x619)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "reverse" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok620 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok620 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_nil_b a1 alt
     && Jit.unify_b a2 ((pl_callable "reverse" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
              Jit.bind_checked v ((pl_callable "plus" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p3_c0_body v1 v0 v2 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
              Jit.bind_checked v ((pl_callable "quotient" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x62) ->
        (Jit.unify_sync v1 x62)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "fix" [| v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p3_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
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
              Jit.bind_checked v ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x65 with
          | `Compound1 ("add1", x66) ->
              (match pl_deref x66 with
                | `Compound2 ("plus", x67, x68) ->
                    (match Jit.unify_sync v0 x67 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x68)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "plus" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x69 with
          | `Compound1 ("add1", x70) ->
              (Jit.unify_sync v0 x70)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "add1" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "add1" [| v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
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
              Jit.bind_checked v ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x74 with
          | `Compound2 ("boyer_member", x75, x76) ->
              (match Jit.unify_sync v0 x75 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x76)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "append" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p5_c0_body v0 v2 v1 ctx cc alt) alt
  else plFail alt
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
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "reverse" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: boyer_member(V0,V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x77, x78) ->
        (match Jit.unify_sync v0 x77 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x78)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "reverse" [| v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "intersect" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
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
              Jit.bind_checked v ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x82 with
          | `Compound2 ("boyer_member", x83, x84) ->
              (match Jit.unify_sync v0 x83 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x84)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 ((pl_callable "intersect" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a2 ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
              let v0 = plFreshVar () in (Jit.bind_checked v ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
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
              Jit.bind_checked v ((pl_callable "quotient" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2)) then ok91 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2)) : plTerm); ok91 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (2)) : plTerm) alt
     && Jit.unify_b a2 ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
              Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x94 (`Atom "zero" : plTerm) "zero" with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x95 with
          | `Compound1 ("fix", x96) ->
              (Jit.unify_sync v0 x96)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); (`Atom "zero" : plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
        let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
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
              Jit.bind_checked v ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "power_eval" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 x101)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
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
        Jit.bind_checked v ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 ((pl_callable "fix" [| v1 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p8_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain v ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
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
                    Jit.bind_checked v ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x108 with
                | `Compound2 ("power_eval", x109, x110) ->
                    (match Jit.unify_sync v1 x109 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v3 x110)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm) alt
     && Jit.unify_b a1 v3 alt
     && Jit.unify_b a2 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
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
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x112 with
          | `Compound2 ("power_rep", v2, x113) ->
              (((Jit.unify_sync v0 x113), v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atom x114 (`Atom "zero" : plTerm) "zero" with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        ((Jit.unify_sync v0 x115), v1, v0, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); (`Atom "zero" : plTerm); v0 |]) :> plTerm); (Ok, v1, v0, v2)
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
        Jit.bind_checked v ((pl_callable "plus" [| v1; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); (`Atom "zero" : plTerm); v0 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
  match !pending_wakeups with _ :: _ -> p19_t1 k554 0 a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> (let cands = Jit.clause_candidates k553 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p19_t0 cands 0 a0 a1 ctx cc alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("and", 2) -> p19_c0 a0 a1 ctx cc alt | ("append", 2) -> p19_c1 a0 a1 ctx cc alt | ("assignment", 2) -> p19_c2 a0 a1 ctx cc alt | ("assume_false", 2) -> p19_c3 a0 a1 ctx cc alt | ("assume_true", 2) -> p19_c4 a0 a1 ctx cc alt | ("boolean", 1) -> p19_c5 a0 a1 ctx cc alt | ("boyer_difference", 2) -> p19_c10 a0 a1 ctx cc alt | ("boyer_member", 2) -> p19_c37 a0 a1 ctx cc alt | ("car", 1) -> p19_c6 a0 a1 ctx cc alt | ("compile", 1) -> p19_c7 a0 a1 ctx cc alt | ("count_list", 2) -> p19_c8 a0 a1 ctx cc alt | ("countps_", 2) -> p19_c9 a0 a1 ctx cc alt | ("divides", 2) -> p19_c11 a0 a1 ctx cc alt | ("dsort", 1) -> p19_c12 a0 a1 ctx cc alt | ("eqp", 2) -> p19_c13 a0 a1 ctx cc alt | ("equal", 2) -> p19_c14 a0 a1 ctx cc alt | ("even1", 1) -> p19_c15 a0 a1 ctx cc alt | ("exec", 3) -> p19_c16 a0 a1 ctx cc alt | ("exp", 2) -> p19_c17 a0 a1 ctx cc alt | ("fact_", 1) -> p19_c18 a0 a1 ctx cc alt | ("falsify", 1) -> p19_c19 a0 a1 ctx cc alt | ("fix", 1) -> p19_c20 a0 a1 ctx cc alt | ("flatten", 1) -> p19_c21 a0 a1 ctx cc alt | ("gcd", 2) -> p19_c22 a0 a1 ctx cc alt | ("get", 2) -> p19_c23 a0 a1 ctx cc alt | ("greatereqp", 2) -> p19_c24 a0 a1 ctx cc alt | ("greatereqpr", 2) -> p19_c25 a0 a1 ctx cc alt | ("greaterp", 2) -> p19_c26 a0 a1 ctx cc alt | ("if", 3) -> p19_c27 a0 a1 ctx cc alt | ("iff", 2) -> p19_c28 a0 a1 ctx cc alt | ("implies", 2) -> p19_c29 a0 a1 ctx cc alt | ("last", 1) -> p19_c30 a0 a1 ctx cc alt | ("length", 1) -> p19_c31 a0 a1 ctx cc alt | ("lesseqp", 2) -> p19_c32 a0 a1 ctx cc alt | ("lessp", 2) -> p19_c33 a0 a1 ctx cc alt | ("listp", 1) -> p19_c34 a0 a1 ctx cc alt | ("mc_flatten", 2) -> p19_c35 a0 a1 ctx cc alt | ("meaning", 2) -> p19_c36 a0 a1 ctx cc alt | ("not", 1) -> p19_c38 a0 a1 ctx cc alt | ("nth", 2) -> p19_c39 a0 a1 ctx cc alt | ("numberp", 1) -> p19_c40 a0 a1 ctx cc alt | ("or", 2) -> p19_c41 a0 a1 ctx cc alt | ("plus", 2) -> p19_c42 a0 a1 ctx cc alt | ("power_eval", 2) -> p19_c43 a0 a1 ctx cc alt | ("prime", 1) -> p19_c44 a0 a1 ctx cc alt | ("prime_list", 1) -> p19_c45 a0 a1 ctx cc alt | ("quotient", 2) -> p19_c46 a0 a1 ctx cc alt | ("remainder", 2) -> p19_c47 a0 a1 ctx cc alt | ("reverse", 1) -> p19_c49 a0 a1 ctx cc alt | ("reverse_", 1) -> p19_c48 a0 a1 ctx cc alt | ("reverse_loop", 2) -> p19_c50 a0 a1 ctx cc alt | ("samefringe", 2) -> p19_c51 a0 a1 ctx cc alt | ("sigma", 2) -> p19_c52 a0 a1 ctx cc alt | ("sort2", 1) -> p19_c53 a0 a1 ctx cc alt | ("tautology_checker", 1) -> p19_c54 a0 a1 ctx cc alt | ("times", 2) -> p19_c55 a0 a1 ctx cc alt | ("times_list", 1) -> p19_c56 a0 a1 ctx cc alt | ("value", 2) -> p19_c57 a0 a1 ctx cc alt | ("zerop", 1) -> p19_c58 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt
(* long candidate lists: one choicepoint closure of constant size per clause *)
and p19_t0 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p19_t0 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p19_c0 a0 a1 ctx cc alt
  | 1 -> p19_c1 a0 a1 ctx cc alt
  | 2 -> p19_c2 a0 a1 ctx cc alt
  | 3 -> p19_c3 a0 a1 ctx cc alt
  | 4 -> p19_c4 a0 a1 ctx cc alt
  | 5 -> p19_c5 a0 a1 ctx cc alt
  | 6 -> p19_c6 a0 a1 ctx cc alt
  | 7 -> p19_c7 a0 a1 ctx cc alt
  | 8 -> p19_c8 a0 a1 ctx cc alt
  | 9 -> p19_c9 a0 a1 ctx cc alt
  | 10 -> p19_c10 a0 a1 ctx cc alt
  | 11 -> p19_c11 a0 a1 ctx cc alt
  | 12 -> p19_c12 a0 a1 ctx cc alt
  | 13 -> p19_c13 a0 a1 ctx cc alt
  | 14 -> p19_c14 a0 a1 ctx cc alt
  | 15 -> p19_c15 a0 a1 ctx cc alt
  | 16 -> p19_c16 a0 a1 ctx cc alt
  | 17 -> p19_c17 a0 a1 ctx cc alt
  | 18 -> p19_c18 a0 a1 ctx cc alt
  | 19 -> p19_c19 a0 a1 ctx cc alt
  | 20 -> p19_c20 a0 a1 ctx cc alt
  | 21 -> p19_c21 a0 a1 ctx cc alt
  | 22 -> p19_c22 a0 a1 ctx cc alt
  | 23 -> p19_c23 a0 a1 ctx cc alt
  | 24 -> p19_c24 a0 a1 ctx cc alt
  | 25 -> p19_c25 a0 a1 ctx cc alt
  | 26 -> p19_c26 a0 a1 ctx cc alt
  | 27 -> p19_c27 a0 a1 ctx cc alt
  | 28 -> p19_c28 a0 a1 ctx cc alt
  | 29 -> p19_c29 a0 a1 ctx cc alt
  | 30 -> p19_c30 a0 a1 ctx cc alt
  | 31 -> p19_c31 a0 a1 ctx cc alt
  | 32 -> p19_c32 a0 a1 ctx cc alt
  | 33 -> p19_c33 a0 a1 ctx cc alt
  | 34 -> p19_c34 a0 a1 ctx cc alt
  | 35 -> p19_c35 a0 a1 ctx cc alt
  | 36 -> p19_c36 a0 a1 ctx cc alt
  | 37 -> p19_c37 a0 a1 ctx cc alt
  | 38 -> p19_c38 a0 a1 ctx cc alt
  | 39 -> p19_c39 a0 a1 ctx cc alt
  | 40 -> p19_c40 a0 a1 ctx cc alt
  | 41 -> p19_c41 a0 a1 ctx cc alt
  | 42 -> p19_c42 a0 a1 ctx cc alt
  | 43 -> p19_c43 a0 a1 ctx cc alt
  | 44 -> p19_c44 a0 a1 ctx cc alt
  | 45 -> p19_c45 a0 a1 ctx cc alt
  | 46 -> p19_c46 a0 a1 ctx cc alt
  | 47 -> p19_c47 a0 a1 ctx cc alt
  | 48 -> p19_c48 a0 a1 ctx cc alt
  | 49 -> p19_c49 a0 a1 ctx cc alt
  | 50 -> p19_c50 a0 a1 ctx cc alt
  | 51 -> p19_c51 a0 a1 ctx cc alt
  | 52 -> p19_c52 a0 a1 ctx cc alt
  | 53 -> p19_c53 a0 a1 ctx cc alt
  | 54 -> p19_c54 a0 a1 ctx cc alt
  | 55 -> p19_c55 a0 a1 ctx cc alt
  | 56 -> p19_c56 a0 a1 ctx cc alt
  | 57 -> p19_c57 a0 a1 ctx cc alt
  | 58 -> p19_c58 a0 a1 ctx cc alt
  | _ -> assert false
and p19_t1 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p19_t1 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p19_c0_slow a0 a1 ctx cc alt
  | 1 -> p19_c1_slow a0 a1 ctx cc alt
  | 2 -> p19_c2_slow a0 a1 ctx cc alt
  | 3 -> p19_c3_slow a0 a1 ctx cc alt
  | 4 -> p19_c4_slow a0 a1 ctx cc alt
  | 5 -> p19_c5_slow a0 a1 ctx cc alt
  | 6 -> p19_c6_slow a0 a1 ctx cc alt
  | 7 -> p19_c7_slow a0 a1 ctx cc alt
  | 8 -> p19_c8_slow a0 a1 ctx cc alt
  | 9 -> p19_c9_slow a0 a1 ctx cc alt
  | 10 -> p19_c10_slow a0 a1 ctx cc alt
  | 11 -> p19_c11_slow a0 a1 ctx cc alt
  | 12 -> p19_c12_slow a0 a1 ctx cc alt
  | 13 -> p19_c13_slow a0 a1 ctx cc alt
  | 14 -> p19_c14_slow a0 a1 ctx cc alt
  | 15 -> p19_c15_slow a0 a1 ctx cc alt
  | 16 -> p19_c16_slow a0 a1 ctx cc alt
  | 17 -> p19_c17_slow a0 a1 ctx cc alt
  | 18 -> p19_c18_slow a0 a1 ctx cc alt
  | 19 -> p19_c19_slow a0 a1 ctx cc alt
  | 20 -> p19_c20_slow a0 a1 ctx cc alt
  | 21 -> p19_c21_slow a0 a1 ctx cc alt
  | 22 -> p19_c22_slow a0 a1 ctx cc alt
  | 23 -> p19_c23_slow a0 a1 ctx cc alt
  | 24 -> p19_c24_slow a0 a1 ctx cc alt
  | 25 -> p19_c25_slow a0 a1 ctx cc alt
  | 26 -> p19_c26_slow a0 a1 ctx cc alt
  | 27 -> p19_c27_slow a0 a1 ctx cc alt
  | 28 -> p19_c28_slow a0 a1 ctx cc alt
  | 29 -> p19_c29_slow a0 a1 ctx cc alt
  | 30 -> p19_c30_slow a0 a1 ctx cc alt
  | 31 -> p19_c31_slow a0 a1 ctx cc alt
  | 32 -> p19_c32_slow a0 a1 ctx cc alt
  | 33 -> p19_c33_slow a0 a1 ctx cc alt
  | 34 -> p19_c34_slow a0 a1 ctx cc alt
  | 35 -> p19_c35_slow a0 a1 ctx cc alt
  | 36 -> p19_c36_slow a0 a1 ctx cc alt
  | 37 -> p19_c37_slow a0 a1 ctx cc alt
  | 38 -> p19_c38_slow a0 a1 ctx cc alt
  | 39 -> p19_c39_slow a0 a1 ctx cc alt
  | 40 -> p19_c40_slow a0 a1 ctx cc alt
  | 41 -> p19_c41_slow a0 a1 ctx cc alt
  | 42 -> p19_c42_slow a0 a1 ctx cc alt
  | 43 -> p19_c43_slow a0 a1 ctx cc alt
  | 44 -> p19_c44_slow a0 a1 ctx cc alt
  | 45 -> p19_c45_slow a0 a1 ctx cc alt
  | 46 -> p19_c46_slow a0 a1 ctx cc alt
  | 47 -> p19_c47_slow a0 a1 ctx cc alt
  | 48 -> p19_c48_slow a0 a1 ctx cc alt
  | 49 -> p19_c49_slow a0 a1 ctx cc alt
  | 50 -> p19_c50_slow a0 a1 ctx cc alt
  | 51 -> p19_c51_slow a0 a1 ctx cc alt
  | 52 -> p19_c52_slow a0 a1 ctx cc alt
  | 53 -> p19_c53_slow a0 a1 ctx cc alt
  | 54 -> p19_c54_slow a0 a1 ctx cc alt
  | 55 -> p19_c55_slow a0 a1 ctx cc alt
  | 56 -> p19_c56_slow a0 a1 ctx cc alt
  | 57 -> p19_c57_slow a0 a1 ctx cc alt
  | 58 -> p19_c58_slow a0 a1 ctx cc alt
  | _ -> assert false

(* clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c0_slow a0 a1 ctx cc alt in
  (* arg 1: and(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("and", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "and" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x322 = xs.(0) in let x323 = xs.(1) in let x327 = xs.(2) in
        match Jit.unify_sync v0 x322 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x323 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x324 = xs.(0) in let x325 = xs.(1) in let x326 = xs.(2) in
              match Jit.unify_sync v1 x324 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atom x325 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x326 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x327 (`Atom "f" : plTerm) "f")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "and" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c1_slow a0 a1 ctx cc alt in
  (* arg 1: append(append(V2,V1),V0) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", x328, v0) ->
        (let st, v2, v1 = match pl_deref x328 with
          | `Compound2 ("append", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(V2,append(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x329, x330) ->
        (match Jit.unify_sync v2 x329 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x330 with
          | `Compound2 ("append", x331, x332) ->
              (match Jit.unify_sync v1 x331 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x332)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "append" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "append" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c2_slow a0 a1 ctx cc alt in
  (* arg 1: assignment(V1,append(V0,V2)) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `Compound2 ("assignment", v1, x333) ->
        (let st, v0, v2 = match pl_deref x333 with
          | `Compound2 ("append", v0, v2) ->
              (Ok, v0, v2)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v0; v2 |]) :> plTerm); (Ok, v0, v2)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        (st, v1, v0, v2))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "assignment" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x334 = xs.(0) in let x337 = xs.(1) in let x340 = xs.(2) in
        let st = match pl_deref x334 with
          | `Compound2 ("assignedp", x335, x336) ->
              (match Jit.unify_sync v1 x335 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x336)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignedp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x337 with
          | `Compound2 ("assignment", x338, x339) ->
              (match Jit.unify_sync v1 x338 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x339)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "assignment" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x340 with
          | `Compound2 ("assignment", x341, x342) ->
              (match Jit.unify_sync v1 x341 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x342)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "assignment" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c3_slow a0 a1 ctx cc alt in
  (* arg 1: assume_false(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_false", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_false" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: cons(cons(V1,f),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x343, x346) ->
        (let st = match pl_deref x343 with
          | `Compound2 ("cons", x344, x345) ->
              (match Jit.unify_sync v1 x344 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x345 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cons" [| v1; (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x346)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "f" : plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "f" : plTerm) |]) :> plTerm); v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c4_slow a0 a1 ctx cc alt in
  (* arg 1: assume_true(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_true", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_true" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: cons(cons(V1,t),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x347, x350) ->
        (let st = match pl_deref x347 with
          | `Compound2 ("cons", x348, x349) ->
              (match Jit.unify_sync v1 x348 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x349 (`Atom "t" : plTerm) "t")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cons" [| v1; (`Atom "t" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x350)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "t" : plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; (`Atom "t" : plTerm) |]) :> plTerm); v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c5_slow a0 a1 ctx cc alt in
  (* arg 1: boolean(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("boolean", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "boolean" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "boolean" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: or(equal(V0,t),equal(V0,f)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x351, x354) ->
        (let st = match pl_deref x351 with
          | `Compound2 ("equal", x352, x353) ->
              (match Jit.unify_sync v0 x352 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x353 (`Atom "t" : plTerm) "t")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "t" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x354 with
          | `Compound2 ("equal", x355, x356) ->
              (match Jit.unify_sync v0 x355 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x356 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "t" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v0; (`Atom "f" : plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "boolean" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "t" : plTerm) |]) :> plTerm); ((pl_callable "equal" [| v0; (`Atom "f" : plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c6_slow a0 a1 ctx cc alt in
  (* arg 1: car(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("car", x357) ->
        (match pl_deref x357 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "car" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(listp(V0),car(flatten(V0)),zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x358 = xs.(0) in let x360 = xs.(1) in let x363 = xs.(2) in
        let st = match pl_deref x358 with
          | `Compound1 ("listp", x359) ->
              (Jit.unify_sync v0 x359)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x360 with
          | `Compound1 ("car", x361) ->
              (match pl_deref x361 with
                | `Compound1 ("flatten", x362) ->
                    (Jit.unify_sync v0 x362)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "car" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x363 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c7_slow a0 a1 ctx cc alt in
  (* arg 1: compile(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("compile", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "compile" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compile" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: reverse(codegen(optimize(V0),[])) *)
  let st = match pl_deref a1 with
    | `Compound1 ("reverse", x364) ->
        (match pl_deref x364 with
          | `Compound2 ("codegen", x365, x367) ->
              (let st = match pl_deref x365 with
                | `Compound1 ("optimize", x366) ->
                    (Jit.unify_sync v0 x366)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "optimize" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "optimize" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_nil x367)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "codegen" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "compile" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c8_slow a0 a1 ctx cc alt in
  (* arg 1: count_list(V1,sort_lp(V2,V0)) *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | `Compound2 ("count_list", v1, x368) ->
        (let st, v2, v0 = match pl_deref x368 with
          | `Compound2 ("sort_lp", v2, v0) ->
              (Ok, v2, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm); (Ok, v2, v0)
          | t -> (Jit.compound_mismatch t "sort_lp" 2, Jit.nil, Jit.nil) in
        (st, v1, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v2, v0)
    | t -> (Jit.compound_mismatch t "count_list" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: plus(count_list(V1,V2),count_list(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x369, x372) ->
        (let st = match pl_deref x369 with
          | `Compound2 ("count_list", x370, x371) ->
              (match Jit.unify_sync v1 x370 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x371)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "count_list" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x372 with
          | `Compound2 ("count_list", x373, x374) ->
              (match Jit.unify_sync v1 x373 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x374)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "count_list" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c9 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c9_slow a0 a1 ctx cc alt in
  (* arg 1: countps_(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("countps_", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "countps_" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "countps_" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: countps_loop(V0,V1,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("countps_loop", xs) when Array.length xs = 3 ->
        (let x375 = xs.(0) in let x376 = xs.(1) in let x377 = xs.(2) in
        match Jit.unify_sync v0 x375 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x376 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x377 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "countps_loop" [| v0; v1; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "countps_loop" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "countps_" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "countps_loop" [| v0; v1; (`Atom "zero" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c10 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c10_slow a0 a1 ctx cc alt in
  (* arg 1: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c10_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c10_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "divides" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "divides" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: zerop(remainder(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("zerop", x378) ->
        (match pl_deref x378 with
          | `Compound2 ("remainder", x379, x380) ->
              (match Jit.unify_sync v1 x379 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x380)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "remainder" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "remainder" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "zerop" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "divides" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 12:  equal(dsort(V0),sort2(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c12 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c12_slow a0 a1 ctx cc alt in
  (* arg 1: dsort(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("dsort", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "dsort" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "dsort" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: sort2(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("sort2", x381) ->
        (Jit.unify_sync v0 x381)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "sort2" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "sort2" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "dsort" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "sort2" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c13 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c13_slow a0 a1 ctx cc alt in
  (* arg 1: eqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("eqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "eqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: equal(fix(V1),fix(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x382, x384) ->
        (let st = match pl_deref x382 with
          | `Compound1 ("fix", x383) ->
              (Jit.unify_sync v1 x383)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "fix" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x384 with
          | `Compound1 ("fix", x385) ->
              (Jit.unify_sync v0 x385)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "eqp" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c14 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c14_slow a0 a1 ctx cc alt in
  (* arg 1: equal(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("equal", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "equal" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "equal" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c14_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "equal" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c14_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "even1" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "even1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(zerop(V0),t,odd(decr(V0))) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x386 = xs.(0) in let x388 = xs.(1) in let x389 = xs.(2) in
        let st = match pl_deref x386 with
          | `Compound1 ("zerop", x387) ->
              (Jit.unify_sync v0 x387)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x388 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x389 with
          | `Compound1 ("odd", x390) ->
              (match pl_deref x390 with
                | `Compound1 ("decr", x391) ->
                    (Jit.unify_sync v0 x391)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "decr" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "decr" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "odd" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); (`Atom "t" : plTerm); ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "even1" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); (`Atom "t" : plTerm); ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c16 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c16_slow a0 a1 ctx cc alt in
  (* arg 1: exec(append(V1,V0),V2,V3) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x392 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v1, v0 = match pl_deref x392 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        (st, v1, v0, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain v ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "exec" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: exec(V0,exec(V1,V2,V3),V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x393 = xs.(0) in let x394 = xs.(1) in let x398 = xs.(2) in
        match Jit.unify_sync v0 x393 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x394 with
          | `CompoundN ("exec", xs) when Array.length xs = 3 ->
              (let x395 = xs.(0) in let x396 = xs.(1) in let x397 = xs.(2) in
              match Jit.unify_sync v1 x395 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x396 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x397)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exec" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v3 x398)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exec" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c17 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c17_slow a0 a1 ctx cc alt in
  (* arg 1: exp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("exp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "exp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "exp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c17_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "exp" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c17_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "fact_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fact_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: fact_loop(V0,1) *)
  let st = match pl_deref a1 with
    | `Compound2 ("fact_loop", x399, x400) ->
        (match Jit.unify_sync v0 x399 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_small_int x400 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "fact_loop" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fact_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c18_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "fact_" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "fact_loop" [| v0; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c19 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c19_slow a0 a1 ctx cc alt in
  (* arg 1: falsify(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("falsify", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "falsify" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "falsify" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: falsify1(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("falsify1", x401, x403) ->
        (let st = match pl_deref x401 with
          | `Compound1 ("normalize", x402) ->
              (Jit.unify_sync v0 x402)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil x403)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "falsify1" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c19_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "falsify" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c20 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c20_slow a0 a1 ctx cc alt in
  (* arg 1: fix(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fix", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "fix" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fix" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(numberp(V0),V0,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x404 = xs.(0) in let x406 = xs.(1) in let x407 = xs.(2) in
        let st = match pl_deref x404 with
          | `Compound1 ("numberp", x405) ->
              (Jit.unify_sync v0 x405)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x406 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x407 (`Atom "zero" : plTerm) "zero")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; (`Atom "zero" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c20_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "fix" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; (`Atom "zero" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c21 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c21_slow a0 a1 ctx cc alt in
  (* arg 1: flatten(cdr(gopher(V0))) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", x408) ->
        (match pl_deref x408 with
          | `Compound1 ("cdr", x409) ->
              (match pl_deref x409 with
                | `Compound1 ("gopher", v0) ->
                    (Ok, v0)
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
                | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "cdr" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(listp(V0),cdr(flatten(V0)),cons(zero,[])) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x410 = xs.(0) in let x412 = xs.(1) in let x415 = xs.(2) in
        let st = match pl_deref x410 with
          | `Compound1 ("listp", x411) ->
              (Jit.unify_sync v0 x411)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x412 with
          | `Compound1 ("cdr", x413) ->
              (match pl_deref x413 with
                | `Compound1 ("flatten", x414) ->
                    (Jit.unify_sync v0 x414)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cdr" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_ground x415 k416)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k416 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c21_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k416 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c22 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c22_slow a0 a1 ctx cc alt in
  (* arg 1: gcd(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("gcd", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "gcd" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "gcd" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c22_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c22_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "gcd" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c22_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound2 ("get", v1, x417) ->
        (let st, v0, v2, v3 = match pl_deref x417 with
          | `CompoundN ("set", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
              (Ok, v0, v2, v3)
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm); (Ok, v0, v2, v3)
          | t -> (Jit.compound_mismatch t "set" 3, Jit.nil, Jit.nil, Jit.nil) in
        (st, v1, v0, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain v ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(eqp(V1,V0),V2,get(V1,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x418 = xs.(0) in let x421 = xs.(1) in let x422 = xs.(2) in
        let st = match pl_deref x418 with
          | `Compound2 ("eqp", x419, x420) ->
              (match Jit.unify_sync v1 x419 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x420)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "eqp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "eqp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x421 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x422 with
          | `Compound2 ("get", x423, x424) ->
              (match Jit.unify_sync v1 x423 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x424)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "get" [| v1; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "get" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c23_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c24 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c24_slow a0 a1 ctx cc alt in
  (* arg 1: greatereqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x425) ->
        (match pl_deref x425 with
          | `Compound2 ("lessp", x426, x427) ->
              (match Jit.unify_sync v1 x426 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x427)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c24_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c25 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c25_slow a0 a1 ctx cc alt in
  (* arg 1: greatereqpr(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqpr", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqpr" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x428) ->
        (match pl_deref x428 with
          | `Compound2 ("lessp", x429, x430) ->
              (match Jit.unify_sync v1 x429 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x430)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c25_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c26 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c26_slow a0 a1 ctx cc alt in
  (* arg 1: greaterp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("greaterp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "greaterp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: lessp(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("lessp", x431, x432) ->
        (match Jit.unify_sync v1 x431 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x432)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c26_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c27 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c27_slow a0 a1 ctx cc alt in
  (* arg 1: if(if(V0,V1,V4),V2,V3) *)
  let st, v0, v1, v4, v2, v3 = match pl_deref a0 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x433 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v0, v1, v4 = match pl_deref x433 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v1 = xs.(1) in let v4 = xs.(2) in
              (Ok, v0, v1, v4)
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in Jit.bind_plain v ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); (Ok, v0, v1, v4)
          | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil) in
        (st, v0, v1, v4, v2, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in Jit.bind_plain v ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v0, v1, v4, v2, v3)
    | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,if(V1,V2,V3),if(V4,V2,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x434 = xs.(0) in let x435 = xs.(1) in let x439 = xs.(2) in
        match Jit.unify_sync v0 x434 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x435 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x436 = xs.(0) in let x437 = xs.(1) in let x438 = xs.(2) in
              match Jit.unify_sync v1 x436 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x437 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x438)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x439 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x440 = xs.(0) in let x441 = xs.(1) in let x442 = xs.(2) in
              match Jit.unify_sync v4 x440 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x441 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v3 x442)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c27_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c28 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c28_slow a0 a1 ctx cc alt in
  (* arg 1: iff(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("iff", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "iff" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "iff" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: and(implies(V0,V1),implies(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x443, x446) ->
        (let st = match pl_deref x443 with
          | `Compound2 ("implies", x444, x445) ->
              (match Jit.unify_sync v0 x444 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x445)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "implies" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x446 with
          | `Compound2 ("implies", x447, x448) ->
              (match Jit.unify_sync v1 x447 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x448)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c28_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "iff" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c29 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c29_slow a0 a1 ctx cc alt in
  (* arg 1: implies(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("implies", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "implies" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,if(V1,t,f),t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x449 = xs.(0) in let x450 = xs.(1) in let x454 = xs.(2) in
        match Jit.unify_sync v0 x449 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x450 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x451 = xs.(0) in let x452 = xs.(1) in let x453 = xs.(2) in
              match Jit.unify_sync v1 x451 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atom x452 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x453 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x454 (`Atom "t" : plTerm) "t")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "t" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c29_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "implies" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "t" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c30 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c30_slow a0 a1 ctx cc alt in
  (* arg 1: last(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("last", x455) ->
        (match pl_deref x455 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "last" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x456 = xs.(0) in let x458 = xs.(1) in let x460 = xs.(2) in
        let st = match pl_deref x456 with
          | `Compound1 ("listp", x457) ->
              (Jit.unify_sync v0 x457)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x458 with
          | `Compound1 ("last", x459) ->
              (Jit.unify_sync v0 x459)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "last" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "last" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x460 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x461 = xs.(0) in let x463 = xs.(1) in let x467 = xs.(2) in
              let st = match pl_deref x461 with
                | `Compound1 ("listp", x462) ->
                    (Jit.unify_sync v1 x462)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "listp" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "listp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x463 with
                | `Compound1 ("cons", x464) ->
                    (match pl_deref x464 with
                      | `Compound1 ("car", x465) ->
                          (match pl_deref x465 with
                            | `Compound1 ("last", x466) ->
                                (Jit.unify_sync v1 x466)
                            | `V _ as v ->
                                Jit.bind_checked v ((pl_callable "last" [| v1 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "last" 1)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "car" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "cons" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x467)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c30_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 31:  equal(length(V1),V0):-mylength(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c31 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c31_slow a0 a1 ctx cc alt in
  (* arg 1: length(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("length", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "length" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c31_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c31_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "length" [| v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c31_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "lesseqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x468) ->
        (match pl_deref x468 with
          | `Compound2 ("lessp", x469, x470) ->
              (match Jit.unify_sync v1 x469 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x470)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c32_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c33 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c33_slow a0 a1 ctx cc alt in
  (* arg 1: lessp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("lessp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "lessp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c33_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c33_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "lessp" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c33_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound1 ("listp", x471) ->
        (match pl_deref x471 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "listp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: listp(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("listp", x472) ->
        (Jit.unify_sync v0 x472)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "listp" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "listp" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c34_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "listp" [| v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c35 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c35_slow a0 a1 ctx cc alt in
  (* arg 1: mc_flatten(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("mc_flatten", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "mc_flatten" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(flatten(V1),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x473, x475) ->
        (let st = match pl_deref x473 with
          | `Compound1 ("flatten", x474) ->
              (Jit.unify_sync v1 x474)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x475)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c35_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c36 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c36_slow a0 a1 ctx cc alt in
  (* arg 1: meaning(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("meaning", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "meaning" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "meaning" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c36_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c36_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "meaning" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c36_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_member" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c37_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c37_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c37_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,f,t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x476 = xs.(0) in let x477 = xs.(1) in let x478 = xs.(2) in
        match Jit.unify_sync v0 x476 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x477 (`Atom "f" : plTerm) "f" with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x478 (`Atom "t" : plTerm) "t")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| v0; (`Atom "f" : plTerm); (`Atom "t" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c38_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "not" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| v0; (`Atom "f" : plTerm); (`Atom "t" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c39 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c39_slow a0 a1 ctx cc alt in
  (* arg 1: nth(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("nth", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "nth" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "nth" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c39_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c39_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "nth" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c39_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound1 ("numberp", x479) ->
        (match pl_deref x479 with
          | `Compound2 ("greatest_factor", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "numberp" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x480) ->
        (match pl_deref x480 with
          | `Compound2 ("and", x481, x487) ->
              (let st = match pl_deref x481 with
                | `Compound2 ("or", x482, x484) ->
                    (let st = match pl_deref x482 with
                      | `Compound1 ("zerop", x483) ->
                          (Jit.unify_sync v1 x483)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x484 with
                      | `Compound2 ("equal", x485, x486) ->
                          (match Jit.unify_sync v1 x485 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_small_int x486 (`Int (Z.of_int (1)) : plTerm) (Z.of_int (1)))
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x487 with
                | `Compound1 ("not", x488) ->
                    (match pl_deref x488 with
                      | `Compound1 ("numberp", x489) ->
                          (Jit.unify_sync v0 x489)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c40_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c41 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c41_slow a0 a1 ctx cc alt in
  (* arg 1: or(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("or", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "or" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "or" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: if(V0,t,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 4 ->
        (let x490 = xs.(0) in let x491 = xs.(1) in let x492 = xs.(2) in let x496 = xs.(3) in
        match Jit.unify_sync v0 x490 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x491 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x492 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x493 = xs.(0) in let x494 = xs.(1) in let x495 = xs.(2) in
              match Jit.unify_sync v1 x493 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atom x494 (`Atom "t" : plTerm) "t" with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x495 (`Atom "f" : plTerm) "f")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x496 (`Atom "f" : plTerm) "f")
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "if" [| v0; (`Atom "t" : plTerm); ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 4 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c41_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "or" [| v0; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "if" [| v0; (`Atom "t" : plTerm); ((pl_callable "if" [| v1; (`Atom "t" : plTerm); (`Atom "f" : plTerm) |]) :> plTerm); (`Atom "f" : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c42 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c42_slow a0 a1 ctx cc alt in
  (* arg 1: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c42_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c42_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c42_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "power_eval" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c43_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c43_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c43_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "prime" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "prime" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x497, x500) ->
        (let st = match pl_deref x497 with
          | `Compound1 ("not", x498) ->
              (match pl_deref x498 with
                | `Compound1 ("zerop", x499) ->
                    (Jit.unify_sync v0 x499)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x500 with
          | `Compound2 ("and", x501, x506) ->
              (let st = match pl_deref x501 with
                | `Compound1 ("not", x502) ->
                    (match pl_deref x502 with
                      | `Compound2 ("equal", x503, x504) ->
                          (match Jit.unify_sync v0 x503 with (Fail | Slow) as st -> st | Ok ->
                          Jit.match_ground x504 k505)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "equal" [| v0; k505 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "equal" [| v0; k505 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x506 with
                | `Compound2 ("prime1", x507, x508) ->
                    (match Jit.unify_sync v0 x507 with (Fail | Slow) as st -> st | Ok ->
                    match pl_deref x508 with
                      | `Compound1 ("decr", x509) ->
                          (Jit.unify_sync v0 x509)
                      | `V _ as v ->
                          Jit.bind_checked v ((pl_callable "decr" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "decr" 1)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "prime1" 2)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k505 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k505 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c44_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "prime" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k505 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c45 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c45_slow a0 a1 ctx cc alt in
  (* arg 1: prime_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("prime_list", x510) ->
        (match pl_deref x510 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "prime_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: and(prime_list(V1),prime_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x511, x513) ->
        (let st = match pl_deref x511 with
          | `Compound1 ("prime_list", x512) ->
              (Jit.unify_sync v1 x512)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "prime_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x513 with
          | `Compound1 ("prime_list", x514) ->
              (Jit.unify_sync v0 x514)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "prime_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c45_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c46 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c46_slow a0 a1 ctx cc alt in
  (* arg 1: quotient(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("quotient", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "quotient" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c46_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c46_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "quotient" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c46_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "remainder" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c47_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c47_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "remainder" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c47_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "reverse_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: reverse_loop(V0,[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("reverse_loop", x515, x516) ->
        (match Jit.unify_sync v0 x515 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil x516)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c48_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "reverse_" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c49 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c49_slow a0 a1 ctx cc alt in
  (* arg 1: reverse(append(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("reverse", x517) ->
        (match pl_deref x517 with
          | `Compound2 ("append", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: append(reverse(V1),reverse(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x518, x520) ->
        (let st = match pl_deref x518 with
          | `Compound1 ("reverse", x519) ->
              (Jit.unify_sync v1 x519)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "reverse" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x520 with
          | `Compound1 ("reverse", x521) ->
              (Jit.unify_sync v0 x521)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c49_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c50 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c50_slow a0 a1 ctx cc alt in
  (* arg 1: reverse_loop(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("reverse_loop", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "reverse_loop" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c50_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c50_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c50_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "samefringe" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: equal(flatten(V1),flatten(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x522, x524) ->
        (let st = match pl_deref x522 with
          | `Compound1 ("flatten", x523) ->
              (Jit.unify_sync v1 x523)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x524 with
          | `Compound1 ("flatten", x525) ->
              (Jit.unify_sync v0 x525)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "flatten" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c51_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c52 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c52_slow a0 a1 ctx cc alt in
  (* arg 1: sigma(zero,V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("sigma", x526, v0) ->
        (((Jit.match_atom x526 (`Atom "zero" : plTerm) "zero"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "sigma" [| (`Atom "zero" : plTerm); v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sigma" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: quotient(times(V0,add1(V0)),2) *)
  let st = match pl_deref a1 with
    | `Compound2 ("quotient", x527, x531) ->
        (let st = match pl_deref x527 with
          | `Compound2 ("times", x528, x529) ->
              (match Jit.unify_sync v0 x528 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x529 with
                | `Compound1 ("add1", x530) ->
                    (Jit.unify_sync v0 x530)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "add1" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "add1" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_small_int x531 (`Int (Z.of_int (2)) : plTerm) (Z.of_int (2)))
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "quotient" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c52_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "sigma" [| (`Atom "zero" : plTerm); v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c53 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c53_slow a0 a1 ctx cc alt in
  (* arg 1: sort2(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("sort2", x532) ->
        (match pl_deref x532 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "sort2" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: delete(V1,sort2(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("delete", x533, x534) ->
        (match Jit.unify_sync v1 x533 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x534 with
          | `Compound1 ("sort2", x535) ->
              (Jit.unify_sync v0 x535)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "sort2" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "sort2" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "delete" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c53_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c54 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c54_slow a0 a1 ctx cc alt in
  (* arg 1: tautology_checker(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("tautology_checker", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "tautology_checker" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "tautology_checker" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: tautologyp(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("tautologyp", x536, x538) ->
        (let st = match pl_deref x536 with
          | `Compound1 ("normalize", x537) ->
              (Jit.unify_sync v0 x537)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil x538)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "tautologyp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c54_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "tautology_checker" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c55 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c55_slow a0 a1 ctx cc alt in
  (* arg 1: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c55_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c55_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "times" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p19_c55_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound1 ("times_list", x539) ->
        (match pl_deref x539 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: times(times_list(V1),times_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x540, x542) ->
        (let st = match pl_deref x540 with
          | `Compound1 ("times_list", x541) ->
              (Jit.unify_sync v1 x541)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x542 with
          | `Compound1 ("times_list", x543) ->
              (Jit.unify_sync v0 x543)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "times_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c56_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 57:  equal(value(normalize(V1),V0),value(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c57 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c57_slow a0 a1 ctx cc alt in
  (* arg 1: value(normalize(V1),V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("value", x544, v0) ->
        (let st, v1 = match pl_deref x544 with
          | `Compound1 ("normalize", v1) ->
              (Ok, v1)
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "normalize" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "normalize" 1, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "value" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: value(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("value", x545, x546) ->
        (match Jit.unify_sync v1 x545 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x546)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "value" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "value" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c57_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "value" [| v1; v0 |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c58 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c58_slow a0 a1 ctx cc alt in
  (* arg 1: zerop(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("zerop", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v ((pl_callable "zerop" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "zerop" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: or(equal(V0,zero),not(numberp(V0))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x547, x550) ->
        (let st = match pl_deref x547 with
          | `Compound2 ("equal", x548, x549) ->
              (match Jit.unify_sync v0 x548 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x549 (`Atom "zero" : plTerm) "zero")
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match pl_deref x550 with
          | `Compound1 ("not", x551) ->
              (match pl_deref x551 with
                | `Compound1 ("numberp", x552) ->
                    (Jit.unify_sync v0 x552)
                | `V _ as v ->
                    Jit.bind_checked v ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1)
    | `V _ as v ->
        Jit.bind_checked v ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c58_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 ((pl_callable "zerop" [| v0 |]) :> plTerm) alt
     && Jit.unify_b a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; (`Atom "zero" : plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok1 ()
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
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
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
      (let v3 = (match (Jit.z_sub (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p9_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let v0 = plFreshVar () in (Jit.bind_checked v (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p14_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v2 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p14_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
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
  let[@local] ok615 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "t" || Stdlib.String.equal a "t" then ok615 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "t" : plTerm); ok615 ()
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
  if Jit.unify_b a0 (`Atom "t" : plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p23_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
   | `V _ as v -> Jit.bind_plain v (`Atom "f" : plTerm); ok97 ()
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
  if Jit.unify_b a0 (`Atom "f" : plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p7_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in 
  (let kk150 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt149 = alt in let alt = plPushAlt (fun alt -> (let alt151 = alt in let alt = plPushAlt (fun alt -> (* jit: -> => sync_ite(trail_mark) -- semidet condition: no choicepoint *)
      (let tm154 = pl_trail_mark () in
   if (pl_unify v0 ((pl_callable "if" [| v4; v5; v3 |]) :> plTerm) ctx alt && Jit.wakeups_ok alt) then (pl_trail_commit tm154; (let alt152 = alt in let alt = plPushAlt (fun alt -> (let alt153 = alt in let alt = plPushAlt (fun alt -> (* jit: tautology(V5,[V4|V1],V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) ((Jit.cons v4 v1)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: tautology(V3,V1,[V4|V2]) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) ((Jit.cons v4 v2)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk150 alt) alt else plFail alt)) alt) alt else plFail alt)) alt153 in (* jit: falsep(V4,V2) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt153; let alt = alt153 in (* jit: tautology(V3,V1,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk150 alt) alt else plFail alt)) alt) alt else plFail alt))) alt152 in (* jit: truep(V4,V1) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v4) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt152; let alt = alt152 in (* jit: tautology(V5,V1,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk150 alt) alt else plFail alt)) alt) alt else plFail alt)))
   else (pl_undo_to tm154; plFail alt))) alt151 in (* jit: falsep(V0,V2) => direct_call(p7) *)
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
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt
  else plFail alt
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
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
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
    | `Compound2 ("implies", x577, x587) ->
        (let st, v1, v4, v3, v2, v0 = match pl_deref x577 with
          | `Compound2 ("and", x578, x579) ->
              (let st, v1, v4 = match pl_deref x578 with
                | `Compound2 ("implies", v1, v4) ->
                    (Ok, v1, v4)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "implies" [| v1; v4 |]) :> plTerm); (Ok, v1, v4)
                | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2, v0 = match pl_deref x579 with
                | `Compound2 ("and", x580, x582) ->
                    (let st, v3 = match pl_deref x580 with
                      | `Compound2 ("implies", x581, v3) ->
                          (((Jit.unify_sync v4 x581), v3))
                      | `V _ as v ->
                          let v3 = plFreshVar () in (Jit.bind_checked v ((pl_callable "implies" [| v4; v3 |]) :> plTerm), v3)
                      | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v2, v0 = match pl_deref x582 with
                      | `Compound2 ("and", x583, x585) ->
                          (let st, v2 = match pl_deref x583 with
                            | `Compound2 ("implies", x584, v2) ->
                                (((Jit.unify_sync v3 x584), v2))
                            | `V _ as v ->
                                let v2 = plFreshVar () in (Jit.bind_checked v ((pl_callable "implies" [| v3; v2 |]) :> plTerm), v2)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          let st, v0 = match pl_deref x585 with
                            | `Compound2 ("implies", x586, v0) ->
                                (((Jit.unify_sync v2 x586), v0))
                            | `V _ as v ->
                                let v0 = plFreshVar () in (Jit.bind_checked v ((pl_callable "implies" [| v2; v0 |]) :> plTerm), v0)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          (st, v2, v0))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in (Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm), v2, v0)
                      | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
                    (st, v3, v2, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in (Jit.bind_checked v ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v3, v2, v0)
                | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil) in
              (st, v1, v4, v3, v2, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain v ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
          | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        ((match pl_deref x587 with
          | `Compound2 ("implies", x588, x589) ->
              (match Jit.unify_sync v1 x588 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v0 x589)
          | `V _ as v ->
              Jit.bind_checked v ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2), v1, v4, v3, v2, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain v ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c0_body v1 v4 v3 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p21_c0_body v1 v4 v3 v2 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v4 v3 v2 v0 (ctx:pl_context) cc alt =
  (let kk576 = (fun alt ->
      (let kk574 = (fun alt ->
      (let kk572 = (fun alt ->
      (let kk570 = (fun alt ->
      (* jit: V0=lessp(remainder(a,b),boyer_member(a,length(b))) => inline_unify *)
      (if pl_unify v0 k568 ctx alt then cc alt else plFail alt)) in (* jit: V2=equal(plus(a,b),boyer_difference(x,y)) => inline_unify *)
      (if pl_unify v2 k569 ctx alt then (match !pending_wakeups with [] -> kk570 alt | _ -> flush_wakeups kk570 alt) else plFail alt))) in (* jit: V3=f(reverse(append(append(a,b),[]))) => inline_unify *)
      (if pl_unify v3 k571 ctx alt then (match !pending_wakeups with [] -> kk572 alt | _ -> flush_wakeups kk572 alt) else plFail alt))) in (* jit: V4=f(times(times(a,b),plus(c,d))) => inline_unify *)
      (if pl_unify v4 k573 ctx alt then (match !pending_wakeups with [] -> kk574 alt | _ -> flush_wakeups kk574 alt) else plFail alt))) in (* jit: V1=f(plus(plus(a,b),plus(c,zero))) => inline_unify *)
      (if pl_unify v1 k575 ctx alt then (match !pending_wakeups with [] -> kk576 alt | _ -> flush_wakeups kk576 alt) else plFail alt))

let () = Jit.register "e04eb5887b859dc921092b1cc066fbe8" (fun () ->
  let batch = "e04eb5887b859dc921092b1cc066fbe8" in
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
