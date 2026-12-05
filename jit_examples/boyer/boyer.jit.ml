[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = (plIntTerm (0))
let k2 : plTerm = (plIntTerm (0))
let m3 = Jit.module_ "user"
let k4 : Z.t = (Z.of_string "1")
let k6 : plTerm = (plIntTerm (1))
let r7 = Jit.find_ref "user" "is" 2
let r8 = Jit.find_ref "user" "arg" 3
let k9 : Z.t = (Z.of_string "0")
let k26 : plTerm = (plIntTerm (1))
let k27 : plTerm = (plIntTerm (1))
let k28 : plTerm = (plIntTerm (1))
let k29 : plTerm = (plIntTerm (1))
let k30 : plTerm = (plIntTerm (1))
let k31 : plTerm = (plIntTerm (1))
let k130 : plTerm = (plIntTerm (2))
let k135 : plTerm = (plIntTerm (2))
let k136 : plTerm = (plIntTerm (2))
let k137 : plTerm = (plIntTerm (2))
let k138 : plTerm = (plIntTerm (2))
let k139 : plTerm = (plIntTerm (2))
let k146 : plTerm = (`Atom "zero" : plTerm)
let k148 : plTerm = (`Atom "zero" : plTerm)
let k149 : plTerm = (`Atom "zero" : plTerm)
let k150 : plTerm = (`Atom "f" : plTerm)
let k151 : plTerm = (`Atom "f" : plTerm)
let k182 : plTerm = (`Atom "zero" : plTerm)
let k183 : plTerm = (`Atom "zero" : plTerm)
let k186 : plTerm = (`Atom "zero" : plTerm)
let r187 = Jit.find_ref "user" "atomic" 1
let r189 = Jit.find_ref "user" "functor" 3
let k206 : plTerm = (plIntTerm (6))
let k208 : plTerm = (plIntTerm (6))
let k209 : plTerm = (plIntTerm (6))
let k210 : plTerm = (`Atom "zero" : plTerm)
let k211 : plTerm = (`Atom "zero" : plTerm)
let k212 : plTerm = (`Atom "zero" : plTerm)
let k213 : plTerm = (`Atom "zero" : plTerm)
let k218 : plTerm = (`Atom "zero" : plTerm)
let k219 : plTerm = (`Atom "zero" : plTerm)
let k220 : plTerm = (`Atom "zero" : plTerm)
let k232 : plTerm = (plIntTerm (1))
let k233 : plTerm = (`Atom "zero" : plTerm)
let k234 : plTerm = (plIntTerm (1))
let k235 : plTerm = (`Atom "zero" : plTerm)
let k236 : plTerm = (`Atom "zero" : plTerm)
let k237 : plTerm = (`Atom "zero" : plTerm)
let k240 : plTerm = (`Atom "zero" : plTerm)
let k241 : plTerm = (`Atom "zero" : plTerm)
let k244 : plTerm = (`Atom "zero" : plTerm)
let k245 : plTerm = (`Atom "zero" : plTerm)
let k258 : plTerm = (`Atom "zero" : plTerm)
let k263 : plTerm = (`Atom "zero" : plTerm)
let k272 : plTerm = (`Atom "zero" : plTerm)
let k278 : plTerm = (`Atom "zero" : plTerm)
let k289 : plTerm = (`Atom "zero" : plTerm)
let k290 : plTerm = (`Atom "zero" : plTerm)
let k292 : plTerm = (`Atom "zero" : plTerm)
let k293 : plTerm = (`Atom "zero" : plTerm)
let k294 : plTerm = (`Atom "zero" : plTerm)
let k295 : plTerm = (`Atom "zero" : plTerm)
let k298 : plTerm = (`Atom "zero" : plTerm)
let k303 : plTerm = (`Atom "zero" : plTerm)
let k320 : plTerm = (`Atom "zero" : plTerm)
let k328 : plTerm = (plIntTerm (1))
let k329 : plTerm = (plIntTerm (1))
let k330 : plTerm = (plIntTerm (1))
let k333 : plTerm = (`Atom "zero" : plTerm)
let k334 : plTerm = (`Atom "zero" : plTerm)
let k335 : plTerm = (plIntTerm (1))
let k336 : plTerm = (`Atom "zero" : plTerm)
let k337 : plTerm = (`Atom "zero" : plTerm)
let k338 : plTerm = (plIntTerm (1))
let k339 : plTerm = (`Atom "zero" : plTerm)
let k342 : plTerm = (plIntTerm (1))
let k345 : plTerm = (plIntTerm (1))
let k346 : plTerm = (plIntTerm (1))
let k347 : plTerm = (plIntTerm (1))
let k348 : plTerm = (plIntTerm (1))
let k358 : plTerm = (`Atom "zero" : plTerm)
let k359 : plTerm = (`Atom "zero" : plTerm)
let k362 : plTerm = (plIntTerm (1))
let k363 : plTerm = (plIntTerm (1))
let k364 : plTerm = (`Atom "zero" : plTerm)
let k365 : plTerm = (plIntTerm (1))
let k366 : plTerm = (`Atom "zero" : plTerm)
let k367 : plTerm = (plIntTerm (1))
let k368 : plTerm = (`Atom "zero" : plTerm)
let k369 : plTerm = (plIntTerm (1))
let k376 : plTerm = (`Atom "zero" : plTerm)
let k377 : plTerm = (`Atom "zero" : plTerm)
let k383 : plTerm = (plIntTerm (1))
let k384 : plTerm = (plIntTerm (1))
let k385 : plTerm = (plIntTerm (1))
let k386 : plTerm = (`Atom "zero" : plTerm)
let k387 : plTerm = (plIntTerm (1))
let k388 : plTerm = (`Atom "zero" : plTerm)
let k389 : plTerm = (plIntTerm (1))
let k392 : plTerm = (plIntTerm (1))
let k398 : plTerm = (`Atom "zero" : plTerm)
let k399 : plTerm = (`Atom "zero" : plTerm)
let k400 : plTerm = (`Atom "zero" : plTerm)
let k406 : plTerm = (`Atom "zero" : plTerm)
let k407 : plTerm = (`Atom "zero" : plTerm)
let k408 : plTerm = (`Atom "zero" : plTerm)
let k420 : plTerm = (`Atom "zero" : plTerm)
let k421 : plTerm = (`Atom "zero" : plTerm)
let k425 : plTerm = (`Atom "zero" : plTerm)
let k426 : plTerm = (`Atom "zero" : plTerm)
let k427 : plTerm = (`Atom "zero" : plTerm)
let k428 : plTerm = (`Atom "zero" : plTerm)
let k429 : plTerm = (`Atom "zero" : plTerm)
let k430 : plTerm = (`Atom "zero" : plTerm)
let k431 : plTerm = (`Atom "zero" : plTerm)
let k432 : plTerm = (`Atom "zero" : plTerm)
let k433 : plTerm = (`Atom "zero" : plTerm)
let k434 : plTerm = (`Atom "zero" : plTerm)
let k435 : plTerm = (`Atom "zero" : plTerm)
let k436 : plTerm = (`Atom "zero" : plTerm)
let k437 : plTerm = (`Atom "zero" : plTerm)
let k438 : plTerm = (`Atom "zero" : plTerm)
let k439 : plTerm = (`Atom "zero" : plTerm)
let k440 : plTerm = (plIntTerm (1))
let k441 : plTerm = (`Atom "zero" : plTerm)
let k442 : plTerm = (`Atom "zero" : plTerm)
let k443 : plTerm = (`Atom "zero" : plTerm)
let k444 : plTerm = (`Atom "zero" : plTerm)
let k478 : plTerm = (`Atom "t" : plTerm)
let k479 : plTerm = (`Atom "t" : plTerm)
let k482 : plTerm = (`Atom "f" : plTerm)
let k483 : plTerm = (`Atom "f" : plTerm)
let k484 : plTerm = (`Atom "t" : plTerm)
let k485 : plTerm = (`Atom "f" : plTerm)
let k486 : plTerm = (`Atom "t" : plTerm)
let k487 : plTerm = (`Atom "f" : plTerm)
let k540 : plTerm = (`Atom "t" : plTerm)
let k541 : plTerm = (`Atom "f" : plTerm)
let k542 : plTerm = (`Atom "t" : plTerm)
let k543 : plTerm = (`Atom "f" : plTerm)
let k544 : plTerm = (`Atom "f" : plTerm)
let k545 : plTerm = (`Atom "t" : plTerm)
let k546 : plTerm = (`Atom "f" : plTerm)
let k547 : plTerm = (`Atom "f" : plTerm)
let k548 : plTerm = (`Atom "t" : plTerm)
let k549 : plTerm = (`Atom "f" : plTerm)
let k550 : plTerm = (`Atom "f" : plTerm)
let k578 : plTerm = (`Atom "f" : plTerm)
let k579 : plTerm = (`Atom "f" : plTerm)
let k580 : plTerm = (`Atom "f" : plTerm)
let k581 : plTerm = (`Atom "f" : plTerm)
let k588 : plTerm = (`Atom "t" : plTerm)
let k589 : plTerm = (`Atom "t" : plTerm)
let k590 : plTerm = (`Atom "t" : plTerm)
let k591 : plTerm = (`Atom "t" : plTerm)
let k597 : plTerm = (`Atom "t" : plTerm)
let k598 : plTerm = (`Atom "t" : plTerm)
let k601 : plTerm = (`Atom "f" : plTerm)
let k602 : plTerm = (`Atom "f" : plTerm)
let k603 : plTerm = (`Atom "t" : plTerm)
let k604 : plTerm = (`Atom "f" : plTerm)
let k605 : plTerm = (`Atom "t" : plTerm)
let k606 : plTerm = (`Atom "f" : plTerm)
let k615 : plTerm = (`Atom "zero" : plTerm)
let k616 : plTerm = (`Atom "zero" : plTerm)
let k617 : plTerm = (`Atom "zero" : plTerm)
let k638 : plTerm = (`Atom "zero" : plTerm)
let k639 : plTerm = (`Atom "zero" : plTerm)
let k640 : plTerm = (`Atom "zero" : plTerm)
let k663 : plTerm = (`Atom "t" : plTerm)
let k666 : plTerm = (`Atom "t" : plTerm)
let k667 : plTerm = (`Atom "t" : plTerm)
let k684 : plTerm = (plIntTerm (1))
let k685 : plTerm = (plIntTerm (1))
let k686 : plTerm = (plIntTerm (1))
let k696 : plTerm = (`Atom "zero" : plTerm)
let k697 : plTerm = (`Atom "zero" : plTerm)
let k698 : plTerm = (`Atom "zero" : plTerm)
let k708 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
let k709 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
let k710 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
let k770 : plTerm = (`Atom "t" : plTerm)
let k771 : plTerm = (`Atom "f" : plTerm)
let k772 : plTerm = (`Atom "t" : plTerm)
let k773 : plTerm = (`Atom "f" : plTerm)
let k774 : plTerm = (`Atom "t" : plTerm)
let k775 : plTerm = (`Atom "t" : plTerm)
let k776 : plTerm = (`Atom "f" : plTerm)
let k777 : plTerm = (`Atom "t" : plTerm)
let k778 : plTerm = (`Atom "t" : plTerm)
let k779 : plTerm = (`Atom "f" : plTerm)
let k780 : plTerm = (`Atom "t" : plTerm)
let k820 : plTerm = (`Atom "f" : plTerm)
let k821 : plTerm = (`Atom "t" : plTerm)
let k822 : plTerm = (`Atom "f" : plTerm)
let k823 : plTerm = (`Atom "t" : plTerm)
let k824 : plTerm = (`Atom "f" : plTerm)
let k825 : plTerm = (`Atom "t" : plTerm)
let k839 : plTerm = (plIntTerm (1))
let k840 : plTerm = (plIntTerm (1))
let k841 : plTerm = (plIntTerm (1))
let k844 : plTerm = (plIntTerm (1))
let k845 : plTerm = (plIntTerm (1))
let k846 : plTerm = (plIntTerm (1))
let k853 : plTerm = (`Atom "t" : plTerm)
let k857 : plTerm = (`Atom "t" : plTerm)
let k858 : plTerm = (`Atom "f" : plTerm)
let k859 : plTerm = (`Atom "t" : plTerm)
let k860 : plTerm = (`Atom "f" : plTerm)
let k861 : plTerm = (`Atom "f" : plTerm)
let k862 : plTerm = (`Atom "t" : plTerm)
let k863 : plTerm = (`Atom "t" : plTerm)
let k864 : plTerm = (`Atom "f" : plTerm)
let k865 : plTerm = (`Atom "f" : plTerm)
let k866 : plTerm = (`Atom "t" : plTerm)
let k867 : plTerm = (`Atom "t" : plTerm)
let k868 : plTerm = (`Atom "f" : plTerm)
let k869 : plTerm = (`Atom "f" : plTerm)
let k884 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
let k885 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
let k886 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
let k890 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
let k891 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
let k892 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
let k924 : plTerm = (`Atom "zero" : plTerm)
let k925 : plTerm = (`Atom "zero" : plTerm)
let k931 : plTerm = (plIntTerm (2))
let k932 : plTerm = (plIntTerm (2))
let k933 : plTerm = (`Atom "zero" : plTerm)
let k934 : plTerm = (plIntTerm (2))
let k964 : plTerm = (`Atom "zero" : plTerm)
let k965 : plTerm = (`Atom "zero" : plTerm)
let k968 : plTerm = (`Atom "zero" : plTerm)
let k969 : plTerm = (`Atom "zero" : plTerm)
let k970 : plTerm = (`Atom "zero" : plTerm)
let k971 : plTerm = (`Atom "zero" : plTerm)
let k996 : plTerm = (plIntTerm (2))
let k998 : plTerm = (plIntTerm (2))
let k999 : plTerm = ((pl_callable "lessp" [| ((pl_callable "remainder" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_member" [| (`Atom "a" : plTerm); ((pl_callable "length" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k1000 : plTerm = ((pl_callable "equal" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_difference" [| (`Atom "x" : plTerm); (`Atom "y" : plTerm) |]) :> plTerm) |]) :> plTerm)
let k1001 : plTerm = ((pl_callable "f" [| ((pl_callable "reverse" [| ((pl_callable "append" [| ((pl_callable "append" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); (`Nil () : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k1002 : plTerm = ((pl_callable "f" [| ((pl_callable "times" [| ((pl_callable "times" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "d" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k1003 : plTerm = ((pl_callable "f" [| ((pl_callable "plus" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k1054 : plTerm = (`Atom "t" : plTerm)
let k1055 : plTerm = (`Atom "t" : plTerm)


let rec jit_group0 () = ()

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
and p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p1_c5 a0 a1 a2 ctx cc alt
  | #is_CONS -> p1_c5 a0 a1 a2 ctx cc alt
  | `Atom s -> p1_c5 a0 a1 a2 ctx cc alt
  | `Int z -> p1_c5 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("length", 1) -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt) | ("plus", 2) -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("quotient", 2) -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt)) alt) | ("times", 2) -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | _ -> p1_c5 a0 a1 a2 ctx cc alt)
  | _ -> p1_c5 a0 a1 a2 ctx cc alt

(* clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("remainder", x10, x11) -> let s = (rv1 := x10; 1) in if s <> 1 then s else let s = (rv0 := x11; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "remainder" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("not", x12) -> let s = (match pl_deref x12 with
  | `Compound1 ("zerop", x13) -> let s = (Jit.unify_sync !rv0 x13) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p1_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("quotient", x14, x15) -> let s = (rv1 := x14; 1) in if s <> 1 then s else let s = (rv0 := x15; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "quotient" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x16, x17) -> let s = (match pl_deref x16 with
  | `Compound1 ("not", x18) -> let s = (match pl_deref x18 with
  | `Compound1 ("zerop", x19) -> let s = (Jit.unify_sync !rv1 x19) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x17 with
  | `Compound2 ("or", x20, x21) -> let s = (match pl_deref x20 with
  | `Compound1 ("zerop", x22) -> let s = (Jit.unify_sync !rv0 x22) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x21 with
  | `Compound1 ("not", x23) -> let s = (match pl_deref x23 with
  | `Compound2 ("equal", x24, x25) -> let s = (Jit.unify_sync !rv0 x24) in if s <> 1 then s else let s = (match pl_deref x25 with `V _ as v -> Jit.bind_plain (v :> plTerm) k26; 1 | t -> Jit.atomic_status t k26) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k27 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k28 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k29 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k30 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p1_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k31 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("remainder", x32, x33) -> let s = (rv1 := x32; 1) in if s <> 1 then s else let s = (rv0 := x33; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "remainder" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x34, x35) -> let s = (match pl_deref x34 with
  | `Compound1 ("not", x36) -> let s = (match pl_deref x36 with
  | `Compound1 ("zerop", x37) -> let s = (Jit.unify_sync !rv0 x37) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x35 with
  | `Compound2 ("and", x38, x39) -> let s = (match pl_deref x38 with
  | `Compound1 ("not", x40) -> let s = (match pl_deref x40 with
  | `Compound1 ("zerop", x41) -> let s = (Jit.unify_sync !rv1 x41) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x39 with
  | `Compound1 ("not", x42) -> let s = (match pl_deref x42 with
  | `Compound2 ("lessp", x43, x44) -> let s = (Jit.unify_sync !rv1 x43) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x44) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p1_c2_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x45, x46) -> let s = (rv1 := x45; 1) in if s <> 1 then s else let s = (rv0 := x46; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x47, x48) -> let s = (Jit.unify_sync !rv1 x47) in if s <> 1 then s else let s = (rv2 := x48; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("lessp", x49, x50) -> let s = (Jit.unify_sync !rv0 x49) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x50) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p1_c3_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x51, x52) -> let s = (rv1 := x51; 1) in if s <> 1 then s else let s = (rv0 := x52; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x53, x54) -> let s = (rv2 := x53; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x54) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x55, x56) -> let s = (match pl_deref x55 with
  | `Compound1 ("not", x57) -> let s = (match pl_deref x57 with
  | `Compound1 ("zerop", x58) -> let s = (Jit.unify_sync !rv0 x58) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x56 with
  | `Compound2 ("lessp", x59, x60) -> let s = (Jit.unify_sync !rv1 x59) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x60) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| !rv1; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p1_c4_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x61, x62) -> let s = (rv1 := x61; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x62) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("not", x63) -> let s = (match pl_deref x63 with
  | `Compound1 ("zerop", x64) -> let s = (Jit.unify_sync !rv1 x64) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p1_c5_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("length", x65) -> let s = (match pl_deref x65 with
  | `Compound2 ("delete", x66, x67) -> let s = (rv1 := x66; 1) in if s <> 1 then s else let s = (rv0 := x67; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "delete" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| ((pl_callable "delete" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "length" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("length", x68) -> let s = (Jit.unify_sync !rv0 x68) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "length" 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("boyer_member", x69, x70) -> let s = (Jit.unify_sync !rv1 x69) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x70) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p1_c6_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c6_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group1 () = ()

(* ==========================================================================
   user:mylength/2

   %% clause 0:  mylength(reverse(V0),length(V0)).
   %% clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("cons", 2) -> p10_c1 a0 a1 ctx cc alt | ("reverse", 1) -> p10_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  mylength(reverse(V0),length(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("reverse", x190) -> let s = (rv0 := x190; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("length", x191) -> let s = (Jit.unify_sync !rv0 x191) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "length" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p10_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 ctx cc alt | [] ->
  let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("cons", x192, x193) -> let s = (rv6 := x192; 1) in if s <> 1 then s else let s = (match pl_deref x193 with
  | `Compound2 ("cons", x194, x195) -> let s = (rv5 := x194; 1) in if s <> 1 then s else let s = (match pl_deref x195 with
  | `Compound2 ("cons", x196, x197) -> let s = (rv4 := x196; 1) in if s <> 1 then s else let s = (match pl_deref x197 with
  | `Compound2 ("cons", x198, x199) -> let s = (rv3 := x198; 1) in if s <> 1 then s else let s = (match pl_deref x199 with
  | `Compound2 ("cons", x200, x201) -> let s = (rv2 := x200; 1) in if s <> 1 then s else let s = (match pl_deref x201 with
  | `Compound2 ("cons", x202, x203) -> let s = (rv1 := x202; 1) in if s <> 1 then s else let s = (rv0 := x203; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv2; ((pl_callable "cons" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv3; ((pl_callable "cons" [| !rv2; ((pl_callable "cons" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv4; ((pl_callable "cons" [| !rv3; ((pl_callable "cons" [| !rv2; ((pl_callable "cons" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv5; ((pl_callable "cons" [| !rv4; ((pl_callable "cons" [| !rv3; ((pl_callable "cons" [| !rv2; ((pl_callable "cons" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv6; ((pl_callable "cons" [| !rv5; ((pl_callable "cons" [| !rv4; ((pl_callable "cons" [| !rv3; ((pl_callable "cons" [| !rv2; ((pl_callable "cons" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x204, x205) -> let s = (match pl_deref x204 with `V _ as v -> Jit.bind_plain (v :> plTerm) k206; 1 | t -> Jit.atomic_status t k206) in if s <> 1 then s else let s = (match pl_deref x205 with
  | `Compound1 ("length", x207) -> let s = (Jit.unify_sync !rv0 x207) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "length" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| k208; ((pl_callable "length" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v6 = !rv6 in let v5 = !rv5 in let v4 = !rv4 in let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p10_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| k209; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v6 v5 v4 v3 v2 v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group2 () = ()

(* ==========================================================================
   user:nth/3

   %% clause 0:  nth(zero,V0,zero).
   %% clause 1:  nth([],V0,if(zerop(V0),[],zero)).
   %% clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p12_c1 a0 a1 a2 ctx cc alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "zero" -> p12_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p12_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  nth(zero,V0,zero). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k210; 1 | t -> Jit.atomic_status t k210) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k211; 1 | t -> Jit.atomic_status t k211) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p12_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k212 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k213 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  nth([],V0,if(zerop(V0),[],zero)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x214 = xs.(0) in let x215 = xs.(1) in let x216 = xs.(2) in let s = (match pl_deref x214 with
  | `Compound1 ("zerop", x217) -> let s = (Jit.unify_sync !rv0 x217) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x215 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else let s = (match pl_deref x216 with `V _ as v -> Jit.bind_plain (v :> plTerm) k218; 1 | t -> Jit.atomic_status t k218) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm); Jit.dummy; k219 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p12_c1_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p12_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.dummy (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.dummy; k220 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("append", x221, x222) -> let s = (rv1 := x221; 1) in if s <> 1 then s else let s = (rv0 := x222; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("append", x223, x224) -> let s = (match pl_deref x223 with
  | `Compound2 ("nth", x225, x226) -> let s = (Jit.unify_sync !rv1 x225) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x226) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "nth" 2) in if s <> 1 then s else let s = (match pl_deref x224 with
  | `Compound2 ("nth", x227, x228) -> let s = (Jit.unify_sync !rv0 x227) in if s <> 1 then s else let s = (match pl_deref x228 with
  | `Compound2 ("boyer_difference", x229, x230) -> let s = (Jit.unify_sync !rv2 x229) in if s <> 1 then s else let s = (match pl_deref x230 with
  | `Compound1 ("length", x231) -> let s = (Jit.unify_sync !rv1 x231) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "length" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| !rv2; ((pl_callable "length" [| !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| !rv0; ((pl_callable "boyer_difference" [| !rv2; ((pl_callable "length" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "nth" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "nth" [| !rv1; !rv2 |]) :> plTerm); ((pl_callable "nth" [| !rv0; ((pl_callable "boyer_difference" [| !rv2; ((pl_callable "length" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p12_c2_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p12_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group3 () = ()

(* ==========================================================================
   user:remainder/3

   %% clause 0:  remainder(V0,1,zero):-!.
   %% clause 1:  remainder(V0,V0,zero):-!.
   %% clause 2:  remainder(times(V1,V0),V0,zero):-!.
   %% clause 3:  remainder(times(V1,V0),V1,zero).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  remainder(V0,1,zero):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k232; 1 | t -> Jit.atomic_status t k232) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k233; 1 | t -> Jit.atomic_status t k233) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p13_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k234 (fun alt -> Jit.unify a2 k235 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  remainder(V0,V0,zero):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k236; 1 | t -> Jit.atomic_status t k236) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p13_c1_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p13_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k237 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  remainder(times(V1,V0),V0,zero):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x238, x239) -> let s = (rv1 := x238; 1) in if s <> 1 then s else let s = (rv0 := x239; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k240; 1 | t -> Jit.atomic_status t k240) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p13_c2_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p13_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k241 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  remainder(times(V1,V0),V1,zero). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x242, x243) -> let s = (rv1 := x242; 1) in if s <> 1 then s else let s = (rv0 := x243; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k244; 1 | t -> Jit.atomic_status t k244) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p13_c3_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p13_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k245 (fun alt -> flush_wakeups (fun alt -> p13_c3_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c3_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group4 () = ()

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
and p16 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "zero" -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | `Int z -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("boyer_difference", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("flatten", 1) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("greatest_factor", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("lessp", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("plus", 2) -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("times", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x256, x257) -> let s = (rv1 := x256; 1) in if s <> 1 then s else let s = (rv0 := x257; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k258; 1 | t -> Jit.atomic_status t k258) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x259, x260) -> let s = (match pl_deref x259 with
  | `Compound1 ("zerop", x261) -> let s = (Jit.unify_sync !rv1 x261) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x260 with
  | `Compound1 ("zerop", x262) -> let s = (Jit.unify_sync !rv0 x262) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm); ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k263 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x264, x265) -> let s = (rv1 := x264; 1) in if s <> 1 then s else let s = (rv0 := x265; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x266, x267) -> let s = (Jit.unify_sync !rv1 x266) in if s <> 1 then s else let s = (rv2 := x267; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("equal", x268, x269) -> let s = (match pl_deref x268 with
  | `Compound1 ("fix", x270) -> let s = (Jit.unify_sync !rv0 x270) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else let s = (match pl_deref x269 with
  | `Compound1 ("fix", x271) -> let s = (Jit.unify_sync !rv2 x271) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| !rv0 |]) :> plTerm); ((pl_callable "fix" [| !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p16_c1_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k272; 1 | t -> Jit.atomic_status t k272) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("boyer_difference", x273, x274) -> let s = (rv1 := x273; 1) in if s <> 1 then s else let s = (rv0 := x274; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("not", x275) -> let s = (match pl_deref x275 with
  | `Compound2 ("lessp", x276, x277) -> let s = (Jit.unify_sync !rv0 x276) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x277) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c2_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k278 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("boyer_difference", x279, x280) -> let s = (Jit.unify_sync !rv0 x279) in if s <> 1 then s else let s = (rv1 := x280; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x281, x282) -> let s = (match pl_deref x281 with
  | `Compound1 ("numberp", x283) -> let s = (Jit.unify_sync !rv0 x283) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x282 with
  | `Compound1 ("and", x284) -> let s = (match pl_deref x284 with
  | `Compound2 ("or", x285, x286) -> let s = (match pl_deref x285 with
  | `Compound2 ("equal", x287, x288) -> let s = (Jit.unify_sync !rv0 x287) in if s <> 1 then s else let s = (match pl_deref x288 with `V _ as v -> Jit.bind_plain (v :> plTerm) k289; 1 | t -> Jit.atomic_status t k289) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k290 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x286 with
  | `Compound1 ("zerop", x291) -> let s = (Jit.unify_sync !rv1 x291) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k292 |]) :> plTerm); ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k293 |]) :> plTerm); ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k294 |]) :> plTerm); ((pl_callable "zerop" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p16_c3_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k295 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x296, x297) -> let s = (rv1 := x296; 1) in if s <> 1 then s else let s = (rv0 := x297; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k298; 1 | t -> Jit.atomic_status t k298) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("or", x299, x300) -> let s = (match pl_deref x299 with
  | `Compound1 ("zerop", x301) -> let s = (Jit.unify_sync !rv1 x301) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x300 with
  | `Compound1 ("zerop", x302) -> let s = (Jit.unify_sync !rv0 x302) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm); ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c4_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k303 (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c4_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c4_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c5_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("append", x304, x305) -> let s = (rv1 := x304; 1) in if s <> 1 then s else let s = (rv0 := x305; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("append", x306, x307) -> let s = (Jit.unify_sync !rv1 x306) in if s <> 1 then s else let s = (rv2 := x307; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("equal", x308, x309) -> let s = (Jit.unify_sync !rv0 x308) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x309) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p16_c5_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c5_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c5_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c6_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("flatten", x310) -> let s = (rv0 := x310; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("cons", x311, x312) -> let s = (rv1 := x311; 1) in if s <> 1 then s else let s = (match pl_deref x312 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| !rv1; Jit.dummy |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x313, x314) -> let s = (match pl_deref x313 with
  | `Compound1 ("nlistp", x315) -> let s = (Jit.unify_sync !rv0 x315) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "nlistp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "nlistp" 1) in if s <> 1 then s else let s = (match pl_deref x314 with
  | `Compound2 ("equal", x316, x317) -> let s = (Jit.unify_sync !rv0 x316) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x317) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "nlistp" [| !rv0 |]) :> plTerm); ((pl_callable "equal" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p16_c6_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| v1; Jit.dummy |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c6_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c6_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c7_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("greatest_factor", x318, x319) -> let s = (rv1 := x318; 1) in if s <> 1 then s else let s = (rv0 := x319; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "greatest_factor" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k320; 1 | t -> Jit.atomic_status t k320) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x321, x322) -> let s = (match pl_deref x321 with
  | `Compound2 ("or", x323, x324) -> let s = (match pl_deref x323 with
  | `Compound1 ("zerop", x325) -> let s = (Jit.unify_sync !rv0 x325) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x324 with
  | `Compound2 ("equal", x326, x327) -> let s = (Jit.unify_sync !rv0 x326) in if s <> 1 then s else let s = (match pl_deref x327 with `V _ as v -> Jit.bind_plain (v :> plTerm) k328; 1 | t -> Jit.atomic_status t k328) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k329 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm); ((pl_callable "equal" [| !rv0; k330 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else let s = (match pl_deref x322 with
  | `Compound2 ("equal", x331, x332) -> let s = (Jit.unify_sync !rv1 x331) in if s <> 1 then s else let s = (match pl_deref x332 with `V _ as v -> Jit.bind_plain (v :> plTerm) k333; 1 | t -> Jit.atomic_status t k333) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv1; k334 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm); ((pl_callable "equal" [| !rv0; k335 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| !rv1; k336 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c7_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c7_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k337 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k338 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k339 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c7_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c7_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c8_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("greatest_factor", x340, x341) -> let s = (rv1 := x340; 1) in if s <> 1 then s else let s = (rv0 := x341; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "greatest_factor" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k342; 1 | t -> Jit.atomic_status t k342) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("equal", x343, x344) -> let s = (Jit.unify_sync !rv1 x343) in if s <> 1 then s else let s = (match pl_deref x344 with `V _ as v -> Jit.bind_plain (v :> plTerm) k345; 1 | t -> Jit.atomic_status t k345) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv1; k346 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c8_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c8_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k347 (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v1; k348 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c8_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c8_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c9_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x349, x350) -> let s = (rv1 := x349; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x350) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x351, x352) -> let s = (match pl_deref x351 with
  | `Compound1 ("numberp", x353) -> let s = (Jit.unify_sync !rv0 x353) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x352 with
  | `Compound2 ("or", x354, x355) -> let s = (match pl_deref x354 with
  | `Compound2 ("equal", x356, x357) -> let s = (Jit.unify_sync !rv0 x356) in if s <> 1 then s else let s = (match pl_deref x357 with `V _ as v -> Jit.bind_plain (v :> plTerm) k358; 1 | t -> Jit.atomic_status t k358) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k359 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x355 with
  | `Compound2 ("equal", x360, x361) -> let s = (Jit.unify_sync !rv1 x360) in if s <> 1 then s else let s = (match pl_deref x361 with `V _ as v -> Jit.bind_plain (v :> plTerm) k362; 1 | t -> Jit.atomic_status t k362) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv1; k363 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k364 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k365 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k366 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k367 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p16_c9_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c9_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k368 |]) :> plTerm); ((pl_callable "equal" [| v1; k369 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c9_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c10_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x370, x371) -> let s = (Jit.unify_sync !rv0 x370) in if s <> 1 then s else let s = (rv1 := x371; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("or", x372, x373) -> let s = (match pl_deref x372 with
  | `Compound2 ("equal", x374, x375) -> let s = (Jit.unify_sync !rv0 x374) in if s <> 1 then s else let s = (match pl_deref x375 with `V _ as v -> Jit.bind_plain (v :> plTerm) k376; 1 | t -> Jit.atomic_status t k376) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k377 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x373 with
  | `Compound2 ("and", x378, x379) -> let s = (match pl_deref x378 with
  | `Compound1 ("numberp", x380) -> let s = (Jit.unify_sync !rv0 x380) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x379 with
  | `Compound2 ("equal", x381, x382) -> let s = (Jit.unify_sync !rv1 x381) in if s <> 1 then s else let s = (match pl_deref x382 with `V _ as v -> Jit.bind_plain (v :> plTerm) k383; 1 | t -> Jit.atomic_status t k383) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv1; k384 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k385 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k386 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k387 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p16_c10_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c10_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k388 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k389 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c10_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c10_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c11 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c11_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x390, x391) -> let s = (rv1 := x390; 1) in if s <> 1 then s else let s = (rv0 := x391; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k392; 1 | t -> Jit.atomic_status t k392) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x393, x394) -> let s = (match pl_deref x393 with
  | `Compound1 ("not", x395) -> let s = (match pl_deref x395 with
  | `Compound2 ("equal", x396, x397) -> let s = (Jit.unify_sync !rv1 x396) in if s <> 1 then s else let s = (match pl_deref x397 with `V _ as v -> Jit.bind_plain (v :> plTerm) k398; 1 | t -> Jit.atomic_status t k398) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv1; k399 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| !rv1; k400 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x394 with
  | `Compound2 ("and", x401, x402) -> let s = (match pl_deref x401 with
  | `Compound1 ("not", x403) -> let s = (match pl_deref x403 with
  | `Compound2 ("equal", x404, x405) -> let s = (Jit.unify_sync !rv0 x404) in if s <> 1 then s else let s = (match pl_deref x405 with `V _ as v -> Jit.bind_plain (v :> plTerm) k406; 1 | t -> Jit.atomic_status t k406) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k407 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k408 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x402 with
  | `Compound2 ("and", x409, x410) -> let s = (match pl_deref x409 with
  | `Compound1 ("numberp", x411) -> let s = (Jit.unify_sync !rv1 x411) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x410 with
  | `Compound2 ("and", x412, x413) -> let s = (match pl_deref x412 with
  | `Compound1 ("numberp", x414) -> let s = (Jit.unify_sync !rv0 x414) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x413 with
  | `Compound2 ("and", x415, x416) -> let s = (match pl_deref x415 with
  | `Compound2 ("equal", x417, x418) -> let s = (match pl_deref x417 with
  | `Compound1 ("decr", x419) -> let s = (Jit.unify_sync !rv1 x419) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "decr" 1) in if s <> 1 then s else let s = (match pl_deref x418 with `V _ as v -> Jit.bind_plain (v :> plTerm) k420; 1 | t -> Jit.atomic_status t k420) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| !rv1 |]) :> plTerm); k421 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x416 with
  | `Compound2 ("equal", x422, x423) -> let s = (match pl_deref x422 with
  | `Compound1 ("decr", x424) -> let s = (Jit.unify_sync !rv0 x424) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "decr" 1) in if s <> 1 then s else let s = (match pl_deref x423 with `V _ as v -> Jit.bind_plain (v :> plTerm) k425; 1 | t -> Jit.atomic_status t k425) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm); k426 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| !rv1 |]) :> plTerm); k427 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm); k428 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| !rv1 |]) :> plTerm); k429 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm); k430 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| !rv1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| !rv1 |]) :> plTerm); k431 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm); k432 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k433 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| !rv1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| !rv1 |]) :> plTerm); k434 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm); k435 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| !rv1; k436 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k437 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| !rv1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| !rv1 |]) :> plTerm); k438 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm); k439 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p16_c11_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c11_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k440 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k441 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k442 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k443 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k444 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c11_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c11_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c12 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c12_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("boyer_difference", x445, x446) -> let s = (rv1 := x445; 1) in if s <> 1 then s else let s = (rv0 := x446; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("boyer_difference", x447, x448) -> let s = (rv2 := x447; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x448) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x449 = xs.(0) in let x450 = xs.(1) in let x451 = xs.(2) in let s = (match pl_deref x449 with
  | `Compound2 ("lessp", x452, x453) -> let s = (Jit.unify_sync !rv1 x452) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x453) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else let s = (match pl_deref x450 with
  | `Compound1 ("not", x454) -> let s = (match pl_deref x454 with
  | `Compound2 ("lessp", x455, x456) -> let s = (Jit.unify_sync !rv0 x455) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x456) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv0; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x451 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x457 = xs.(0) in let x458 = xs.(1) in let x459 = xs.(2) in let s = (match pl_deref x457 with
  | `Compound2 ("lessp", x460, x461) -> let s = (Jit.unify_sync !rv2 x460) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x461) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else let s = (match pl_deref x458 with
  | `Compound1 ("not", x462) -> let s = (match pl_deref x462 with
  | `Compound2 ("lessp", x463, x464) -> let s = (Jit.unify_sync !rv0 x463) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x464) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x459 with
  | `Compound2 ("equal", x465, x466) -> let s = (match pl_deref x465 with
  | `Compound1 ("fix", x467) -> let s = (Jit.unify_sync !rv1 x467) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else let s = (match pl_deref x466 with
  | `Compound1 ("fix", x468) -> let s = (Jit.unify_sync !rv2 x468) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| !rv1 |]) :> plTerm); ((pl_callable "fix" [| !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| !rv2; !rv0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| !rv1 |]) :> plTerm); ((pl_callable "fix" [| !rv2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| !rv0; !rv2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| !rv2; !rv0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| !rv1 |]) :> plTerm); ((pl_callable "fix" [| !rv2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p16_c12_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c12_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c12_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c12_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c13_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("lessp", x469, x470) -> let s = (rv1 := x469; 1) in if s <> 1 then s else let s = (rv0 := x470; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x471 = xs.(0) in let x472 = xs.(1) in let x473 = xs.(2) in let s = (match pl_deref x471 with
  | `Compound2 ("lessp", x474, x475) -> let s = (Jit.unify_sync !rv1 x474) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x475) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else let s = (match pl_deref x472 with
  | `Compound2 ("equal", x476, x477) -> let s = (match pl_deref x476 with `V _ as v -> Jit.bind_plain (v :> plTerm) k478; 1 | t -> Jit.atomic_status t k478) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x477) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k479; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x473 with
  | `Compound2 ("equal", x480, x481) -> let s = (match pl_deref x480 with `V _ as v -> Jit.bind_plain (v :> plTerm) k482; 1 | t -> Jit.atomic_status t k482) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x481) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k483; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm); ((pl_callable "equal" [| k484; !rv2 |]) :> plTerm); ((pl_callable "equal" [| k485; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p16_c13_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p16_c13_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k486; v2 |]) :> plTerm); ((pl_callable "equal" [| k487; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c13_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c13_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group5 () = ()

(* ==========================================================================
   user:gcd/3

   %% clause 0:  gcd(V0,V1,gcd(V1,V0)):-!.
   %% clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p17_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p17_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p17_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p17_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p17_c0 a0 a1 a2 ctx cc alt)
  | _ -> p17_c0 a0 a1 a2 ctx cc alt

(* clause 0:  gcd(V0,V1,gcd(V1,V0)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("gcd", x488, x489) -> let s = (Jit.unify_sync !rv1 x488) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x489) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "gcd" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p17_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p17_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "gcd" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x490, x491) -> let s = (rv1 := x490; 1) in if s <> 1 then s else let s = (rv0 := x491; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x492, x493) -> let s = (rv2 := x492; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x493) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("times", x494, x495) -> let s = (Jit.unify_sync !rv0 x494) in if s <> 1 then s else let s = (match pl_deref x495 with
  | `Compound2 ("gcd", x496, x497) -> let s = (Jit.unify_sync !rv1 x496) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x497) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "gcd" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; ((pl_callable "gcd" [| !rv1; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p17_c1_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p17_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group6 () = ()

(* ==========================================================================
   user:meaning/3

   %% clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!.
   %% clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!.
   %% clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus_tree", 1) -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("plus_tree", x498) -> let s = (match pl_deref x498 with
  | `Compound2 ("append", x499, x500) -> let s = (rv1 := x499; 1) in if s <> 1 then s else let s = (rv0 := x500; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x501, x502) -> let s = (match pl_deref x501 with
  | `Compound2 ("meaning", x503, x504) -> let s = (match pl_deref x503 with
  | `Compound1 ("plus_tree", x505) -> let s = (Jit.unify_sync !rv1 x505) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x504) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv1 |]) :> plTerm); !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else let s = (match pl_deref x502 with
  | `Compound2 ("meaning", x506, x507) -> let s = (match pl_deref x506 with
  | `Compound1 ("plus_tree", x508) -> let s = (Jit.unify_sync !rv0 x508) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x507) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv1 |]) :> plTerm); !rv2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p18_c0_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p18_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("plus_tree", x509) -> let s = (match pl_deref x509 with
  | `Compound1 ("plus_fringe", x510) -> let s = (rv0 := x510; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus_fringe" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus_fringe" 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("fix", x511) -> let s = (match pl_deref x511 with
  | `Compound2 ("meaning", x512, x513) -> let s = (Jit.unify_sync !rv0 x512) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x513) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| ((pl_callable "meaning" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p18_c1_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p18_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("plus_tree", x514) -> let s = (match pl_deref x514 with
  | `Compound2 ("delete", x515, x516) -> let s = (rv1 := x515; 1) in if s <> 1 then s else let s = (rv0 := x516; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "delete" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "delete" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x517 = xs.(0) in let x518 = xs.(1) in let x519 = xs.(2) in let s = (match pl_deref x517 with
  | `Compound2 ("boyer_member", x520, x521) -> let s = (Jit.unify_sync !rv1 x520) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x521) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else let s = (match pl_deref x518 with
  | `Compound2 ("boyer_difference", x522, x523) -> let s = (match pl_deref x522 with
  | `Compound2 ("meaning", x524, x525) -> let s = (match pl_deref x524 with
  | `Compound1 ("plus_tree", x526) -> let s = (Jit.unify_sync !rv0 x526) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x525) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else let s = (match pl_deref x523 with
  | `Compound2 ("meaning", x527, x528) -> let s = (Jit.unify_sync !rv1 x527) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x528) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm); ((pl_callable "meaning" [| !rv1; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else let s = (match pl_deref x519 with
  | `Compound2 ("meaning", x529, x530) -> let s = (match pl_deref x529 with
  | `Compound1 ("plus_tree", x531) -> let s = (Jit.unify_sync !rv0 x531) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus_tree" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x530) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "boyer_member" [| !rv1; !rv0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm); ((pl_callable "meaning" [| !rv1; !rv2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p18_c2_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p18_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group7 () = ()

(* ==========================================================================
   user:exp/3

   %% clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!.
   %% clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x71, x72) -> let s = (rv2 := x71; 1) in if s <> 1 then s else let s = (rv1 := x72; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("times", x73, x74) -> let s = (match pl_deref x73 with
  | `Compound2 ("exp", x75, x76) -> let s = (Jit.unify_sync !rv0 x75) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x76) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exp" 2) in if s <> 1 then s else let s = (match pl_deref x74 with
  | `Compound2 ("exp", x77, x78) -> let s = (Jit.unify_sync !rv0 x77) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x78) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "exp" [| !rv0; !rv2 |]) :> plTerm); ((pl_callable "exp" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in 
    p2_c0_body v0 v2 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x79, x80) -> let s = (rv2 := x79; 1) in if s <> 1 then s else let s = (rv1 := x80; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("exp", x81, x82) -> let s = (match pl_deref x81 with
  | `Compound2 ("exp", x83, x84) -> let s = (Jit.unify_sync !rv0 x83) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x84) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exp" 2) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x82) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| ((pl_callable "exp" [| !rv0; !rv2 |]) :> plTerm); !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exp" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in 
    p2_c1_body v0 v2 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v2 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group8 () = ()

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
and p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p20_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p20_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p20_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p20_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add1", 1) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt) | ("plus", 2) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p20_c0 a0 a1 a2 ctx cc alt)
  | _ -> p20_c0 a0 a1 a2 ctx cc alt

(* clause 0:  boyer_difference(V0,V0,zero):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k970; 1 | t -> Jit.atomic_status t k970) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p20_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k971 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x972, x973) -> let s = (rv1 := x972; 1) in if s <> 1 then s else let s = (rv0 := x973; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("fix", x974) -> let s = (Jit.unify_sync !rv0 x974) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p20_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x975, x976) -> let s = (rv1 := x975; 1) in if s <> 1 then s else let s = (rv0 := x976; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("fix", x977) -> let s = (Jit.unify_sync !rv1 x977) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p20_c2_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c2_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x978, x979) -> let s = (rv1 := x978; 1) in if s <> 1 then s else let s = (rv0 := x979; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x980, x981) -> let s = (Jit.unify_sync !rv1 x980) in if s <> 1 then s else let s = (rv2 := x981; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("boyer_difference", x982, x983) -> let s = (Jit.unify_sync !rv0 x982) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x983) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p20_c3_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x984, x985) -> let s = (rv2 := x984; 1) in if s <> 1 then s else let s = (match pl_deref x985 with
  | `Compound2 ("plus", x986, x987) -> let s = (rv1 := x986; 1) in if s <> 1 then s else let s = (rv0 := x987; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv2; ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x988, x989) -> let s = (Jit.unify_sync !rv2 x988) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x989) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p20_c4_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c4_body v2 v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c5_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("add1", x990) -> let s = (match pl_deref x990 with
  | `Compound2 ("plus", x991, x992) -> let s = (rv1 := x991; 1) in if s <> 1 then s else let s = (rv0 := x992; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("add1", x993) -> let s = (Jit.unify_sync !rv1 x993) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p20_c5_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c5_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c5_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c6_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("add1", x994) -> let s = (match pl_deref x994 with
  | `Compound1 ("add1", x995) -> let s = (rv0 := x995; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "add1" [| !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k996; 1 | t -> Jit.atomic_status t k996) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("fix", x997) -> let s = (Jit.unify_sync !rv0 x997) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p20_c6_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p20_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k998 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c6_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c6_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group9 () = ()

(* ==========================================================================
   user:times/3

   %% clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!.
   %% clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!.
   %% clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!.
   %% clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p22 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x1022, x1023) -> let s = (rv2 := x1022; 1) in if s <> 1 then s else let s = (rv1 := x1023; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x1024, x1025) -> let s = (match pl_deref x1024 with
  | `Compound2 ("times", x1026, x1027) -> let s = (Jit.unify_sync !rv0 x1026) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x1027) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else let s = (match pl_deref x1025 with
  | `Compound2 ("times", x1028, x1029) -> let s = (Jit.unify_sync !rv0 x1028) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x1029) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "times" [| !rv0; !rv2 |]) :> plTerm); ((pl_callable "times" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in 
    p22_c0_body v0 v2 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p22_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x1030, x1031) -> let s = (rv1 := x1030; 1) in if s <> 1 then s else let s = (rv0 := x1031; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("times", x1032, x1033) -> let s = (Jit.unify_sync !rv1 x1032) in if s <> 1 then s else let s = (match pl_deref x1033 with
  | `Compound2 ("times", x1034, x1035) -> let s = (Jit.unify_sync !rv0 x1034) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x1035) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv1; ((pl_callable "times" [| !rv0; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p22_c1_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p22_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("boyer_difference", x1036, x1037) -> let s = (rv2 := x1036; 1) in if s <> 1 then s else let s = (rv1 := x1037; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("boyer_difference", x1038, x1039) -> let s = (match pl_deref x1038 with
  | `Compound2 ("times", x1040, x1041) -> let s = (Jit.unify_sync !rv2 x1040) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x1041) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else let s = (match pl_deref x1039 with
  | `Compound2 ("times", x1042, x1043) -> let s = (Jit.unify_sync !rv1 x1042) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x1043) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "times" [| !rv2; !rv0 |]) :> plTerm); ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in 
    p22_c2_body v0 v2 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p22_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("add1", x1044) -> let s = (rv1 := x1044; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x1045 = xs.(0) in let x1046 = xs.(1) in let x1047 = xs.(2) in let s = (match pl_deref x1045 with
  | `Compound1 ("numberp", x1048) -> let s = (Jit.unify_sync !rv1 x1048) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x1046 with
  | `Compound2 ("plus", x1049, x1050) -> let s = (Jit.unify_sync !rv0 x1049) in if s <> 1 then s else let s = (match pl_deref x1050 with
  | `Compound2 ("times", x1051, x1052) -> let s = (Jit.unify_sync !rv0 x1051) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x1052) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv0; ((pl_callable "times" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else let s = (match pl_deref x1047 with
  | `Compound1 ("fix", x1053) -> let s = (Jit.unify_sync !rv0 x1053) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| !rv1 |]) :> plTerm); ((pl_callable "plus" [| !rv0; ((pl_callable "times" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p22_c3_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p22_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c3_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group10 () = ()

(* ==========================================================================
   user:reverse_loop/3

   %% clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!.
   %% clause 1:  reverse_loop(V0,[],reverse(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("append", x1056, x1057) -> let s = (match pl_deref x1056 with
  | `Compound1 ("reverse", x1058) -> let s = (Jit.unify_sync !rv0 x1058) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x1057) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| !rv0 |]) :> plTerm); !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p24_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p24_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  reverse_loop(V0,[],reverse(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("reverse", x1059) -> let s = (Jit.unify_sync !rv0 x1059) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p24_c1_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p24_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.dummy (fun alt -> Jit.unify a2 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group11 () = ()

(* ==========================================================================
   user:plus/3

   %% clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!.
   %% clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!.
   %% clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p3_c2 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c2 a0 a1 a2 ctx cc alt
  | `Atom s -> p3_c2 a0 a1 a2 ctx cc alt
  | `Int z -> p3_c2 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | _ -> p3_c2 a0 a1 a2 ctx cc alt)
  | _ -> p3_c2 a0 a1 a2 ctx cc alt

(* clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x85, x86) -> let s = (rv1 := x85; 1) in if s <> 1 then s else let s = (rv0 := x86; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x87, x88) -> let s = (Jit.unify_sync !rv1 x87) in if s <> 1 then s else let s = (match pl_deref x88 with
  | `Compound2 ("plus", x89, x90) -> let s = (Jit.unify_sync !rv0 x89) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x90) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; ((pl_callable "plus" [| !rv0; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p3_c0_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("remainder", x91, x92) -> let s = (rv1 := x91; 1) in if s <> 1 then s else let s = (rv0 := x92; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "remainder" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x93, x94) -> let s = (Jit.unify_sync !rv0 x93) in if s <> 1 then s else let s = (match pl_deref x94 with
  | `Compound2 ("quotient", x95, x96) -> let s = (Jit.unify_sync !rv1 x95) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x96) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "quotient" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; ((pl_callable "quotient" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("fix", x97) -> let s = (Jit.unify_sync !rv1 x97) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p3_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("add1", x98) -> let s = (rv1 := x98; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x99 = xs.(0) in let x100 = xs.(1) in let x101 = xs.(2) in let s = (match pl_deref x99 with
  | `Compound1 ("numberp", x102) -> let s = (Jit.unify_sync !rv1 x102) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (match pl_deref x100 with
  | `Compound1 ("add1", x103) -> let s = (match pl_deref x103 with
  | `Compound2 ("plus", x104, x105) -> let s = (Jit.unify_sync !rv0 x104) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x105) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else let s = (match pl_deref x101 with
  | `Compound1 ("add1", x106) -> let s = (Jit.unify_sync !rv0 x106) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| !rv1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p3_c2_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group12 () = ()

(* ==========================================================================
   user:myboyer_member/3

   %% clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!.
   %% clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!.
   %% clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("append", x107, x108) -> let s = (rv2 := x107; 1) in if s <> 1 then s else let s = (rv1 := x108; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("or", x109, x110) -> let s = (match pl_deref x109 with
  | `Compound2 ("boyer_member", x111, x112) -> let s = (Jit.unify_sync !rv0 x111) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x112) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else let s = (match pl_deref x110 with
  | `Compound2 ("boyer_member", x113, x114) -> let s = (Jit.unify_sync !rv0 x113) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x114) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "boyer_member" [| !rv0; !rv2 |]) :> plTerm); ((pl_callable "boyer_member" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in 
    p5_c0_body v0 v2 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("reverse", x115) -> let s = (rv1 := x115; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("boyer_member", x116, x117) -> let s = (Jit.unify_sync !rv0 x116) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x117) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p5_c1_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("intersect", x118, x119) -> let s = (rv2 := x118; 1) in if s <> 1 then s else let s = (rv1 := x119; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "intersect" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "intersect" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("and", x120, x121) -> let s = (match pl_deref x120 with
  | `Compound2 ("boyer_member", x122, x123) -> let s = (Jit.unify_sync !rv0 x122) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x123) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else let s = (match pl_deref x121 with
  | `Compound2 ("boyer_member", x124, x125) -> let s = (Jit.unify_sync !rv0 x124) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x125) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "boyer_member" [| !rv0; !rv2 |]) :> plTerm); ((pl_callable "boyer_member" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in 
    p5_c2_body v0 v2 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "intersect" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group13 () = ()

(* ==========================================================================
   user:quotient/3

   %% clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))).
   %% clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p6_c0 a0 a1 a2 ctx cc alt | ("times", 2) -> p6_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x126, x127) -> let s = (rv1 := x126; 1) in if s <> 1 then s else let s = (match pl_deref x127 with
  | `Compound2 ("plus", x128, x129) -> let s = (Jit.unify_sync !rv1 x128) in if s <> 1 then s else let s = (rv0 := x129; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv1; ((pl_callable "plus" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k130; 1 | t -> Jit.atomic_status t k130) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x131, x132) -> let s = (Jit.unify_sync !rv1 x131) in if s <> 1 then s else let s = (match pl_deref x132 with
  | `Compound2 ("quotient", x133, x134) -> let s = (Jit.unify_sync !rv0 x133) in if s <> 1 then s else let s = (match pl_deref x134 with `V _ as v -> Jit.bind_plain (v :> plTerm) k135; 1 | t -> Jit.atomic_status t k135) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| !rv0; k136 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "quotient" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; ((pl_callable "quotient" [| !rv0; k137 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p6_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k138 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k139 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x140, x141) -> let s = (rv1 := x140; 1) in if s <> 1 then s else let s = (rv0 := x141; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x142 = xs.(0) in let x143 = xs.(1) in let x144 = xs.(2) in let s = (match pl_deref x142 with
  | `Compound1 ("zerop", x145) -> let s = (Jit.unify_sync !rv1 x145) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x143 with `V _ as v -> Jit.bind_plain (v :> plTerm) k146; 1 | t -> Jit.atomic_status t k146) in if s <> 1 then s else let s = (match pl_deref x144 with
  | `Compound1 ("fix", x147) -> let s = (Jit.unify_sync !rv0 x147) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm); k148; ((pl_callable "fix" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p6_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k149; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group14 () = ()

(* ==========================================================================
   user:power_eval/3

   %% clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!.
   %% clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!.
   %% clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!.
   %% clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("big_plus", 4) -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt) | ("big_plus1", 3) -> p8_c0 a0 a1 a2 ctx cc alt | ("power_rep", 2) -> p8_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("big_plus1", xs) when Array.length xs = 3 -> let x152 = xs.(0) in let x153 = xs.(1) in let x154 = xs.(2) in let s = (rv0 := x152; 1) in if s <> 1 then s else let s = (rv1 := x153; 1) in if s <> 1 then s else let s = (rv2 := x154; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus1" [| !rv0; !rv1; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "big_plus1" 3) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x155, x156) -> let s = (match pl_deref x155 with
  | `Compound2 ("power_eval", x157, x158) -> let s = (Jit.unify_sync !rv0 x157) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x158) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| !rv0; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "power_eval" 2) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x156) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| !rv0; !rv2 |]) :> plTerm); !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    p8_c0_body v0 v1 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("power_rep", x159, x160) -> let s = (rv1 := x159; 1) in if s <> 1 then s else let s = (rv0 := x160; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "power_rep" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("fix", x161) -> let s = (Jit.unify_sync !rv1 x161) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p8_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("big_plus", xs) when Array.length xs = 4 -> let x162 = xs.(0) in let x163 = xs.(1) in let x164 = xs.(2) in let x165 = xs.(3) in let s = (rv0 := x162; 1) in if s <> 1 then s else let s = (rv1 := x163; 1) in if s <> 1 then s else let s = (rv2 := x164; 1) in if s <> 1 then s else let s = (rv3 := x165; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "big_plus" 4) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x166, x167) -> let s = (Jit.unify_sync !rv2 x166) in if s <> 1 then s else let s = (match pl_deref x167 with
  | `Compound2 ("plus", x168, x169) -> let s = (match pl_deref x168 with
  | `Compound2 ("power_eval", x170, x171) -> let s = (Jit.unify_sync !rv0 x170) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x171) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| !rv0; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "power_eval" 2) in if s <> 1 then s else let s = (match pl_deref x169 with
  | `Compound2 ("power_eval", x172, x173) -> let s = (Jit.unify_sync !rv1 x172) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x173) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "power_eval" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| !rv0; !rv3 |]) :> plTerm); ((pl_callable "power_eval" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| !rv0; !rv3 |]) :> plTerm); ((pl_callable "power_eval" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    p8_c2_body v0 v1 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p8_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("big_plus", xs) when Array.length xs = 4 -> let x174 = xs.(0) in let x175 = xs.(1) in let x176 = xs.(2) in let x177 = xs.(3) in let s = (match pl_deref x174 with
  | `Compound2 ("power_rep", x178, x179) -> let s = (rv1 := x178; 1) in if s <> 1 then s else let s = (rv0 := x179; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "power_rep" 2) in if s <> 1 then s else let s = (match pl_deref x175 with
  | `Compound2 ("power_rep", x180, x181) -> let s = (rv2 := x180; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x181) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "power_rep" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "power_rep" 2) in if s <> 1 then s else let s = (match pl_deref x176 with `V _ as v -> Jit.bind_plain (v :> plTerm) k182; 1 | t -> Jit.atomic_status t k182) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x177) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| !rv1; !rv0 |]) :> plTerm); ((pl_callable "power_rep" [| !rv2; !rv0 |]) :> plTerm); k183; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "big_plus" 4) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("plus", x184, x185) -> let s = (Jit.unify_sync !rv1 x184) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x185) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p8_c3_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p8_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k186; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group15 () = ()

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
and p19 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c24 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c25 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c26 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c27 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c28 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c29 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c30 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c31 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c32 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c33 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c34 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c35 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c36 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c37 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c38 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c39 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c40 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c41 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c42 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c43 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c44 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c45 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c46 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c47 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c48 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c49 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c50 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c51 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c52 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c53 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c54 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c55 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c56 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c57 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c58 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("and", 2) -> p19_c0 a0 a1 ctx cc alt | ("append", 2) -> p19_c1 a0 a1 ctx cc alt | ("assignment", 2) -> p19_c2 a0 a1 ctx cc alt | ("assume_false", 2) -> p19_c3 a0 a1 ctx cc alt | ("assume_true", 2) -> p19_c4 a0 a1 ctx cc alt | ("boolean", 1) -> p19_c5 a0 a1 ctx cc alt | ("boyer_difference", 2) -> p19_c10 a0 a1 ctx cc alt | ("boyer_member", 2) -> p19_c37 a0 a1 ctx cc alt | ("car", 1) -> p19_c6 a0 a1 ctx cc alt | ("compile", 1) -> p19_c7 a0 a1 ctx cc alt | ("count_list", 2) -> p19_c8 a0 a1 ctx cc alt | ("countps_", 2) -> p19_c9 a0 a1 ctx cc alt | ("divides", 2) -> p19_c11 a0 a1 ctx cc alt | ("dsort", 1) -> p19_c12 a0 a1 ctx cc alt | ("eqp", 2) -> p19_c13 a0 a1 ctx cc alt | ("equal", 2) -> p19_c14 a0 a1 ctx cc alt | ("even1", 1) -> p19_c15 a0 a1 ctx cc alt | ("exec", 3) -> p19_c16 a0 a1 ctx cc alt | ("exp", 2) -> p19_c17 a0 a1 ctx cc alt | ("fact_", 1) -> p19_c18 a0 a1 ctx cc alt | ("falsify", 1) -> p19_c19 a0 a1 ctx cc alt | ("fix", 1) -> p19_c20 a0 a1 ctx cc alt | ("flatten", 1) -> p19_c21 a0 a1 ctx cc alt | ("gcd", 2) -> p19_c22 a0 a1 ctx cc alt | ("get", 2) -> p19_c23 a0 a1 ctx cc alt | ("greatereqp", 2) -> p19_c24 a0 a1 ctx cc alt | ("greatereqpr", 2) -> p19_c25 a0 a1 ctx cc alt | ("greaterp", 2) -> p19_c26 a0 a1 ctx cc alt | ("if", 3) -> p19_c27 a0 a1 ctx cc alt | ("iff", 2) -> p19_c28 a0 a1 ctx cc alt | ("implies", 2) -> p19_c29 a0 a1 ctx cc alt | ("last", 1) -> p19_c30 a0 a1 ctx cc alt | ("length", 1) -> p19_c31 a0 a1 ctx cc alt | ("lesseqp", 2) -> p19_c32 a0 a1 ctx cc alt | ("lessp", 2) -> p19_c33 a0 a1 ctx cc alt | ("listp", 1) -> p19_c34 a0 a1 ctx cc alt | ("mc_flatten", 2) -> p19_c35 a0 a1 ctx cc alt | ("meaning", 2) -> p19_c36 a0 a1 ctx cc alt | ("not", 1) -> p19_c38 a0 a1 ctx cc alt | ("nth", 2) -> p19_c39 a0 a1 ctx cc alt | ("numberp", 1) -> p19_c40 a0 a1 ctx cc alt | ("or", 2) -> p19_c41 a0 a1 ctx cc alt | ("plus", 2) -> p19_c42 a0 a1 ctx cc alt | ("power_eval", 2) -> p19_c43 a0 a1 ctx cc alt | ("prime", 1) -> p19_c44 a0 a1 ctx cc alt | ("prime_list", 1) -> p19_c45 a0 a1 ctx cc alt | ("quotient", 2) -> p19_c46 a0 a1 ctx cc alt | ("remainder", 2) -> p19_c47 a0 a1 ctx cc alt | ("reverse", 1) -> p19_c49 a0 a1 ctx cc alt | ("reverse_", 1) -> p19_c48 a0 a1 ctx cc alt | ("reverse_loop", 2) -> p19_c50 a0 a1 ctx cc alt | ("samefringe", 2) -> p19_c51 a0 a1 ctx cc alt | ("sigma", 2) -> p19_c52 a0 a1 ctx cc alt | ("sort2", 1) -> p19_c53 a0 a1 ctx cc alt | ("tautology_checker", 1) -> p19_c54 a0 a1 ctx cc alt | ("times", 2) -> p19_c55 a0 a1 ctx cc alt | ("times_list", 1) -> p19_c56 a0 a1 ctx cc alt | ("value", 2) -> p19_c57 a0 a1 ctx cc alt | ("zerop", 1) -> p19_c58 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("and", x532, x533) -> let s = (rv0 := x532; 1) in if s <> 1 then s else let s = (rv1 := x533; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x534 = xs.(0) in let x535 = xs.(1) in let x536 = xs.(2) in let s = (Jit.unify_sync !rv0 x534) in if s <> 1 then s else let s = (match pl_deref x535 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x537 = xs.(0) in let x538 = xs.(1) in let x539 = xs.(2) in let s = (Jit.unify_sync !rv1 x537) in if s <> 1 then s else let s = (match pl_deref x538 with `V _ as v -> Jit.bind_plain (v :> plTerm) k540; 1 | t -> Jit.atomic_status t k540) in if s <> 1 then s else let s = (match pl_deref x539 with `V _ as v -> Jit.bind_plain (v :> plTerm) k541; 1 | t -> Jit.atomic_status t k541) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv1; k542; k543 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else let s = (match pl_deref x536 with `V _ as v -> Jit.bind_plain (v :> plTerm) k544; 1 | t -> Jit.atomic_status t k544) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv0; ((pl_callable "if" [| !rv1; k545; k546 |]) :> plTerm); k547 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "and" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k548; k549 |]) :> plTerm); k550 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("append", x551, x552) -> let s = (match pl_deref x551 with
  | `Compound2 ("append", x553, x554) -> let s = (rv2 := x553; 1) in if s <> 1 then s else let s = (rv1 := x554; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else let s = (rv0 := x552; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| ((pl_callable "append" [| !rv2; !rv1 |]) :> plTerm); !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("append", x555, x556) -> let s = (Jit.unify_sync !rv2 x555) in if s <> 1 then s else let s = (match pl_deref x556 with
  | `Compound2 ("append", x557, x558) -> let s = (Jit.unify_sync !rv1 x557) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x558) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| !rv2; ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c1_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c2_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("assignment", x559, x560) -> let s = (rv1 := x559; 1) in if s <> 1 then s else let s = (match pl_deref x560 with
  | `Compound2 ("append", x561, x562) -> let s = (rv0 := x561; 1) in if s <> 1 then s else let s = (rv2 := x562; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv0; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "assignment" [| !rv1; ((pl_callable "append" [| !rv0; !rv2 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "assignment" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x563 = xs.(0) in let x564 = xs.(1) in let x565 = xs.(2) in let s = (match pl_deref x563 with
  | `Compound2 ("assignedp", x566, x567) -> let s = (Jit.unify_sync !rv1 x566) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x567) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "assignedp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "assignedp" 2) in if s <> 1 then s else let s = (match pl_deref x564 with
  | `Compound2 ("assignment", x568, x569) -> let s = (Jit.unify_sync !rv1 x568) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x569) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "assignment" 2) in if s <> 1 then s else let s = (match pl_deref x565 with
  | `Compound2 ("assignment", x570, x571) -> let s = (Jit.unify_sync !rv1 x570) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x571) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "assignment" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "assignedp" [| !rv1; !rv0 |]) :> plTerm); ((pl_callable "assignment" [| !rv1; !rv0 |]) :> plTerm); ((pl_callable "assignment" [| !rv1; !rv2 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    p19_c2_body v1 v0 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c3_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("assume_false", x572, x573) -> let s = (rv1 := x572; 1) in if s <> 1 then s else let s = (rv0 := x573; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "assume_false" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "assume_false" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("cons", x574, x575) -> let s = (match pl_deref x574 with
  | `Compound2 ("cons", x576, x577) -> let s = (Jit.unify_sync !rv1 x576) in if s <> 1 then s else let s = (match pl_deref x577 with `V _ as v -> Jit.bind_plain (v :> plTerm) k578; 1 | t -> Jit.atomic_status t k578) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| !rv1; k579 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x575) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| !rv1; k580 |]) :> plTerm); !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c3_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k581 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c3_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c3_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c4_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("assume_true", x582, x583) -> let s = (rv1 := x582; 1) in if s <> 1 then s else let s = (rv0 := x583; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "assume_true" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "assume_true" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("cons", x584, x585) -> let s = (match pl_deref x584 with
  | `Compound2 ("cons", x586, x587) -> let s = (Jit.unify_sync !rv1 x586) in if s <> 1 then s else let s = (match pl_deref x587 with `V _ as v -> Jit.bind_plain (v :> plTerm) k588; 1 | t -> Jit.atomic_status t k588) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| !rv1; k589 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x585) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| !rv1; k590 |]) :> plTerm); !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "cons" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c4_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c4_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k591 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c4_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c5_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("boolean", x592) -> let s = (rv0 := x592; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "boolean" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "boolean" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("or", x593, x594) -> let s = (match pl_deref x593 with
  | `Compound2 ("equal", x595, x596) -> let s = (Jit.unify_sync !rv0 x595) in if s <> 1 then s else let s = (match pl_deref x596 with `V _ as v -> Jit.bind_plain (v :> plTerm) k597; 1 | t -> Jit.atomic_status t k597) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k598 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x594 with
  | `Compound2 ("equal", x599, x600) -> let s = (Jit.unify_sync !rv0 x599) in if s <> 1 then s else let s = (match pl_deref x600 with `V _ as v -> Jit.bind_plain (v :> plTerm) k601; 1 | t -> Jit.atomic_status t k601) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k602 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k603 |]) :> plTerm); ((pl_callable "equal" [| !rv0; k604 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c5_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c5_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boolean" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k605 |]) :> plTerm); ((pl_callable "equal" [| v0; k606 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c5_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c5_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c6_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("car", x607) -> let s = (match pl_deref x607 with
  | `Compound1 ("gopher", x608) -> let s = (rv0 := x608; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "gopher" 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "car" [| ((pl_callable "gopher" [| !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "car" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x609 = xs.(0) in let x610 = xs.(1) in let x611 = xs.(2) in let s = (match pl_deref x609 with
  | `Compound1 ("listp", x612) -> let s = (Jit.unify_sync !rv0 x612) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "listp" 1) in if s <> 1 then s else let s = (match pl_deref x610 with
  | `Compound1 ("car", x613) -> let s = (match pl_deref x613 with
  | `Compound1 ("flatten", x614) -> let s = (Jit.unify_sync !rv0 x614) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "flatten" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "car" 1) in if s <> 1 then s else let s = (match pl_deref x611 with `V _ as v -> Jit.bind_plain (v :> plTerm) k615; 1 | t -> Jit.atomic_status t k615) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| !rv0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| !rv0 |]) :> plTerm) |]) :> plTerm); k616 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c6_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c6_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k617 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c6_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c6_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c7_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("compile", x618) -> let s = (rv0 := x618; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "compile" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "compile" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("reverse", x619) -> let s = (match pl_deref x619 with
  | `Compound2 ("codegen", x620, x621) -> let s = (match pl_deref x620 with
  | `Compound1 ("optimize", x622) -> let s = (Jit.unify_sync !rv0 x622) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "optimize" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "optimize" 1) in if s <> 1 then s else let s = (match pl_deref x621 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "codegen" [| ((pl_callable "optimize" [| !rv0 |]) :> plTerm); Jit.dummy |]) :> plTerm))
  | t -> Jit.compound_mismatch t "codegen" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| !rv0 |]) :> plTerm); Jit.dummy |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c7_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c7_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "compile" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.dummy |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c7_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c7_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c8_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("count_list", x623, x624) -> let s = (rv1 := x623; 1) in if s <> 1 then s else let s = (match pl_deref x624 with
  | `Compound2 ("sort_lp", x625, x626) -> let s = (rv2 := x625; 1) in if s <> 1 then s else let s = (rv0 := x626; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "sort_lp" [| !rv2; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "sort_lp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "count_list" [| !rv1; ((pl_callable "sort_lp" [| !rv2; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "count_list" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("plus", x627, x628) -> let s = (match pl_deref x627 with
  | `Compound2 ("count_list", x629, x630) -> let s = (Jit.unify_sync !rv1 x629) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x630) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "count_list" 2) in if s <> 1 then s else let s = (match pl_deref x628 with
  | `Compound2 ("count_list", x631, x632) -> let s = (Jit.unify_sync !rv1 x631) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x632) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "count_list" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "count_list" [| !rv1; !rv2 |]) :> plTerm); ((pl_callable "count_list" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v0 = !rv0 in 
    p19_c8_body v1 v2 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c8_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c8_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c8_body v1 v2 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c9_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("countps_", x633, x634) -> let s = (rv0 := x633; 1) in if s <> 1 then s else let s = (rv1 := x634; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "countps_" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "countps_" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("countps_loop", xs) when Array.length xs = 3 -> let x635 = xs.(0) in let x636 = xs.(1) in let x637 = xs.(2) in let s = (Jit.unify_sync !rv0 x635) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x636) in if s <> 1 then s else let s = (match pl_deref x637 with `V _ as v -> Jit.bind_plain (v :> plTerm) k638; 1 | t -> Jit.atomic_status t k638) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "countps_loop" [| !rv0; !rv1; k639 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "countps_loop" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c9_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c9_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "countps_" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "countps_loop" [| v0; v1; k640 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c9_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c9_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c10_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("boyer_difference", x641, x642) -> let s = (rv2 := x641; 1) in if s <> 1 then s else let s = (rv1 := x642; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "boyer_difference" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c10_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c10_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c10_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c10_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c11_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("divides", x643, x644) -> let s = (rv0 := x643; 1) in if s <> 1 then s else let s = (rv1 := x644; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "divides" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "divides" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("zerop", x645) -> let s = (match pl_deref x645 with
  | `Compound2 ("remainder", x646, x647) -> let s = (Jit.unify_sync !rv1 x646) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x647) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "remainder" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "remainder" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| ((pl_callable "remainder" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c11_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c11_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "divides" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c11_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c11_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 12:  equal(dsort(V0),sort2(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c12_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("dsort", x648) -> let s = (rv0 := x648; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "dsort" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "dsort" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("sort2", x649) -> let s = (Jit.unify_sync !rv0 x649) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "sort2" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c12_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c12_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "dsort" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "sort2" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c12_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c12_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c13_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("eqp", x650, x651) -> let s = (rv1 := x650; 1) in if s <> 1 then s else let s = (rv0 := x651; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "eqp" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "eqp" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("equal", x652, x653) -> let s = (match pl_deref x652 with
  | `Compound1 ("fix", x654) -> let s = (Jit.unify_sync !rv1 x654) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else let s = (match pl_deref x653 with
  | `Compound1 ("fix", x655) -> let s = (Jit.unify_sync !rv0 x655) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| !rv1 |]) :> plTerm); ((pl_callable "fix" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c13_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c13_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "eqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c13_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c13_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c14_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("equal", x656, x657) -> let s = (rv2 := x656; 1) in if s <> 1 then s else let s = (rv1 := x657; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "equal" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c14_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c14_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "equal" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c14_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c14_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c15_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("even1", x658) -> let s = (rv0 := x658; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "even1" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "even1" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x659 = xs.(0) in let x660 = xs.(1) in let x661 = xs.(2) in let s = (match pl_deref x659 with
  | `Compound1 ("zerop", x662) -> let s = (Jit.unify_sync !rv0 x662) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x660 with `V _ as v -> Jit.bind_plain (v :> plTerm) k663; 1 | t -> Jit.atomic_status t k663) in if s <> 1 then s else let s = (match pl_deref x661 with
  | `Compound1 ("odd", x664) -> let s = (match pl_deref x664 with
  | `Compound1 ("decr", x665) -> let s = (Jit.unify_sync !rv0 x665) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "decr" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "odd" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "odd" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm); k666; ((pl_callable "odd" [| ((pl_callable "decr" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c15_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c15_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "even1" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k667; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c15_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c15_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c16_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("exec", xs) when Array.length xs = 3 -> let x668 = xs.(0) in let x669 = xs.(1) in let x670 = xs.(2) in let s = (match pl_deref x668 with
  | `Compound2 ("append", x671, x672) -> let s = (rv1 := x671; 1) in if s <> 1 then s else let s = (rv0 := x672; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else let s = (rv2 := x669; 1) in if s <> 1 then s else let s = (rv3 := x670; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "exec" [| ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "exec" 3) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("exec", xs) when Array.length xs = 3 -> let x673 = xs.(0) in let x674 = xs.(1) in let x675 = xs.(2) in let s = (Jit.unify_sync !rv0 x673) in if s <> 1 then s else let s = (match pl_deref x674 with
  | `CompoundN ("exec", xs) when Array.length xs = 3 -> let x676 = xs.(0) in let x677 = xs.(1) in let x678 = xs.(2) in let s = (Jit.unify_sync !rv1 x676) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x677) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x678) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| !rv1; !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exec" 3) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x675) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| !rv0; ((pl_callable "exec" [| !rv1; !rv2; !rv3 |]) :> plTerm); !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exec" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    p19_c16_body v1 v0 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c16_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c16_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c16_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c17_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("exp", x679, x680) -> let s = (rv2 := x679; 1) in if s <> 1 then s else let s = (rv1 := x680; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "exp" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c17_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c17_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c17_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c17_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 18:  equal(fact_(V0),fact_loop(V0,1)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c18_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("fact_", x681) -> let s = (rv0 := x681; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fact_" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fact_" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("fact_loop", x682, x683) -> let s = (Jit.unify_sync !rv0 x682) in if s <> 1 then s else let s = (match pl_deref x683 with `V _ as v -> Jit.bind_plain (v :> plTerm) k684; 1 | t -> Jit.atomic_status t k684) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "fact_loop" [| !rv0; k685 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "fact_loop" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c18_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c18_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c18_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fact_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fact_loop" [| v0; k686 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c18_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c18_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c19_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("falsify", x687) -> let s = (rv0 := x687; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "falsify" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "falsify" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("falsify1", x688, x689) -> let s = (match pl_deref x688 with
  | `Compound1 ("normalize", x690) -> let s = (Jit.unify_sync !rv0 x690) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "normalize" 1) in if s <> 1 then s else let s = (match pl_deref x689 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "falsify1" [| ((pl_callable "normalize" [| !rv0 |]) :> plTerm); Jit.dummy |]) :> plTerm))
  | t -> Jit.compound_mismatch t "falsify1" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c19_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c19_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c19_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "falsify" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.dummy |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c19_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c19_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c20_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("fix", x691) -> let s = (rv0 := x691; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "fix" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "fix" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x692 = xs.(0) in let x693 = xs.(1) in let x694 = xs.(2) in let s = (match pl_deref x692 with
  | `Compound1 ("numberp", x695) -> let s = (Jit.unify_sync !rv0 x695) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x693) in if s <> 1 then s else let s = (match pl_deref x694 with `V _ as v -> Jit.bind_plain (v :> plTerm) k696; 1 | t -> Jit.atomic_status t k696) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm); !rv0; k697 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c20_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c20_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c20_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k698 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c20_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c20_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c21_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("flatten", x699) -> let s = (match pl_deref x699 with
  | `Compound1 ("cdr", x700) -> let s = (match pl_deref x700 with
  | `Compound1 ("gopher", x701) -> let s = (rv0 := x701; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "gopher" 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "gopher" [| !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "cdr" 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x702 = xs.(0) in let x703 = xs.(1) in let x704 = xs.(2) in let s = (match pl_deref x702 with
  | `Compound1 ("listp", x705) -> let s = (Jit.unify_sync !rv0 x705) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "listp" 1) in if s <> 1 then s else let s = (match pl_deref x703 with
  | `Compound1 ("cdr", x706) -> let s = (match pl_deref x706 with
  | `Compound1 ("flatten", x707) -> let s = (Jit.unify_sync !rv0 x707) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "flatten" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "cdr" 1) in if s <> 1 then s else let s = (match pl_deref x704 with `V _ as v -> Jit.bind_plain (v :> plTerm) k708; 1 | t -> Jit.unify_sync t k708) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| !rv0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| !rv0 |]) :> plTerm) |]) :> plTerm); k709 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c21_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c21_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c21_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k710 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c21_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c21_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c22_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("gcd", x711, x712) -> let s = (rv2 := x711; 1) in if s <> 1 then s else let s = (rv1 := x712; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "gcd" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "gcd" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c22_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c22_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c22_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "gcd" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c22_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c22_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c23_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("get", x713, x714) -> let s = (rv1 := x713; 1) in if s <> 1 then s else let s = (match pl_deref x714 with
  | `CompoundN ("set", xs) when Array.length xs = 3 -> let x715 = xs.(0) in let x716 = xs.(1) in let x717 = xs.(2) in let s = (rv0 := x715; 1) in if s <> 1 then s else let s = (rv2 := x716; 1) in if s <> 1 then s else let s = (rv3 := x717; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| !rv0; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "set" 3) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| !rv1; ((pl_callable "set" [| !rv0; !rv2; !rv3 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "get" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x718 = xs.(0) in let x719 = xs.(1) in let x720 = xs.(2) in let s = (match pl_deref x718 with
  | `Compound2 ("eqp", x721, x722) -> let s = (Jit.unify_sync !rv1 x721) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x722) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "eqp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "eqp" 2) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x719) in if s <> 1 then s else let s = (match pl_deref x720 with
  | `Compound2 ("get", x723, x724) -> let s = (Jit.unify_sync !rv1 x723) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x724) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "get" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "get" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "eqp" [| !rv1; !rv0 |]) :> plTerm); !rv2; ((pl_callable "get" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    p19_c23_body v1 v0 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c23_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c23_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c23_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c23_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c24_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("greatereqp", x725, x726) -> let s = (rv1 := x725; 1) in if s <> 1 then s else let s = (rv0 := x726; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqp" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "greatereqp" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("not", x727) -> let s = (match pl_deref x727 with
  | `Compound2 ("lessp", x728, x729) -> let s = (Jit.unify_sync !rv1 x728) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x729) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c24_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c24_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c24_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c24_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c24_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c25_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("greatereqpr", x730, x731) -> let s = (rv1 := x730; 1) in if s <> 1 then s else let s = (rv0 := x731; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqpr" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "greatereqpr" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("not", x732) -> let s = (match pl_deref x732 with
  | `Compound2 ("lessp", x733, x734) -> let s = (Jit.unify_sync !rv1 x733) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x734) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c25_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c25_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c25_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c25_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c25_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c26 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c26_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("greaterp", x735, x736) -> let s = (rv0 := x735; 1) in if s <> 1 then s else let s = (rv1 := x736; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "greaterp" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "greaterp" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("lessp", x737, x738) -> let s = (Jit.unify_sync !rv1 x737) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x738) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c26_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c26_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c26_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c26_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c26_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c27 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c27_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x739 = xs.(0) in let x740 = xs.(1) in let x741 = xs.(2) in let s = (match pl_deref x739 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x742 = xs.(0) in let x743 = xs.(1) in let x744 = xs.(2) in let s = (rv0 := x742; 1) in if s <> 1 then s else let s = (rv1 := x743; 1) in if s <> 1 then s else let s = (rv4 := x744; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| !rv0; !rv1; !rv4 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else let s = (rv2 := x740; 1) in if s <> 1 then s else let s = (rv3 := x741; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv4 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| ((pl_callable "if" [| !rv0; !rv1; !rv4 |]) :> plTerm); !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x745 = xs.(0) in let x746 = xs.(1) in let x747 = xs.(2) in let s = (Jit.unify_sync !rv0 x745) in if s <> 1 then s else let s = (match pl_deref x746 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x748 = xs.(0) in let x749 = xs.(1) in let x750 = xs.(2) in let s = (Jit.unify_sync !rv1 x748) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x749) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x750) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv1; !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else let s = (match pl_deref x747 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x751 = xs.(0) in let x752 = xs.(1) in let x753 = xs.(2) in let s = (Jit.unify_sync !rv4 x751) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x752) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x753) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv4; !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv0; ((pl_callable "if" [| !rv1; !rv2; !rv3 |]) :> plTerm); ((pl_callable "if" [| !rv4; !rv2; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v4 = !rv4 in let v2 = !rv2 in let v3 = !rv3 in 
    p19_c27_body v0 v1 v4 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c27_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c27_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c27_body v0 v1 v4 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c27_body v0 v1 v4 v2 v3 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c28 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c28_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("iff", x754, x755) -> let s = (rv0 := x754; 1) in if s <> 1 then s else let s = (rv1 := x755; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "iff" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "iff" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("and", x756, x757) -> let s = (match pl_deref x756 with
  | `Compound2 ("implies", x758, x759) -> let s = (Jit.unify_sync !rv0 x758) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x759) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| !rv0; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else let s = (match pl_deref x757 with
  | `Compound2 ("implies", x760, x761) -> let s = (Jit.unify_sync !rv1 x760) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x761) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| !rv0; !rv1 |]) :> plTerm); ((pl_callable "implies" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c28_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c28_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c28_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "iff" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c28_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c28_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c29_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("implies", x762, x763) -> let s = (rv0 := x762; 1) in if s <> 1 then s else let s = (rv1 := x763; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x764 = xs.(0) in let x765 = xs.(1) in let x766 = xs.(2) in let s = (Jit.unify_sync !rv0 x764) in if s <> 1 then s else let s = (match pl_deref x765 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x767 = xs.(0) in let x768 = xs.(1) in let x769 = xs.(2) in let s = (Jit.unify_sync !rv1 x767) in if s <> 1 then s else let s = (match pl_deref x768 with `V _ as v -> Jit.bind_plain (v :> plTerm) k770; 1 | t -> Jit.atomic_status t k770) in if s <> 1 then s else let s = (match pl_deref x769 with `V _ as v -> Jit.bind_plain (v :> plTerm) k771; 1 | t -> Jit.atomic_status t k771) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv1; k772; k773 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else let s = (match pl_deref x766 with `V _ as v -> Jit.bind_plain (v :> plTerm) k774; 1 | t -> Jit.atomic_status t k774) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv0; ((pl_callable "if" [| !rv1; k775; k776 |]) :> plTerm); k777 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c29_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c29_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c29_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k778; k779 |]) :> plTerm); k780 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c29_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c29_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c30 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c30_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("last", x781) -> let s = (match pl_deref x781 with
  | `Compound2 ("append", x782, x783) -> let s = (rv1 := x782; 1) in if s <> 1 then s else let s = (rv0 := x783; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "last" [| ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "last" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x784 = xs.(0) in let x785 = xs.(1) in let x786 = xs.(2) in let s = (match pl_deref x784 with
  | `Compound1 ("listp", x787) -> let s = (Jit.unify_sync !rv0 x787) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "listp" 1) in if s <> 1 then s else let s = (match pl_deref x785 with
  | `Compound1 ("last", x788) -> let s = (Jit.unify_sync !rv0 x788) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "last" 1) in if s <> 1 then s else let s = (match pl_deref x786 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x789 = xs.(0) in let x790 = xs.(1) in let x791 = xs.(2) in let s = (match pl_deref x789 with
  | `Compound1 ("listp", x792) -> let s = (Jit.unify_sync !rv1 x792) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "listp" 1) in if s <> 1 then s else let s = (match pl_deref x790 with
  | `Compound1 ("cons", x793) -> let s = (match pl_deref x793 with
  | `Compound1 ("car", x794) -> let s = (match pl_deref x794 with
  | `Compound1 ("last", x795) -> let s = (Jit.unify_sync !rv1 x795) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "last" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "last" [| !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "car" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "cons" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x791) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| !rv1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| !rv0 |]) :> plTerm); ((pl_callable "last" [| !rv0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| !rv1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| !rv1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c30_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c30_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c30_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c30_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c30_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 31:  equal(length(V1),V0):-mylength(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c31 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c31_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("length", x796) -> let s = (rv1 := x796; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "length" 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c31_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c31_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c31_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c31_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c31_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c32 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c32_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("lesseqp", x797, x798) -> let s = (rv0 := x797; 1) in if s <> 1 then s else let s = (rv1 := x798; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "lesseqp" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "lesseqp" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("not", x799) -> let s = (match pl_deref x799 with
  | `Compound2 ("lessp", x800, x801) -> let s = (Jit.unify_sync !rv1 x800) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x801) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c32_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c32_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c32_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c32_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c32_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c33 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c33_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("lessp", x802, x803) -> let s = (rv2 := x802; 1) in if s <> 1 then s else let s = (rv1 := x803; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "lessp" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c33_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c33_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c33_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c33_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c33_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 34:  equal(listp(gopher(V0)),listp(V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c34 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c34_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("listp", x804) -> let s = (match pl_deref x804 with
  | `Compound1 ("gopher", x805) -> let s = (rv0 := x805; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "gopher" 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "listp" [| ((pl_callable "gopher" [| !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "listp" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("listp", x806) -> let s = (Jit.unify_sync !rv0 x806) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "listp" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c34_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c34_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c34_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "listp" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c34_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c34_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c35 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c35_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("mc_flatten", x807, x808) -> let s = (rv1 := x807; 1) in if s <> 1 then s else let s = (rv0 := x808; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "mc_flatten" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "mc_flatten" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("append", x809, x810) -> let s = (match pl_deref x809 with
  | `Compound1 ("flatten", x811) -> let s = (Jit.unify_sync !rv1 x811) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x810) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "flatten" [| !rv1 |]) :> plTerm); !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c35_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c35_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c35_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c35_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c35_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c36 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c36_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("meaning", x812, x813) -> let s = (rv2 := x812; 1) in if s <> 1 then s else let s = (rv1 := x813; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "meaning" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "meaning" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c36_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c36_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c36_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "meaning" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c36_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c36_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c37 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c37_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("boyer_member", x814, x815) -> let s = (rv2 := x814; 1) in if s <> 1 then s else let s = (rv1 := x815; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_member" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "boyer_member" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c37_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c37_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c37_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c37_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c37_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 38:  equal(not(V0),if(V0,f,t)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c38 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c38_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("not", x816) -> let s = (rv0 := x816; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x817 = xs.(0) in let x818 = xs.(1) in let x819 = xs.(2) in let s = (Jit.unify_sync !rv0 x817) in if s <> 1 then s else let s = (match pl_deref x818 with `V _ as v -> Jit.bind_plain (v :> plTerm) k820; 1 | t -> Jit.atomic_status t k820) in if s <> 1 then s else let s = (match pl_deref x819 with `V _ as v -> Jit.bind_plain (v :> plTerm) k821; 1 | t -> Jit.atomic_status t k821) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv0; k822; k823 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c38_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c38_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c38_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k824; k825 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c38_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c38_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c39 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c39_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("nth", x826, x827) -> let s = (rv2 := x826; 1) in if s <> 1 then s else let s = (rv1 := x827; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "nth" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "nth" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c39_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c39_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c39_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "nth" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c39_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c39_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c40 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c40_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("numberp", x828) -> let s = (match pl_deref x828 with
  | `Compound2 ("greatest_factor", x829, x830) -> let s = (rv0 := x829; 1) in if s <> 1 then s else let s = (rv1 := x830; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "greatest_factor" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound1 ("not", x831) -> let s = (match pl_deref x831 with
  | `Compound2 ("and", x832, x833) -> let s = (match pl_deref x832 with
  | `Compound2 ("or", x834, x835) -> let s = (match pl_deref x834 with
  | `Compound1 ("zerop", x836) -> let s = (Jit.unify_sync !rv1 x836) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else let s = (match pl_deref x835 with
  | `Compound2 ("equal", x837, x838) -> let s = (Jit.unify_sync !rv1 x837) in if s <> 1 then s else let s = (match pl_deref x838 with `V _ as v -> Jit.bind_plain (v :> plTerm) k839; 1 | t -> Jit.atomic_status t k839) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv1; k840 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k841 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else let s = (match pl_deref x833 with
  | `Compound1 ("not", x842) -> let s = (match pl_deref x842 with
  | `Compound1 ("numberp", x843) -> let s = (Jit.unify_sync !rv0 x843) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k844 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| !rv1 |]) :> plTerm); ((pl_callable "equal" [| !rv1; k845 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c40_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c40_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c40_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k846 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c40_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c40_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c41 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c41_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("or", x847, x848) -> let s = (rv0 := x847; 1) in if s <> 1 then s else let s = (rv1 := x848; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "or" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("if", xs) when Array.length xs = 4 -> let x849 = xs.(0) in let x850 = xs.(1) in let x851 = xs.(2) in let x852 = xs.(3) in let s = (Jit.unify_sync !rv0 x849) in if s <> 1 then s else let s = (match pl_deref x850 with `V _ as v -> Jit.bind_plain (v :> plTerm) k853; 1 | t -> Jit.atomic_status t k853) in if s <> 1 then s else let s = (match pl_deref x851 with
  | `CompoundN ("if", xs) when Array.length xs = 3 -> let x854 = xs.(0) in let x855 = xs.(1) in let x856 = xs.(2) in let s = (Jit.unify_sync !rv1 x854) in if s <> 1 then s else let s = (match pl_deref x855 with `V _ as v -> Jit.bind_plain (v :> plTerm) k857; 1 | t -> Jit.atomic_status t k857) in if s <> 1 then s else let s = (match pl_deref x856 with `V _ as v -> Jit.bind_plain (v :> plTerm) k858; 1 | t -> Jit.atomic_status t k858) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv1; k859; k860 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 3) in if s <> 1 then s else let s = (match pl_deref x852 with `V _ as v -> Jit.bind_plain (v :> plTerm) k861; 1 | t -> Jit.atomic_status t k861) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| !rv0; k862; ((pl_callable "if" [| !rv1; k863; k864 |]) :> plTerm); k865 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "if" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c41_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c41_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c41_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "or" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k866; ((pl_callable "if" [| v1; k867; k868 |]) :> plTerm); k869 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c41_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c41_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c42 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c42_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("plus", x870, x871) -> let s = (rv2 := x870; 1) in if s <> 1 then s else let s = (rv1 := x871; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "plus" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c42_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c42_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c42_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c42_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c42_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c43 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c43_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("power_eval", x872, x873) -> let s = (rv2 := x872; 1) in if s <> 1 then s else let s = (rv1 := x873; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "power_eval" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "power_eval" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c43_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c43_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c43_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c43_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c43_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c44 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c44_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("prime", x874) -> let s = (rv0 := x874; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "prime" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "prime" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("and", x875, x876) -> let s = (match pl_deref x875 with
  | `Compound1 ("not", x877) -> let s = (match pl_deref x877 with
  | `Compound1 ("zerop", x878) -> let s = (Jit.unify_sync !rv0 x878) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x876 with
  | `Compound2 ("and", x879, x880) -> let s = (match pl_deref x879 with
  | `Compound1 ("not", x881) -> let s = (match pl_deref x881 with
  | `Compound2 ("equal", x882, x883) -> let s = (Jit.unify_sync !rv0 x882) in if s <> 1 then s else let s = (match pl_deref x883 with `V _ as v -> Jit.bind_plain (v :> plTerm) k884; 1 | t -> Jit.unify_sync t k884) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k885 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k886 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else let s = (match pl_deref x880 with
  | `Compound2 ("prime1", x887, x888) -> let s = (Jit.unify_sync !rv0 x887) in if s <> 1 then s else let s = (match pl_deref x888 with
  | `Compound1 ("decr", x889) -> let s = (Jit.unify_sync !rv0 x889) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "decr" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "prime1" [| !rv0; ((pl_callable "decr" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "prime1" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k890 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| !rv0; ((pl_callable "decr" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| !rv0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| !rv0; k891 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| !rv0; ((pl_callable "decr" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c44_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c44_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c44_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k892 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c44_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c44_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c45 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c45_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("prime_list", x893) -> let s = (match pl_deref x893 with
  | `Compound2 ("append", x894, x895) -> let s = (rv1 := x894; 1) in if s <> 1 then s else let s = (rv0 := x895; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "prime_list" [| ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "prime_list" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("and", x896, x897) -> let s = (match pl_deref x896 with
  | `Compound1 ("prime_list", x898) -> let s = (Jit.unify_sync !rv1 x898) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "prime_list" 1) in if s <> 1 then s else let s = (match pl_deref x897 with
  | `Compound1 ("prime_list", x899) -> let s = (Jit.unify_sync !rv0 x899) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "prime_list" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "prime_list" [| !rv1 |]) :> plTerm); ((pl_callable "prime_list" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c45_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c45_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c45_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c45_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c45_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c46 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c46_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("quotient", x900, x901) -> let s = (rv2 := x900; 1) in if s <> 1 then s else let s = (rv1 := x901; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "quotient" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c46_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c46_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c46_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c46_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c46_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c47 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c47_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("remainder", x902, x903) -> let s = (rv2 := x902; 1) in if s <> 1 then s else let s = (rv1 := x903; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "remainder" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c47_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c47_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c47_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c47_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c47_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 48:  equal(reverse_(V0),reverse_loop(V0,[])). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c48 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c48_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("reverse_", x904) -> let s = (rv0 := x904; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "reverse_" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("reverse_loop", x905, x906) -> let s = (Jit.unify_sync !rv0 x905) in if s <> 1 then s else let s = (match pl_deref x906 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "reverse_loop" [| !rv0; Jit.dummy |]) :> plTerm))
  | t -> Jit.compound_mismatch t "reverse_loop" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c48_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c48_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c48_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse_loop" [| v0; Jit.dummy |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c48_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c48_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c49 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c49_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("reverse", x907) -> let s = (match pl_deref x907 with
  | `Compound2 ("append", x908, x909) -> let s = (rv0 := x908; 1) in if s <> 1 then s else let s = (rv1 := x909; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv0; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "append" [| !rv0; !rv1 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("append", x910, x911) -> let s = (match pl_deref x910 with
  | `Compound1 ("reverse", x912) -> let s = (Jit.unify_sync !rv1 x912) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else let s = (match pl_deref x911 with
  | `Compound1 ("reverse", x913) -> let s = (Jit.unify_sync !rv0 x913) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "reverse" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| !rv1 |]) :> plTerm); ((pl_callable "reverse" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p19_c49_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c49_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c49_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c49_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c49_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c50 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c50_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("reverse_loop", x914, x915) -> let s = (rv2 := x914; 1) in if s <> 1 then s else let s = (rv1 := x915; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_loop" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "reverse_loop" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c50_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c50_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c50_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c50_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c50_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c51 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c51_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("samefringe", x916, x917) -> let s = (rv1 := x916; 1) in if s <> 1 then s else let s = (rv0 := x917; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "samefringe" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "samefringe" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("equal", x918, x919) -> let s = (match pl_deref x918 with
  | `Compound1 ("flatten", x920) -> let s = (Jit.unify_sync !rv1 x920) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else let s = (match pl_deref x919 with
  | `Compound1 ("flatten", x921) -> let s = (Jit.unify_sync !rv0 x921) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "flatten" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "flatten" [| !rv1 |]) :> plTerm); ((pl_callable "flatten" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c51_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c51_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c51_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c51_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c51_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c52 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c52_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("sigma", x922, x923) -> let s = (match pl_deref x922 with `V _ as v -> Jit.bind_plain (v :> plTerm) k924; 1 | t -> Jit.atomic_status t k924) in if s <> 1 then s else let s = (rv0 := x923; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "sigma" [| k925; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "sigma" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("quotient", x926, x927) -> let s = (match pl_deref x926 with
  | `Compound2 ("times", x928, x929) -> let s = (Jit.unify_sync !rv0 x928) in if s <> 1 then s else let s = (match pl_deref x929 with
  | `Compound1 ("add1", x930) -> let s = (Jit.unify_sync !rv0 x930) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "add1" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| !rv0; ((pl_callable "add1" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else let s = (match pl_deref x927 with `V _ as v -> Jit.bind_plain (v :> plTerm) k931; 1 | t -> Jit.atomic_status t k931) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| ((pl_callable "times" [| !rv0; ((pl_callable "add1" [| !rv0 |]) :> plTerm) |]) :> plTerm); k932 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "quotient" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c52_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c52_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c52_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sigma" [| k933; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k934 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c52_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c52_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c53 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c53_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("sort2", x935) -> let s = (match pl_deref x935 with
  | `Compound2 ("delete", x936, x937) -> let s = (rv1 := x936; 1) in if s <> 1 then s else let s = (rv0 := x937; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "delete" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "sort2" [| ((pl_callable "delete" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "sort2" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("delete", x938, x939) -> let s = (Jit.unify_sync !rv1 x938) in if s <> 1 then s else let s = (match pl_deref x939 with
  | `Compound1 ("sort2", x940) -> let s = (Jit.unify_sync !rv0 x940) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "sort2" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "delete" [| !rv1; ((pl_callable "sort2" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "delete" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c53_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c53_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c53_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c53_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c53_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c54 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c54_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("tautology_checker", x941) -> let s = (rv0 := x941; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "tautology_checker" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "tautology_checker" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("tautologyp", x942, x943) -> let s = (match pl_deref x942 with
  | `Compound1 ("normalize", x944) -> let s = (Jit.unify_sync !rv0 x944) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "normalize" 1) in if s <> 1 then s else let s = (match pl_deref x943 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| !rv0 |]) :> plTerm); Jit.dummy |]) :> plTerm))
  | t -> Jit.compound_mismatch t "tautologyp" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c54_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c54_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c54_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "tautology_checker" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.dummy |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c54_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c54_body v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c55 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c55_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("times", x945, x946) -> let s = (rv2 := x945; 1) in if s <> 1 then s else let s = (rv1 := x946; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p19_c55_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c55_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c55_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c55_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c55_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c56 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c56_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("times_list", x947) -> let s = (match pl_deref x947 with
  | `Compound2 ("append", x948, x949) -> let s = (rv1 := x948; 1) in if s <> 1 then s else let s = (rv0 := x949; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "append" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "times_list" [| ((pl_callable "append" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "times_list" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("times", x950, x951) -> let s = (match pl_deref x950 with
  | `Compound1 ("times_list", x952) -> let s = (Jit.unify_sync !rv1 x952) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times_list" 1) in if s <> 1 then s else let s = (match pl_deref x951 with
  | `Compound1 ("times_list", x953) -> let s = (Jit.unify_sync !rv0 x953) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times_list" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "times_list" [| !rv1 |]) :> plTerm); ((pl_callable "times_list" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "times" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c56_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c56_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c56_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c56_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c56_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 57:  equal(value(normalize(V1),V0),value(V1,V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c57 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c57_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("value", x954, x955) -> let s = (match pl_deref x954 with
  | `Compound1 ("normalize", x956) -> let s = (rv1 := x956; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "normalize" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "normalize" 1) in if s <> 1 then s else let s = (rv0 := x955; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "value" [| ((pl_callable "normalize" [| !rv1 |]) :> plTerm); !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "value" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("value", x957, x958) -> let s = (Jit.unify_sync !rv1 x957) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x958) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "value" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "value" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p19_c57_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c57_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c57_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "value" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c57_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c57_body v1 v0 (ctx:pl_context) cc alt =
  
  cc alt

(* clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c58 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c58_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("zerop", x959) -> let s = (rv0 := x959; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "zerop" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "zerop" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("or", x960, x961) -> let s = (match pl_deref x960 with
  | `Compound2 ("equal", x962, x963) -> let s = (Jit.unify_sync !rv0 x962) in if s <> 1 then s else let s = (match pl_deref x963 with `V _ as v -> Jit.bind_plain (v :> plTerm) k964; 1 | t -> Jit.atomic_status t k964) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| !rv0; k965 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "equal" 2) in if s <> 1 then s else let s = (match pl_deref x961 with
  | `Compound1 ("not", x966) -> let s = (match pl_deref x966 with
  | `Compound1 ("numberp", x967) -> let s = (Jit.unify_sync !rv0 x967) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "numberp" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| !rv0; k968 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "or" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p19_c58_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p19_c58_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c58_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "zerop" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k969 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c58_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c58_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group16 () = ()

(* ==========================================================================
   user:rewrite_args/3

   %% clause 0:  rewrite_args(0,V0,V1):-!.
   %% clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p0_c1 a0 a1 a2 ctx cc alt
  | #is_CONS -> p0_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> p0_c1 a0 a1 a2 ctx cc alt
  | `Int z -> if Z.equal z k9 then p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt) else p0_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p0_c1 a0 a1 a2 ctx cc alt
  | _ -> p0_c1 a0 a1 a2 ctx cc alt

(* clause 0:  rewrite_args(0,V0,V1):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k1; 1 | t -> Jit.atomic_status t k1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p0_c0_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k2 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    p0_c1_body v0 v1 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v1; v5 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v3; ((pl_callable "-" [| v0; k6 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:rewrite/2

   %% clause 0:  rewrite(V0,V0):-atomic(V0),!.
   %% clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)
  | `Int z -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  rewrite(V0,V0):-atomic(V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p9_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then !r187 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p9_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p9_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r189 [| v1; v5; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r189 [| v2; v5; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk188 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> plUnify v0 v2 (fun alt -> flush_wakeups kk188 alt) alt) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk188 alt) alt else plFail alt)) alt) alt else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

let rec jit_group17 () = ()

(* ==========================================================================
   user:boyer_member/2

   %% clause 0:  boyer_member(V1,[V1|V0]):-!.
   %% clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | `Int z -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | _ -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  boyer_member(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h246 = head_of_CONS c and t247 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h246) in if s <> 1 then s else (rv0 := t247; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p14_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p14_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv2 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h248 = head_of_CONS c and t249 = tail_of_CONS c in
                     let s = (rv1 := h248; 1) in if s <> 1 then s else (rv0 := t249; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    p14_c1_body v2 v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p14_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group18 () = ()

(* ==========================================================================
   user:truep/2

   %% clause 0:  truep(t,V0):-!.
   %% clause 1:  truep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p23_c1 a0 a1 ctx cc alt
  | #is_CONS -> p23_c1 a0 a1 ctx cc alt
  | `Atom s -> (match s with "t" -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt) | _ -> p23_c1 a0 a1 ctx cc alt)
  | `Int z -> p23_c1 a0 a1 ctx cc alt
  | #is_compound as c -> p23_c1 a0 a1 ctx cc alt
  | _ -> p23_c1 a0 a1 ctx cc alt

(* clause 0:  truep(t,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k1054; 1 | t -> Jit.atomic_status t k1054) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p23_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p23_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k1055 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  truep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p23_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p23_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group19 () = ()

(* ==========================================================================
   user:falsep/2

   %% clause 0:  falsep(f,V0):-!.
   %% clause 1:  falsep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p7_c1 a0 a1 ctx cc alt
  | #is_CONS -> p7_c1 a0 a1 ctx cc alt
  | `Atom s -> (match s with "f" -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt) | _ -> p7_c1 a0 a1 ctx cc alt)
  | `Int z -> p7_c1 a0 a1 ctx cc alt
  | #is_compound as c -> p7_c1 a0 a1 ctx cc alt
  | _ -> p7_c1 a0 a1 ctx cc alt

(* clause 0:  falsep(f,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k150; 1 | t -> Jit.atomic_status t k150) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p7_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k151 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  falsep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p7_c1_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group20 () = ()

(* ==========================================================================
   user:tautology/3

   %% clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p15_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p15_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p15_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p15_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p15_c0 a0 a1 a2 ctx cc alt
  | _ -> p15_c0 a0 a1 a2 ctx cc alt

(* clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    p15_c0_body v0 v1 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p15_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk251 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt250 = alt in let alt = plPushAlt (fun alt -> (let alt252 = alt in let alt = plPushAlt (fun alt -> (let alt253 = alt in plUnify v0 ((pl_callable "if" [| v4; v5; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun _ -> scc_prune alt253; let alt = alt253 in (let alt254 = alt in let alt = plPushAlt (fun alt -> (let alt255 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) ((Jit.cons v4 v1)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) ((Jit.cons v4 v2)) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk251 alt) alt else plFail alt)) alt) alt else plFail alt)) alt255 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt255; let alt = alt255 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk251 alt) alt else plFail alt)) alt) alt else plFail alt))) alt254 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v4) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt254; let alt = alt254 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk251 alt) alt else plFail alt)) alt) alt else plFail alt))) alt) alt)) alt252 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt252; let alt = alt252 in plFail alt) alt) alt else plFail alt))) alt250 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt250; let alt = alt250 in kk251 alt) alt) alt else plFail alt)))

let rec jit_group21 () = ()

(* ==========================================================================
   user:tautology/1

   %% clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | `Nil _ -> p4_c0 a0 ctx cc alt
  | #is_CONS -> p4_c0 a0 ctx cc alt
  | `Atom s -> p4_c0 a0 ctx cc alt
  | `Int z -> p4_c0 a0 ctx cc alt
  | #is_compound as c -> p4_c0 a0 ctx cc alt
  | _ -> p4_c0 a0 ctx cc alt

(* clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p4_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (Jit.dummy) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let rec jit_group22 () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 ctx cc alt
  | `Nil _ -> p11_c0 a0 a1 ctx cc alt
  | #is_CONS -> p11_c0 a0 a1 ctx cc alt
  | `Atom s -> p11_c0 a0 a1 ctx cc alt
  | `Int z -> p11_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p11_c0 a0 a1 ctx cc alt
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    p11_c0_body v1 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (Jit.dummy) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let rec jit_group23 () = ()

(* ==========================================================================
   user:data/1

   %% clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("implies", 2) -> p21_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("implies", x1004, x1005) -> let s = (match pl_deref x1004 with
  | `Compound2 ("and", x1006, x1007) -> let s = (match pl_deref x1006 with
  | `Compound2 ("implies", x1008, x1009) -> let s = (rv1 := x1008; 1) in if s <> 1 then s else let s = (rv4 := x1009; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| !rv1; !rv4 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else let s = (match pl_deref x1007 with
  | `Compound2 ("and", x1010, x1011) -> let s = (match pl_deref x1010 with
  | `Compound2 ("implies", x1012, x1013) -> let s = (Jit.unify_sync !rv4 x1012) in if s <> 1 then s else let s = (rv3 := x1013; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| !rv4; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else let s = (match pl_deref x1011 with
  | `Compound2 ("and", x1014, x1015) -> let s = (match pl_deref x1014 with
  | `Compound2 ("implies", x1016, x1017) -> let s = (Jit.unify_sync !rv3 x1016) in if s <> 1 then s else let s = (rv2 := x1017; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| !rv3; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else let s = (match pl_deref x1015 with
  | `Compound2 ("implies", x1018, x1019) -> let s = (Jit.unify_sync !rv2 x1018) in if s <> 1 then s else let s = (rv0 := x1019; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| !rv3; !rv2 |]) :> plTerm); ((pl_callable "implies" [| !rv2; !rv0 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| !rv4; !rv3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| !rv3; !rv2 |]) :> plTerm); ((pl_callable "implies" [| !rv2; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| !rv1; !rv4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| !rv4; !rv3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| !rv3; !rv2 |]) :> plTerm); ((pl_callable "implies" [| !rv2; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "and" 2) in if s <> 1 then s else let s = (match pl_deref x1005 with
  | `Compound2 ("implies", x1020, x1021) -> let s = (Jit.unify_sync !rv1 x1020) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x1021) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| !rv1; !rv4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| !rv4; !rv3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| !rv3; !rv2 |]) :> plTerm); ((pl_callable "implies" [| !rv2; !rv0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| !rv1; !rv0 |]) :> plTerm) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "implies" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v4 = !rv4 in let v3 = !rv3 in let v2 = !rv2 in let v0 = !rv0 in 
    p21_c0_body v1 v4 v3 v2 v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p21_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v4 v3 v2 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v4 v3 v2 v0 (ctx:pl_context) cc alt =
  
  plUnify v1 k1003 (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 k1002 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 k1001 (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 k1000 (fun alt -> flush_wakeups (fun alt ->
      plUnify v0 k999 cc alt) alt) alt) alt) alt) alt) alt) alt) alt

let () = Jit.register "0f51f8346a2d05a6c95ed061fd96296f" (fun () ->
  let batch = "0f51f8346a2d05a6c95ed061fd96296f" in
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
