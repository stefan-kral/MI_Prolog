[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* 0 *)
let k1 : plTerm = (plIntTerm 0)
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
let m3 = Jit.module_ "user"
let k4 : Z.t = (Z.of_string "1")
(* 1 *)
let k6 : plTerm = (plIntTerm 1)
let r7 = Jit.find_ref "user" "is" 2
let r8 = Jit.find_ref "user" "arg" 3
let k9 : Z.t = (Z.of_string "0")
(* 1 *)
let k22 : plTerm = (plIntTerm 1)
(* 1 *)
let k23 : plTerm = (plIntTerm 1)
(* 1 *)
let k24 : plTerm = (plIntTerm 1)
(* 1 *)
let k25 : plTerm = (plIntTerm 1)
(* 1 *)
let k26 : plTerm = (plIntTerm 1)
(* 1 *)
let k27 : plTerm = (plIntTerm 1)
(* 2 *)
let k99 : plTerm = (plIntTerm 2)
(* 2 *)
let k104 : plTerm = (plIntTerm 2)
(* 2 *)
let k105 : plTerm = (plIntTerm 2)
(* 2 *)
let k106 : plTerm = (plIntTerm 2)
(* 2 *)
let k107 : plTerm = (plIntTerm 2)
(* 2 *)
let k108 : plTerm = (plIntTerm 2)
(* zero *)
let k112 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k115 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k116 : plTerm = (`Atom "zero" : plTerm)
(* f *)
let k117 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k118 : plTerm = (`Atom "f" : plTerm)
(* zero *)
let k136 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k138 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k141 : plTerm = (`Atom "zero" : plTerm)
let r142 = Jit.find_ref "user" "atomic" 1
let r144 = Jit.find_ref "user" "functor" 3
(* 6 *)
let k152 : plTerm = (plIntTerm 6)
(* 6 *)
let k155 : plTerm = (plIntTerm 6)
(* 6 *)
let k156 : plTerm = (plIntTerm 6)
(* zero *)
let k157 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k158 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k159 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k160 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k165 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k166 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k167 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k177 : plTerm = (plIntTerm 1)
(* zero *)
let k178 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k179 : plTerm = (plIntTerm 1)
(* zero *)
let k180 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k181 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k182 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k183 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k184 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k185 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k186 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k194 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k199 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k205 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k209 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k218 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k219 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k222 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k223 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k224 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k225 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k226 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k231 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k241 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k248 : plTerm = (plIntTerm 1)
(* 1 *)
let k249 : plTerm = (plIntTerm 1)
(* 1 *)
let k250 : plTerm = (plIntTerm 1)
(* zero *)
let k254 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k255 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k256 : plTerm = (plIntTerm 1)
(* zero *)
let k257 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k258 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k259 : plTerm = (plIntTerm 1)
(* zero *)
let k260 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k261 : plTerm = (plIntTerm 1)
(* 1 *)
let k264 : plTerm = (plIntTerm 1)
(* 1 *)
let k265 : plTerm = (plIntTerm 1)
(* 1 *)
let k266 : plTerm = (plIntTerm 1)
(* 1 *)
let k267 : plTerm = (plIntTerm 1)
(* zero *)
let k275 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k276 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k280 : plTerm = (plIntTerm 1)
(* 1 *)
let k281 : plTerm = (plIntTerm 1)
(* zero *)
let k282 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k283 : plTerm = (plIntTerm 1)
(* zero *)
let k284 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k285 : plTerm = (plIntTerm 1)
(* zero *)
let k286 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k287 : plTerm = (plIntTerm 1)
(* zero *)
let k292 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k293 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k300 : plTerm = (plIntTerm 1)
(* 1 *)
let k301 : plTerm = (plIntTerm 1)
(* 1 *)
let k302 : plTerm = (plIntTerm 1)
(* zero *)
let k303 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k304 : plTerm = (plIntTerm 1)
(* zero *)
let k305 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k306 : plTerm = (plIntTerm 1)
(* 1 *)
let k307 : plTerm = (plIntTerm 1)
(* zero *)
let k312 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k313 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k314 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k320 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k321 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k322 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k334 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k335 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k340 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k341 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k342 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k343 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k344 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k345 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k346 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k347 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k348 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k349 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k350 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k351 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k352 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k353 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k354 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k355 : plTerm = (plIntTerm 1)
(* zero *)
let k356 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k357 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k358 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k359 : plTerm = (`Atom "zero" : plTerm)
(* t *)
let k386 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k388 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k391 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k393 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k394 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k395 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k396 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k397 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k438 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k440 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k441 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k442 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k444 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k445 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k446 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k447 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k448 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k449 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k450 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k469 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k470 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k472 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k473 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k477 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k478 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k480 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k481 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k485 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k486 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k490 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k491 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k492 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k493 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k494 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k495 : plTerm = (`Atom "f" : plTerm)
(* zero *)
let k503 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k504 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k505 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k520 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k521 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k522 : plTerm = (`Atom "zero" : plTerm)
(* t *)
let k534 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k538 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k539 : plTerm = (`Atom "t" : plTerm)
(* 1 *)
let k549 : plTerm = (plIntTerm 1)
(* 1 *)
let k550 : plTerm = (plIntTerm 1)
(* 1 *)
let k551 : plTerm = (plIntTerm 1)
(* zero *)
let k559 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k560 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k561 : plTerm = (`Atom "zero" : plTerm)
(* cons(zero,[]) *)
let k570 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* cons(zero,[]) *)
let k571 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* cons(zero,[]) *)
let k572 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* t *)
let k609 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k611 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k612 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k613 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k615 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k616 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k617 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k618 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k619 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k620 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k621 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k645 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k647 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k648 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k649 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k650 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k651 : plTerm = (`Atom "t" : plTerm)
(* 1 *)
let k660 : plTerm = (plIntTerm 1)
(* 1 *)
let k661 : plTerm = (plIntTerm 1)
(* 1 *)
let k662 : plTerm = (plIntTerm 1)
(* 1 *)
let k666 : plTerm = (plIntTerm 1)
(* 1 *)
let k667 : plTerm = (plIntTerm 1)
(* 1 *)
let k668 : plTerm = (plIntTerm 1)
(* t *)
let k671 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k675 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k677 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k678 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k679 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k681 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k682 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k683 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k684 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k685 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k686 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k687 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k688 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k689 : plTerm = (`Atom "f" : plTerm)
(* add1(zero) *)
let k698 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k699 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k700 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k705 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k706 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k707 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* zero *)
let k725 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k726 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k732 : plTerm = (plIntTerm 2)
(* 2 *)
let k733 : plTerm = (plIntTerm 2)
(* zero *)
let k734 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k735 : plTerm = (plIntTerm 2)
(* zero *)
let k754 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k755 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k759 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k760 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k761 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k762 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k774 : plTerm = (plIntTerm 2)
(* 2 *)
let k776 : plTerm = (plIntTerm 2)
(* lessp(remainder(a,b),boyer_member(a,length(b))) *)
let k777 : plTerm = ((pl_callable "lessp" [| ((pl_callable "remainder" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_member" [| (`Atom "a" : plTerm); ((pl_callable "length" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* equal(plus(a,b),boyer_difference(x,y)) *)
let k778 : plTerm = ((pl_callable "equal" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_difference" [| (`Atom "x" : plTerm); (`Atom "y" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(reverse(append(append(a,b),[]))) *)
let k779 : plTerm = ((pl_callable "f" [| ((pl_callable "reverse" [| ((pl_callable "append" [| ((pl_callable "append" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); (`Nil () : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(times(times(a,b),plus(c,d))) *)
let k780 : plTerm = ((pl_callable "f" [| ((pl_callable "times" [| ((pl_callable "times" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "d" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(plus(plus(a,b),plus(c,zero))) *)
let k781 : plTerm = ((pl_callable "f" [| ((pl_callable "plus" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* t *)
let k820 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k821 : plTerm = (`Atom "t" : plTerm)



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
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("length", 1) -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt) | ("plus", 2) -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("quotient", 2) -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt)) alt) | ("times", 2) -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | _ -> p1_c5 a0 a1 a2 ctx cc alt)
  | _ -> p1_c5 a0 a1 a2 ctx cc alt

(* clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x10) ->
        (let st = match pl_deref x10 with
          | `Compound1 ("zerop", x11) ->
              (match Jit.unify_sync v0 x11 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quotient(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("quotient", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x12, x15) ->
        (let st = match pl_deref x12 with
          | `Compound1 ("not", x13) ->
              (let st = match pl_deref x13 with
                | `Compound1 ("zerop", x14) ->
                    (match Jit.unify_sync v1 x14 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x15 with
          | `Compound2 ("or", x16, x18) ->
              (let st = match pl_deref x16 with
                | `Compound1 ("zerop", x17) ->
                    (match Jit.unify_sync v0 x17 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x18 with
                | `Compound1 ("not", x19) ->
                    (let st = match pl_deref x19 with
                      | `Compound2 ("equal", x20, x21) ->
                          (match Jit.unify_sync v0 x20 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x21 k22 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k23 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k24 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k25 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k26 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k27 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x28, x31) ->
        (let st = match pl_deref x28 with
          | `Compound1 ("not", x29) ->
              (let st = match pl_deref x29 with
                | `Compound1 ("zerop", x30) ->
                    (match Jit.unify_sync v0 x30 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x31 with
          | `Compound2 ("and", x32, x35) ->
              (let st = match pl_deref x32 with
                | `Compound1 ("not", x33) ->
                    (let st = match pl_deref x33 with
                      | `Compound1 ("zerop", x34) ->
                          (match Jit.unify_sync v1 x34 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x35 with
                | `Compound1 ("not", x36) ->
                    (let st = match pl_deref x36 with
                      | `Compound2 ("lessp", x37, x38) ->
                          (match Jit.unify_sync v1 x37 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v0 x38 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x39, v2) ->
        (match Jit.unify_sync v1 x39 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: lessp(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("lessp", x40, x41) ->
        (match Jit.unify_sync v0 x40 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x41 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x42) ->
        (match Jit.unify_sync v0 x42 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V0)),lessp(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x43, x46) ->
        (let st = match pl_deref x43 with
          | `Compound1 ("not", x44) ->
              (let st = match pl_deref x44 with
                | `Compound1 ("zerop", x45) ->
                    (match Jit.unify_sync v0 x45 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x46 with
          | `Compound2 ("lessp", x47, x48) ->
              (match Jit.unify_sync v1 x47 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x48 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c4_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v1, x49) ->
        (match Jit.unify_sync v0 x49 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(zerop(V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x50) ->
        (let st = match pl_deref x50 with
          | `Compound1 ("zerop", x51) ->
              (match Jit.unify_sync v1 x51 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: length(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("length", x52) ->
        (let st, v1, v0 = match pl_deref x52 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x53) ->
        (match Jit.unify_sync v0 x53 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_member(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x54, x55) ->
        (match Jit.unify_sync v1 x54 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x55 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c6_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:mylength/2

   %% clause 0:  mylength(reverse(V0),length(V0)).
   %% clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("cons", 2) -> p10_c1 a0 a1 ctx cc alt | ("reverse", 1) -> p10_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  mylength(reverse(V0),length(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x145) ->
        (match Jit.unify_sync v0 x145 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 ctx cc alt | Ok ->
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))) *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("cons", v6, x146) ->
        (let st, v5, v4, v3, v2, v1, v0 = match pl_deref x146 with
          | `Compound2 ("cons", v5, x147) ->
              (let st, v4, v3, v2, v1, v0 = match pl_deref x147 with
                | `Compound2 ("cons", v4, x148) ->
                    (let st, v3, v2, v1, v0 = match pl_deref x148 with
                      | `Compound2 ("cons", v3, x149) ->
                          (let st, v2, v1, v0 = match pl_deref x149 with
                            | `Compound2 ("cons", v2, x150) ->
                                (let st, v1, v0 = match pl_deref x150 with
                                  | `Compound2 ("cons", v1, v0) ->
                                      (Ok, v1, v0)
                                  | `V _ as v ->
                                      let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
                                  | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil) in
                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                (Ok, v2, v1, v0))
                            | `V _ as v ->
                                let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
                            | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v3, v2, v1, v0))
                      | `V _ as v ->
                          let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v3, v2, v1, v0)
                      | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v4, v3, v2, v1, v0))
                | `V _ as v ->
                    let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v4, v3, v2, v1, v0)
                | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v5, v4, v3, v2, v1, v0)
          | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: plus(6,length(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x151, x153) ->
        (match Jit.match_atomic x151 k152 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x153 with
          | `Compound1 ("length", x154) ->
              (match Jit.unify_sync v0 x154 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "length" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| k155; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 ctx cc alt | Ok ->
  p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| k156; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v6 v5 v4 v3 v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:nth/3

   %% clause 0:  nth(zero,V0,zero).
   %% clause 1:  nth([],V0,if(zerop(V0),[],zero)).
   %% clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p12_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "zero" -> p12_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p12_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  nth(zero,V0,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: zero *)
  match Jit.match_atomic a0 k157 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: zero *)
  match Jit.match_atomic a2 k158 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k159 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k160 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  nth([],V0,if(zerop(V0),[],zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: if(zerop(V0),[],zero) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x161 = xs.(0) in let x163 = xs.(1) in let x164 = xs.(2) in
        let st = match pl_deref x161 with
          | `Compound1 ("zerop", x162) ->
              (match Jit.unify_sync v0 x162 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x163 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x164 k165 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; k166 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; k167 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x168, x171) ->
        (let st = match pl_deref x168 with
          | `Compound2 ("nth", x169, x170) ->
              (match Jit.unify_sync v1 x169 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x170 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x171 with
          | `Compound2 ("nth", x172, x173) ->
              (match Jit.unify_sync v0 x172 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x173 with
                | `Compound2 ("boyer_difference", x174, x175) ->
                    (match Jit.unify_sync v2 x174 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x175 with
                      | `Compound1 ("length", x176) ->
                          (match Jit.unify_sync v1 x176 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "length" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "boyer_difference" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:remainder/3

   %% clause 0:  remainder(V0,1,zero):-!.
   %% clause 1:  remainder(V0,V0,zero):-!.
   %% clause 2:  remainder(times(V1,V0),V0,zero):-!.
   %% clause 3:  remainder(times(V1,V0),V1,zero).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  remainder(V0,1,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k177 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k178 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k179 (fun alt -> Jit.unify a2 k180 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  remainder(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k181 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k182 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  remainder(times(V1,V0),V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k183 with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k184 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  remainder(times(V1,V0),V1,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k185 with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k186 (fun alt -> flush_wakeups (fun alt -> p13_c3_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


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
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "zero" -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("boyer_difference", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("flatten", 1) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("greatest_factor", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("lessp", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("plus", 2) -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("times", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k194 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x195, x197) ->
        (let st = match pl_deref x195 with
          | `Compound1 ("zerop", x196) ->
              (match Jit.unify_sync v1 x196 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x197 with
          | `Compound1 ("zerop", x198) ->
              (match Jit.unify_sync v0 x198 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k199 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x200, v2) ->
        (match Jit.unify_sync v1 x200 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(fix(V0),fix(V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x201, x203) ->
        (let st = match pl_deref x201 with
          | `Compound1 ("fix", x202) ->
              (match Jit.unify_sync v0 x202 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x203 with
          | `Compound1 ("fix", x204) ->
              (match Jit.unify_sync v2 x204 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: zero *)
  match Jit.match_atomic a0 k205 with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x206) ->
        (let st = match pl_deref x206 with
          | `Compound2 ("lessp", x207, x208) ->
              (match Jit.unify_sync v0 x207 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x208 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k209 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", x210, v1) ->
        (match Jit.unify_sync v0 x210 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(numberp(V0),and(or(equal(V0,zero),zerop(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x211, x213) ->
        (let st = match pl_deref x211 with
          | `Compound1 ("numberp", x212) ->
              (match Jit.unify_sync v0 x212 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x213 with
          | `Compound1 ("and", x214) ->
              (let st = match pl_deref x214 with
                | `Compound2 ("or", x215, x220) ->
                    (let st = match pl_deref x215 with
                      | `Compound2 ("equal", x216, x217) ->
                          (match Jit.unify_sync v0 x216 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x217 k218 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k219 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x220 with
                      | `Compound1 ("zerop", x221) ->
                          (match Jit.unify_sync v1 x221 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k222 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k223 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k224 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k225 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k226 with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x227, x229) ->
        (let st = match pl_deref x227 with
          | `Compound1 ("zerop", x228) ->
              (match Jit.unify_sync v1 x228 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x229 with
          | `Compound1 ("zerop", x230) ->
              (match Jit.unify_sync v0 x230 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k231 (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c4_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c4_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: append(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("append", x232, v2) ->
        (match Jit.unify_sync v1 x232 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x233, x234) ->
        (match Jit.unify_sync v0 x233 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x234 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c5_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c5_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c5_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: flatten(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: cons(V1,[]) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("cons", v1, x235) ->
        (match Jit.match_atomic x235 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(nlistp(V0),equal(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x236, x238) ->
        (let st = match pl_deref x236 with
          | `Compound1 ("nlistp", x237) ->
              (match Jit.unify_sync v0 x237 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nlistp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nlistp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x238 with
          | `Compound2 ("equal", x239, x240) ->
              (match Jit.unify_sync v0 x239 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x240 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c6_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c6_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c6_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k241 with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(or(zerop(V0),equal(V0,1)),equal(V1,zero)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x242, x251) ->
        (let st = match pl_deref x242 with
          | `Compound2 ("or", x243, x245) ->
              (let st = match pl_deref x243 with
                | `Compound1 ("zerop", x244) ->
                    (match Jit.unify_sync v0 x244 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x245 with
                | `Compound2 ("equal", x246, x247) ->
                    (match Jit.unify_sync v0 x246 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x247 k248 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k249 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k250 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x251 with
          | `Compound2 ("equal", x252, x253) ->
              (match Jit.unify_sync v1 x252 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x253 k254 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k255 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k256 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k257 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k258 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k259 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k260 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c7_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c7_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c8_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k261 with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(V1,1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x262, x263) ->
        (match Jit.unify_sync v1 x262 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x263 k264 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k265 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c8_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k266 (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v1; k267 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c8_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c8_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c9_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", v1, x268) ->
        (match Jit.unify_sync v0 x268 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(numberp(V0),or(equal(V0,zero),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x269, x271) ->
        (let st = match pl_deref x269 with
          | `Compound1 ("numberp", x270) ->
              (match Jit.unify_sync v0 x270 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x271 with
          | `Compound2 ("or", x272, x277) ->
              (let st = match pl_deref x272 with
                | `Compound2 ("equal", x273, x274) ->
                    (match Jit.unify_sync v0 x273 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x274 k275 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k276 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x277 with
                | `Compound2 ("equal", x278, x279) ->
                    (match Jit.unify_sync v1 x278 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x279 k280 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k281 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k282 |]) :> plTerm); ((pl_callable "equal" [| v1; k283 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k284 |]) :> plTerm); ((pl_callable "equal" [| v1; k285 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k286 |]) :> plTerm); ((pl_callable "equal" [| v1; k287 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c9_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c10_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", x288, v1) ->
        (match Jit.unify_sync v0 x288 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(equal(V0,zero),and(numberp(V0),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x289, x294) ->
        (let st = match pl_deref x289 with
          | `Compound2 ("equal", x290, x291) ->
              (match Jit.unify_sync v0 x290 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x291 k292 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k293 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x294 with
          | `Compound2 ("and", x295, x297) ->
              (let st = match pl_deref x295 with
                | `Compound1 ("numberp", x296) ->
                    (match Jit.unify_sync v0 x296 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x297 with
                | `Compound2 ("equal", x298, x299) ->
                    (match Jit.unify_sync v1 x298 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x299 k300 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k301 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k302 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k303 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k304 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c10_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k305 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k306 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c10_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c10_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c11 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c11_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k307 with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero)))))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x308, x315) ->
        (let st = match pl_deref x308 with
          | `Compound1 ("not", x309) ->
              (let st = match pl_deref x309 with
                | `Compound2 ("equal", x310, x311) ->
                    (match Jit.unify_sync v1 x310 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x311 k312 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k313 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v1; k314 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x315 with
          | `Compound2 ("and", x316, x323) ->
              (let st = match pl_deref x316 with
                | `Compound1 ("not", x317) ->
                    (let st = match pl_deref x317 with
                      | `Compound2 ("equal", x318, x319) ->
                          (match Jit.unify_sync v0 x318 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x319 k320 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k321 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k322 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x323 with
                | `Compound2 ("and", x324, x326) ->
                    (let st = match pl_deref x324 with
                      | `Compound1 ("numberp", x325) ->
                          (match Jit.unify_sync v1 x325 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x326 with
                      | `Compound2 ("and", x327, x329) ->
                          (let st = match pl_deref x327 with
                            | `Compound1 ("numberp", x328) ->
                                (match Jit.unify_sync v0 x328 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "numberp" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x329 with
                            | `Compound2 ("and", x330, x336) ->
                                (let st = match pl_deref x330 with
                                  | `Compound2 ("equal", x331, x333) ->
                                      (let st = match pl_deref x331 with
                                        | `Compound1 ("decr", x332) ->
                                            (match Jit.unify_sync v1 x332 with (Fail | Slow) as st -> st | Ok ->
                                            Ok)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v1 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      match Jit.match_atomic x333 k334 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k335 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                let st = match pl_deref x336 with
                                  | `Compound2 ("equal", x337, x339) ->
                                      (let st = match pl_deref x337 with
                                        | `Compound1 ("decr", x338) ->
                                            (match Jit.unify_sync v0 x338 with (Fail | Slow) as st -> st | Ok ->
                                            Ok)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      match Jit.match_atomic x339 k340 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k341 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k342 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k343 |]) :> plTerm) |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "and" 2 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k344 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k345 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "and" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k346 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k347 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "and" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k348 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k349 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k350 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k351 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k352 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k353 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k354 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c11_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k355 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k356 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k357 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k358 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k359 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c11_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c11_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c12 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c12_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: boyer_difference(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, x360) ->
        (match Jit.unify_sync v0 x360 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2)))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x361 = xs.(0) in let x364 = xs.(1) in let x368 = xs.(2) in
        let st = match pl_deref x361 with
          | `Compound2 ("lessp", x362, x363) ->
              (match Jit.unify_sync v1 x362 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x363 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x364 with
          | `Compound1 ("not", x365) ->
              (let st = match pl_deref x365 with
                | `Compound2 ("lessp", x366, x367) ->
                    (match Jit.unify_sync v0 x366 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x367 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x368 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x369 = xs.(0) in let x372 = xs.(1) in let x376 = xs.(2) in
              let st = match pl_deref x369 with
                | `Compound2 ("lessp", x370, x371) ->
                    (match Jit.unify_sync v2 x370 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x371 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v2; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x372 with
                | `Compound1 ("not", x373) ->
                    (let st = match pl_deref x373 with
                      | `Compound2 ("lessp", x374, x375) ->
                          (match Jit.unify_sync v0 x374 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v1 x375 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x376 with
                | `Compound2 ("equal", x377, x379) ->
                    (let st = match pl_deref x377 with
                      | `Compound1 ("fix", x378) ->
                          (match Jit.unify_sync v1 x378 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x379 with
                      | `Compound1 ("fix", x380) ->
                          (match Jit.unify_sync v2 x380 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c12_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c12_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c12_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c13_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: lessp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("lessp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c13_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(lessp(V1,V0),equal(t,V2),equal(f,V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x381 = xs.(0) in let x384 = xs.(1) in let x389 = xs.(2) in
        let st = match pl_deref x381 with
          | `Compound2 ("lessp", x382, x383) ->
              (match Jit.unify_sync v1 x382 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x383 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x384 with
          | `Compound2 ("equal", x385, x387) ->
              (match Jit.match_atomic x385 k386 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x387 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k388; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x389 with
          | `Compound2 ("equal", x390, x392) ->
              (match Jit.match_atomic x390 k391 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x392 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k393; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k394; v2 |]) :> plTerm); ((pl_callable "equal" [| k395; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c13_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c13_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k396; v2 |]) :> plTerm); ((pl_callable "equal" [| k397; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c13_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c13_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:gcd/3

   %% clause 0:  gcd(V0,V1,gcd(V1,V0)):-!.
   %% clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p17_c0 a0 a1 a2 ctx cc alt)
  | _ -> p17_c0 a0 a1 a2 ctx cc alt

(* clause 0:  gcd(V0,V1,gcd(V1,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: gcd(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("gcd", x398, x399) ->
        (match Jit.unify_sync v1 x398 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x399 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "gcd" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "gcd" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x400) ->
        (match Jit.unify_sync v0 x400 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: times(V0,gcd(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x401, x402) ->
        (match Jit.unify_sync v0 x401 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x402 with
          | `Compound2 ("gcd", x403, x404) ->
              (match Jit.unify_sync v1 x403 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x404 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "gcd" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:meaning/3

   %% clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!.
   %% clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!.
   %% clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus_tree", 1) -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x405) ->
        (let st, v1, v0 = match pl_deref x405 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x406, x410) ->
        (let st = match pl_deref x406 with
          | `Compound2 ("meaning", x407, x409) ->
              (let st = match pl_deref x407 with
                | `Compound1 ("plus_tree", x408) ->
                    (match Jit.unify_sync v1 x408 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x409 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x410 with
          | `Compound2 ("meaning", x411, x413) ->
              (let st = match pl_deref x411 with
                | `Compound1 ("plus_tree", x412) ->
                    (match Jit.unify_sync v0 x412 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x413 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(plus_fringe(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x414) ->
        (let st, v0 = match pl_deref x414 with
          | `Compound1 ("plus_fringe", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_fringe" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "plus_fringe" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: fix(meaning(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x415) ->
        (let st = match pl_deref x415 with
          | `Compound2 ("meaning", x416, x417) ->
              (match Jit.unify_sync v0 x416 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x417 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x418) ->
        (let st, v1, v0 = match pl_deref x418 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x419 = xs.(0) in let x422 = xs.(1) in let x430 = xs.(2) in
        let st = match pl_deref x419 with
          | `Compound2 ("boyer_member", x420, x421) ->
              (match Jit.unify_sync v1 x420 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x421 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x422 with
          | `Compound2 ("boyer_difference", x423, x427) ->
              (let st = match pl_deref x423 with
                | `Compound2 ("meaning", x424, x426) ->
                    (let st = match pl_deref x424 with
                      | `Compound1 ("plus_tree", x425) ->
                          (match Jit.unify_sync v0 x425 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "plus_tree" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x426 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x427 with
                | `Compound2 ("meaning", x428, x429) ->
                    (match Jit.unify_sync v1 x428 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x429 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v1; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_difference" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x430 with
          | `Compound2 ("meaning", x431, x433) ->
              (let st = match pl_deref x431 with
                | `Compound1 ("plus_tree", x432) ->
                    (match Jit.unify_sync v0 x432 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x433 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:exp/3

   %% clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!.
   %% clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: times(exp(V0,V2),exp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x56, x59) ->
        (let st = match pl_deref x56 with
          | `Compound2 ("exp", x57, x58) ->
              (match Jit.unify_sync v0 x57 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x58 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x59 with
          | `Compound2 ("exp", x60, x61) ->
              (match Jit.unify_sync v0 x60 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x61 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: exp(exp(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("exp", x62, x65) ->
        (let st = match pl_deref x62 with
          | `Compound2 ("exp", x63, x64) ->
              (match Jit.unify_sync v0 x63 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x64 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x65 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c1_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt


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
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add1", 1) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt) | ("plus", 2) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p20_c0 a0 a1 a2 ctx cc alt)
  | _ -> p20_c0 a0 a1 a2 ctx cc alt

(* clause 0:  boyer_difference(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k761 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k762 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x763) ->
        (match Jit.unify_sync v0 x763 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x764) ->
        (match Jit.unify_sync v1 x764 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x765, v2) ->
        (match Jit.unify_sync v1 x765 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_difference(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x766, x767) ->
        (match Jit.unify_sync v0 x766 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x767 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V2,plus(V1,V0)) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v2, x768) ->
        (let st, v1, v0 = match pl_deref x768 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V2,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x769, x770) ->
        (match Jit.unify_sync v2 x769 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x770 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c4_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c4_body v2 v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add1(plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x771) ->
        (let st, v1, v0 = match pl_deref x771 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: add1(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("add1", x772) ->
        (match Jit.unify_sync v1 x772 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "add1" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c5_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c5_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add1(add1(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x773) ->
        (let st, v0 = match pl_deref x773 with
          | `Compound1 ("add1", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 k774 with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x775) ->
        (match Jit.unify_sync v0 x775 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k776 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c6_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c6_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:times/3

   %% clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!.
   %% clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!.
   %% clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!.
   %% clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(times(V0,V2),times(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x795, x798) ->
        (let st = match pl_deref x795 with
          | `Compound2 ("times", x796, x797) ->
              (match Jit.unify_sync v0 x796 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x797 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x798 with
          | `Compound2 ("times", x799, x800) ->
              (match Jit.unify_sync v0 x799 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x800 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: times(V1,times(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x801, x802) ->
        (match Jit.unify_sync v1 x801 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x802 with
          | `Compound2 ("times", x803, x804) ->
              (match Jit.unify_sync v0 x803 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x804 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_difference(times(V2,V0),times(V1,V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x805, x808) ->
        (let st = match pl_deref x805 with
          | `Compound2 ("times", x806, x807) ->
              (match Jit.unify_sync v2 x806 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x807 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x808 with
          | `Compound2 ("times", x809, x810) ->
              (match Jit.unify_sync v1 x809 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x810 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(numberp(V1),plus(V0,times(V0,V1)),fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x811 = xs.(0) in let x813 = xs.(1) in let x818 = xs.(2) in
        let st = match pl_deref x811 with
          | `Compound1 ("numberp", x812) ->
              (match Jit.unify_sync v1 x812 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x813 with
          | `Compound2 ("plus", x814, x815) ->
              (match Jit.unify_sync v0 x814 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x815 with
                | `Compound2 ("times", x816, x817) ->
                    (match Jit.unify_sync v0 x816 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x817 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "times" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x818 with
          | `Compound1 ("fix", x819) ->
              (match Jit.unify_sync v0 x819 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c3_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:reverse_loop/3

   %% clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!.
   %% clause 1:  reverse_loop(V0,[],reverse(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: append(reverse(V0),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x822, x824) ->
        (let st = match pl_deref x822 with
          | `Compound1 ("reverse", x823) ->
              (match Jit.unify_sync v0 x823 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x824 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p24_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  reverse_loop(V0,[],reverse(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: reverse(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("reverse", x825) ->
        (match Jit.unify_sync v0 x825 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p24_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:plus/3

   %% clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!.
   %% clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!.
   %% clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | _ -> p3_c2 a0 a1 a2 ctx cc alt)
  | _ -> p3_c2 a0 a1 a2 ctx cc alt

(* clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(V1,plus(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x66, x67) ->
        (match Jit.unify_sync v1 x66 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x67 with
          | `Compound2 ("plus", x68, x69) ->
              (match Jit.unify_sync v0 x68 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x69 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V0,quotient(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x70, x71) ->
        (match Jit.unify_sync v0 x70 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x71 with
          | `Compound2 ("quotient", x72, x73) ->
              (match Jit.unify_sync v1 x72 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x73 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x74) ->
        (match Jit.unify_sync v1 x74 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(numberp(V1),add1(plus(V0,V1)),add1(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x75 = xs.(0) in let x77 = xs.(1) in let x81 = xs.(2) in
        let st = match pl_deref x75 with
          | `Compound1 ("numberp", x76) ->
              (match Jit.unify_sync v1 x76 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x77 with
          | `Compound1 ("add1", x78) ->
              (let st = match pl_deref x78 with
                | `Compound2 ("plus", x79, x80) ->
                    (match Jit.unify_sync v0 x79 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x80 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x81 with
          | `Compound1 ("add1", x82) ->
              (match Jit.unify_sync v0 x82 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:myboyer_member/3

   %% clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!.
   %% clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!.
   %% clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: append(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("append", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x83, x86) ->
        (let st = match pl_deref x83 with
          | `Compound2 ("boyer_member", x84, x85) ->
              (match Jit.unify_sync v0 x84 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x85 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x86 with
          | `Compound2 ("boyer_member", x87, x88) ->
              (match Jit.unify_sync v0 x87 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x88 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_member(V0,V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x89, x90) ->
        (match Jit.unify_sync v0 x89 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x90 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: intersect(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("intersect", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "intersect" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "intersect" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x91, x94) ->
        (let st = match pl_deref x91 with
          | `Compound2 ("boyer_member", x92, x93) ->
              (match Jit.unify_sync v0 x92 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x93 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x94 with
          | `Compound2 ("boyer_member", x95, x96) ->
              (match Jit.unify_sync v0 x95 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x96 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "intersect" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:quotient/3

   %% clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))).
   %% clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p6_c0 a0 a1 a2 ctx cc alt | ("times", 2) -> p6_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, x97) ->
        (let st, v0 = match pl_deref x97 with
          | `Compound2 ("plus", x98, v0) ->
              (match Jit.unify_sync v1 x98 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 k99 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V1,quotient(V0,2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x100, x101) ->
        (match Jit.unify_sync v1 x100 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x101 with
          | `Compound2 ("quotient", x102, x103) ->
              (match Jit.unify_sync v0 x102 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x103 k104 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v0; k105 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k106 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k107 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k108 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(zerop(V1),zero,fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x109 = xs.(0) in let x111 = xs.(1) in let x113 = xs.(2) in
        let st = match pl_deref x109 with
          | `Compound1 ("zerop", x110) ->
              (match Jit.unify_sync v1 x110 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x111 k112 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x113 with
          | `Compound1 ("fix", x114) ->
              (match Jit.unify_sync v0 x114 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k115; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k116; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:power_eval/3

   %% clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!.
   %% clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!.
   %% clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!.
   %% clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("big_plus", 4) -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt) | ("big_plus1", 3) -> p8_c0 a0 a1 a2 ctx cc alt | ("power_rep", 2) -> p8_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus1(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus1", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "big_plus1" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  match Jit.unify_sync v2 a1 with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(power_eval(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x119, x122) ->
        (let st = match pl_deref x119 with
          | `Compound2 ("power_eval", x120, x121) ->
              (match Jit.unify_sync v0 x120 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x121 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "power_eval" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x122 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: power_rep(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("power_rep", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x123) ->
        (match Jit.unify_sync v1 x123 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  match Jit.unify_sync v3 a1 with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x124, x125) ->
        (match Jit.unify_sync v2 x124 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x125 with
          | `Compound2 ("plus", x126, x129) ->
              (let st = match pl_deref x126 with
                | `Compound2 ("power_eval", x127, x128) ->
                    (match Jit.unify_sync v0 x127 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x128 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x129 with
                | `Compound2 ("power_eval", x130, x131) ->
                    (match Jit.unify_sync v1 x130 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x131 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        (let x132 = xs.(0) in let x133 = xs.(1) in let x135 = xs.(2) in let x137 = xs.(3) in
        let st, v1, v0 = match pl_deref x132 with
          | `Compound2 ("power_rep", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x133 with
          | `Compound2 ("power_rep", v2, x134) ->
              (match Jit.unify_sync v0 x134 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x135 k136 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.unify_sync v0 x137 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k138; v0 |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V1,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x139, x140) ->
        (match Jit.unify_sync v1 x139 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x140 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k141; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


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
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c24 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c25 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c26 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c27 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c28 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c29 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c30 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c31 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c32 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c33 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c34 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c35 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c36 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c37 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c38 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c39 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c40 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c41 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c42 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c43 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c44 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c45 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c46 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c47 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c48 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c49 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c50 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c51 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c52 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c53 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c54 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c55 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c56 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c57 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c58 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("and", 2) -> p19_c0 a0 a1 ctx cc alt | ("append", 2) -> p19_c1 a0 a1 ctx cc alt | ("assignment", 2) -> p19_c2 a0 a1 ctx cc alt | ("assume_false", 2) -> p19_c3 a0 a1 ctx cc alt | ("assume_true", 2) -> p19_c4 a0 a1 ctx cc alt | ("boolean", 1) -> p19_c5 a0 a1 ctx cc alt | ("boyer_difference", 2) -> p19_c10 a0 a1 ctx cc alt | ("boyer_member", 2) -> p19_c37 a0 a1 ctx cc alt | ("car", 1) -> p19_c6 a0 a1 ctx cc alt | ("compile", 1) -> p19_c7 a0 a1 ctx cc alt | ("count_list", 2) -> p19_c8 a0 a1 ctx cc alt | ("countps_", 2) -> p19_c9 a0 a1 ctx cc alt | ("divides", 2) -> p19_c11 a0 a1 ctx cc alt | ("dsort", 1) -> p19_c12 a0 a1 ctx cc alt | ("eqp", 2) -> p19_c13 a0 a1 ctx cc alt | ("equal", 2) -> p19_c14 a0 a1 ctx cc alt | ("even1", 1) -> p19_c15 a0 a1 ctx cc alt | ("exec", 3) -> p19_c16 a0 a1 ctx cc alt | ("exp", 2) -> p19_c17 a0 a1 ctx cc alt | ("fact_", 1) -> p19_c18 a0 a1 ctx cc alt | ("falsify", 1) -> p19_c19 a0 a1 ctx cc alt | ("fix", 1) -> p19_c20 a0 a1 ctx cc alt | ("flatten", 1) -> p19_c21 a0 a1 ctx cc alt | ("gcd", 2) -> p19_c22 a0 a1 ctx cc alt | ("get", 2) -> p19_c23 a0 a1 ctx cc alt | ("greatereqp", 2) -> p19_c24 a0 a1 ctx cc alt | ("greatereqpr", 2) -> p19_c25 a0 a1 ctx cc alt | ("greaterp", 2) -> p19_c26 a0 a1 ctx cc alt | ("if", 3) -> p19_c27 a0 a1 ctx cc alt | ("iff", 2) -> p19_c28 a0 a1 ctx cc alt | ("implies", 2) -> p19_c29 a0 a1 ctx cc alt | ("last", 1) -> p19_c30 a0 a1 ctx cc alt | ("length", 1) -> p19_c31 a0 a1 ctx cc alt | ("lesseqp", 2) -> p19_c32 a0 a1 ctx cc alt | ("lessp", 2) -> p19_c33 a0 a1 ctx cc alt | ("listp", 1) -> p19_c34 a0 a1 ctx cc alt | ("mc_flatten", 2) -> p19_c35 a0 a1 ctx cc alt | ("meaning", 2) -> p19_c36 a0 a1 ctx cc alt | ("not", 1) -> p19_c38 a0 a1 ctx cc alt | ("nth", 2) -> p19_c39 a0 a1 ctx cc alt | ("numberp", 1) -> p19_c40 a0 a1 ctx cc alt | ("or", 2) -> p19_c41 a0 a1 ctx cc alt | ("plus", 2) -> p19_c42 a0 a1 ctx cc alt | ("power_eval", 2) -> p19_c43 a0 a1 ctx cc alt | ("prime", 1) -> p19_c44 a0 a1 ctx cc alt | ("prime_list", 1) -> p19_c45 a0 a1 ctx cc alt | ("quotient", 2) -> p19_c46 a0 a1 ctx cc alt | ("remainder", 2) -> p19_c47 a0 a1 ctx cc alt | ("reverse", 1) -> p19_c49 a0 a1 ctx cc alt | ("reverse_", 1) -> p19_c48 a0 a1 ctx cc alt | ("reverse_loop", 2) -> p19_c50 a0 a1 ctx cc alt | ("samefringe", 2) -> p19_c51 a0 a1 ctx cc alt | ("sigma", 2) -> p19_c52 a0 a1 ctx cc alt | ("sort2", 1) -> p19_c53 a0 a1 ctx cc alt | ("tautology_checker", 1) -> p19_c54 a0 a1 ctx cc alt | ("times", 2) -> p19_c55 a0 a1 ctx cc alt | ("times_list", 1) -> p19_c56 a0 a1 ctx cc alt | ("value", 2) -> p19_c57 a0 a1 ctx cc alt | ("zerop", 1) -> p19_c58 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: and(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("and", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x434 = xs.(0) in let x435 = xs.(1) in let x443 = xs.(2) in
        match Jit.unify_sync v0 x434 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x435 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x436 = xs.(0) in let x437 = xs.(1) in let x439 = xs.(2) in
              match Jit.unify_sync v1 x436 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x437 k438 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x439 k440 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k441; k442 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x443 k444 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k445; k446 |]) :> plTerm); k447 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "and" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k448; k449 |]) :> plTerm); k450 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: append(append(V2,V1),V0) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", x451, v0) ->
        (let st, v2, v1 = match pl_deref x451 with
          | `Compound2 ("append", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(V2,append(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x452, x453) ->
        (match Jit.unify_sync v2 x452 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x453 with
          | `Compound2 ("append", x454, x455) ->
              (match Jit.unify_sync v1 x454 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x455 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "append" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  p19_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assignment(V1,append(V0,V2)) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `Compound2 ("assignment", v1, x456) ->
        (let st, v0, v2 = match pl_deref x456 with
          | `Compound2 ("append", v0, v2) ->
              (Ok, v0, v2)
          | `V _ as v ->
              let v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v2 |]) :> plTerm); (Ok, v0, v2)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "assignment" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x457 = xs.(0) in let x460 = xs.(1) in let x463 = xs.(2) in
        let st = match pl_deref x457 with
          | `Compound2 ("assignedp", x458, x459) ->
              (match Jit.unify_sync v1 x458 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x459 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignedp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x460 with
          | `Compound2 ("assignment", x461, x462) ->
              (match Jit.unify_sync v1 x461 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x462 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x463 with
          | `Compound2 ("assignment", x464, x465) ->
              (match Jit.unify_sync v1 x464 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x465 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c2_slow a0 a1 ctx cc alt | Ok ->
  p19_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assume_false(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_false", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_false" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons(cons(V1,f),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x466, x471) ->
        (let st = match pl_deref x466 with
          | `Compound2 ("cons", x467, x468) ->
              (match Jit.unify_sync v1 x467 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x468 k469 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; k470 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x471 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k472 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c3_slow a0 a1 ctx cc alt | Ok ->
  p19_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k473 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c3_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assume_true(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_true", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_true" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons(cons(V1,t),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x474, x479) ->
        (let st = match pl_deref x474 with
          | `Compound2 ("cons", x475, x476) ->
              (match Jit.unify_sync v1 x475 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x476 k477 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; k478 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x479 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k480 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c4_slow a0 a1 ctx cc alt | Ok ->
  p19_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k481 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c4_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boolean(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("boolean", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boolean" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "boolean" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: or(equal(V0,t),equal(V0,f)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x482, x487) ->
        (let st = match pl_deref x482 with
          | `Compound2 ("equal", x483, x484) ->
              (match Jit.unify_sync v0 x483 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x484 k485 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k486 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x487 with
          | `Compound2 ("equal", x488, x489) ->
              (match Jit.unify_sync v0 x488 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x489 k490 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k491 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k492 |]) :> plTerm); ((pl_callable "equal" [| v0; k493 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c5_slow a0 a1 ctx cc alt | Ok ->
  p19_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boolean" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k494 |]) :> plTerm); ((pl_callable "equal" [| v0; k495 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c5_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c5_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: car(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("car", x496) ->
        (let st, v0 = match pl_deref x496 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "car" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),car(flatten(V0)),zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x497 = xs.(0) in let x499 = xs.(1) in let x502 = xs.(2) in
        let st = match pl_deref x497 with
          | `Compound1 ("listp", x498) ->
              (match Jit.unify_sync v0 x498 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x499 with
          | `Compound1 ("car", x500) ->
              (let st = match pl_deref x500 with
                | `Compound1 ("flatten", x501) ->
                    (match Jit.unify_sync v0 x501 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "car" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x502 k503 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k504 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c6_slow a0 a1 ctx cc alt | Ok ->
  p19_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k505 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c6_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c6_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: compile(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("compile", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compile" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compile" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: reverse(codegen(optimize(V0),[])) *)
  let st = match pl_deref a1 with
    | `Compound1 ("reverse", x506) ->
        (let st = match pl_deref x506 with
          | `Compound2 ("codegen", x507, x509) ->
              (let st = match pl_deref x507 with
                | `Compound1 ("optimize", x508) ->
                    (match Jit.unify_sync v0 x508 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "optimize" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "optimize" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x509 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "codegen" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c7_slow a0 a1 ctx cc alt | Ok ->
  p19_c7_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "compile" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c7_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c7_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: count_list(V1,sort_lp(V2,V0)) *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | `Compound2 ("count_list", v1, x510) ->
        (let st, v2, v0 = match pl_deref x510 with
          | `Compound2 ("sort_lp", v2, v0) ->
              (Ok, v2, v0)
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm); (Ok, v2, v0)
          | t -> (Jit.compound_mismatch t "sort_lp" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v2, v0)
    | t -> (Jit.compound_mismatch t "count_list" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: plus(count_list(V1,V2),count_list(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x511, x514) ->
        (let st = match pl_deref x511 with
          | `Compound2 ("count_list", x512, x513) ->
              (match Jit.unify_sync v1 x512 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x513 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x514 with
          | `Compound2 ("count_list", x515, x516) ->
              (match Jit.unify_sync v1 x515 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x516 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c8_slow a0 a1 ctx cc alt | Ok ->
  p19_c8_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c8_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c8_body v1 v2 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: countps_(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("countps_", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "countps_" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "countps_" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: countps_loop(V0,V1,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("countps_loop", xs) when Array.length xs = 3 ->
        (let x517 = xs.(0) in let x518 = xs.(1) in let x519 = xs.(2) in
        match Jit.unify_sync v0 x517 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x518 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x519 k520 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "countps_loop" [| v0; v1; k521 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "countps_loop" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c9_slow a0 a1 ctx cc alt | Ok ->
  p19_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "countps_" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "countps_loop" [| v0; v1; k522 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c9_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c9_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c10_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c10_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c10_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: divides(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("divides", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "divides" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "divides" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: zerop(remainder(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("zerop", x523) ->
        (let st = match pl_deref x523 with
          | `Compound2 ("remainder", x524, x525) ->
              (match Jit.unify_sync v1 x524 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x525 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "remainder" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "zerop" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c11_slow a0 a1 ctx cc alt | Ok ->
  p19_c11_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "divides" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c11_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c11_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  equal(dsort(V0),sort2(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: dsort(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("dsort", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "dsort" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "dsort" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sort2(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("sort2", x526) ->
        (match Jit.unify_sync v0 x526 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "sort2" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c12_slow a0 a1 ctx cc alt | Ok ->
  p19_c12_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "dsort" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "sort2" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c12_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c12_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: eqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("eqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "eqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: equal(fix(V1),fix(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x527, x529) ->
        (let st = match pl_deref x527 with
          | `Compound1 ("fix", x528) ->
              (match Jit.unify_sync v1 x528 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x529 with
          | `Compound1 ("fix", x530) ->
              (match Jit.unify_sync v0 x530 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c13_slow a0 a1 ctx cc alt | Ok ->
  p19_c13_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "eqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c13_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c13_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: equal(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("equal", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "equal" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "equal" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c14_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "equal" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c14_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c14_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: even1(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("even1", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "even1" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "even1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(zerop(V0),t,odd(decr(V0))) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x531 = xs.(0) in let x533 = xs.(1) in let x535 = xs.(2) in
        let st = match pl_deref x531 with
          | `Compound1 ("zerop", x532) ->
              (match Jit.unify_sync v0 x532 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x533 k534 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x535 with
          | `Compound1 ("odd", x536) ->
              (let st = match pl_deref x536 with
                | `Compound1 ("decr", x537) ->
                    (match Jit.unify_sync v0 x537 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "decr" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "odd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k538; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c15_slow a0 a1 ctx cc alt | Ok ->
  p19_c15_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "even1" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k539; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c15_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c15_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exec(append(V1,V0),V2,V3) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x540 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v1, v0 = match pl_deref x540 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2, v3))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "exec" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: exec(V0,exec(V1,V2,V3),V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x541 = xs.(0) in let x542 = xs.(1) in let x546 = xs.(2) in
        match Jit.unify_sync v0 x541 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x542 with
          | `CompoundN ("exec", xs) when Array.length xs = 3 ->
              (let x543 = xs.(0) in let x544 = xs.(1) in let x545 = xs.(2) in
              match Jit.unify_sync v1 x543 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x544 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x545 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exec" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x546 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exec" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c16_slow a0 a1 ctx cc alt | Ok ->
  p19_c16_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c16_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c16_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("exp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "exp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c17_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c17_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c17_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 18:  equal(fact_(V0),fact_loop(V0,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: fact_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fact_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fact_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fact_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: fact_loop(V0,1) *)
  let st = match pl_deref a1 with
    | `Compound2 ("fact_loop", x547, x548) ->
        (match Jit.unify_sync v0 x547 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x548 k549 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fact_loop" [| v0; k550 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fact_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c18_slow a0 a1 ctx cc alt | Ok ->
  p19_c18_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c18_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fact_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fact_loop" [| v0; k551 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c18_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c18_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: falsify(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("falsify", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "falsify" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "falsify" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: falsify1(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("falsify1", x552, x554) ->
        (let st = match pl_deref x552 with
          | `Compound1 ("normalize", x553) ->
              (match Jit.unify_sync v0 x553 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x554 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "falsify1" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c19_slow a0 a1 ctx cc alt | Ok ->
  p19_c19_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c19_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "falsify" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c19_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c19_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: fix(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fix", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fix" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(numberp(V0),V0,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x555 = xs.(0) in let x557 = xs.(1) in let x558 = xs.(2) in
        let st = match pl_deref x555 with
          | `Compound1 ("numberp", x556) ->
              (match Jit.unify_sync v0 x556 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x557 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x558 k559 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k560 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c20_slow a0 a1 ctx cc alt | Ok ->
  p19_c20_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c20_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k561 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c20_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c20_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: flatten(cdr(gopher(V0))) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", x562) ->
        (let st, v0 = match pl_deref x562 with
          | `Compound1 ("cdr", x563) ->
              (let st, v0 = match pl_deref x563 with
                | `Compound1 ("gopher", v0) ->
                    (Ok, v0)
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
                | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "cdr" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),cdr(flatten(V0)),cons(zero,[])) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x564 = xs.(0) in let x566 = xs.(1) in let x569 = xs.(2) in
        let st = match pl_deref x564 with
          | `Compound1 ("listp", x565) ->
              (match Jit.unify_sync v0 x565 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x566 with
          | `Compound1 ("cdr", x567) ->
              (let st = match pl_deref x567 with
                | `Compound1 ("flatten", x568) ->
                    (match Jit.unify_sync v0 x568 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cdr" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_ground x569 k570 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k571 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c21_slow a0 a1 ctx cc alt | Ok ->
  p19_c21_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c21_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k572 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c21_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c21_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: gcd(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("gcd", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gcd" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "gcd" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c22_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c22_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "gcd" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c22_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c22_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: get(V1,set(V0,V2,V3)) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `Compound2 ("get", v1, x573) ->
        (let st, v0, v2, v3 = match pl_deref x573 with
          | `CompoundN ("set", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
              (Ok, v0, v2, v3)
          | `V _ as v ->
              let v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm); (Ok, v0, v2, v3)
          | t -> (Jit.compound_mismatch t "set" 3, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2, v3))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(eqp(V1,V0),V2,get(V1,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x574 = xs.(0) in let x577 = xs.(1) in let x578 = xs.(2) in
        let st = match pl_deref x574 with
          | `Compound2 ("eqp", x575, x576) ->
              (match Jit.unify_sync v1 x575 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x576 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "eqp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x577 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x578 with
          | `Compound2 ("get", x579, x580) ->
              (match Jit.unify_sync v1 x579 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x580 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "get" [| v1; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "get" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c23_slow a0 a1 ctx cc alt | Ok ->
  p19_c23_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c23_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c23_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c23_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greatereqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x581) ->
        (let st = match pl_deref x581 with
          | `Compound2 ("lessp", x582, x583) ->
              (match Jit.unify_sync v1 x582 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x583 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c24_slow a0 a1 ctx cc alt | Ok ->
  p19_c24_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c24_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c24_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c24_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c25_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greatereqpr(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqpr", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqpr" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c25_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x584) ->
        (let st = match pl_deref x584 with
          | `Compound2 ("lessp", x585, x586) ->
              (match Jit.unify_sync v1 x585 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x586 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c25_slow a0 a1 ctx cc alt | Ok ->
  p19_c25_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c25_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c25_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c25_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c26 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c26_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greaterp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("greaterp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "greaterp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c26_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: lessp(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("lessp", x587, x588) ->
        (match Jit.unify_sync v1 x587 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x588 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c26_slow a0 a1 ctx cc alt | Ok ->
  p19_c26_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c26_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c26_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c26_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c27 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c27_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: if(if(V0,V1,V4),V2,V3) *)
  let st, v0, v1, v4, v2, v3 = match pl_deref a0 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x589 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v0, v1, v4 = match pl_deref x589 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v1 = xs.(1) in let v4 = xs.(2) in
              (Ok, v0, v1, v4)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); (Ok, v0, v1, v4)
          | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v4, v2, v3))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v4 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v0, v1, v4, v2, v3)
    | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c27_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,V2,V3),if(V4,V2,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x590 = xs.(0) in let x591 = xs.(1) in let x595 = xs.(2) in
        match Jit.unify_sync v0 x590 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x591 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x592 = xs.(0) in let x593 = xs.(1) in let x594 = xs.(2) in
              match Jit.unify_sync v1 x592 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x593 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x594 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x595 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x596 = xs.(0) in let x597 = xs.(1) in let x598 = xs.(2) in
              match Jit.unify_sync v4 x596 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x597 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x598 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c27_slow a0 a1 ctx cc alt | Ok ->
  p19_c27_body v0 v1 v4 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c27_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c27_body v0 v1 v4 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c27_body v0 v1 v4 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c28 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c28_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iff(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("iff", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "iff" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "iff" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c28_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(implies(V0,V1),implies(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x599, x602) ->
        (let st = match pl_deref x599 with
          | `Compound2 ("implies", x600, x601) ->
              (match Jit.unify_sync v0 x600 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x601 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x602 with
          | `Compound2 ("implies", x603, x604) ->
              (match Jit.unify_sync v1 x603 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x604 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c28_slow a0 a1 ctx cc alt | Ok ->
  p19_c28_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c28_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "iff" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c28_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c28_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c29_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: implies(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("implies", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c29_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,t,f),t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x605 = xs.(0) in let x606 = xs.(1) in let x614 = xs.(2) in
        match Jit.unify_sync v0 x605 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x606 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x607 = xs.(0) in let x608 = xs.(1) in let x610 = xs.(2) in
              match Jit.unify_sync v1 x607 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x608 k609 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x610 k611 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k612; k613 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x614 k615 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k616; k617 |]) :> plTerm); k618 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c29_slow a0 a1 ctx cc alt | Ok ->
  p19_c29_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c29_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k619; k620 |]) :> plTerm); k621 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c29_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c29_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c30 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c30_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: last(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("last", x622) ->
        (let st, v1, v0 = match pl_deref x622 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "last" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c30_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x623 = xs.(0) in let x625 = xs.(1) in let x627 = xs.(2) in
        let st = match pl_deref x623 with
          | `Compound1 ("listp", x624) ->
              (match Jit.unify_sync v0 x624 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x625 with
          | `Compound1 ("last", x626) ->
              (match Jit.unify_sync v0 x626 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "last" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x627 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x628 = xs.(0) in let x630 = xs.(1) in let x634 = xs.(2) in
              let st = match pl_deref x628 with
                | `Compound1 ("listp", x629) ->
                    (match Jit.unify_sync v1 x629 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "listp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x630 with
                | `Compound1 ("cons", x631) ->
                    (let st = match pl_deref x631 with
                      | `Compound1 ("car", x632) ->
                          (let st = match pl_deref x632 with
                            | `Compound1 ("last", x633) ->
                                (match Jit.unify_sync v1 x633 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v1 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "last" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "car" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "cons" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x634 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c30_slow a0 a1 ctx cc alt | Ok ->
  p19_c30_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c30_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c30_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c30_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 31:  equal(length(V1),V0):-mylength(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c31 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c31_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: length(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("length", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c31_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c31_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c31_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c31_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c31_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c32 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c32_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: lesseqp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("lesseqp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "lesseqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c32_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x635) ->
        (let st = match pl_deref x635 with
          | `Compound2 ("lessp", x636, x637) ->
              (match Jit.unify_sync v1 x636 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x637 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c32_slow a0 a1 ctx cc alt | Ok ->
  p19_c32_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c32_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c32_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c32_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c33 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c33_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: lessp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("lessp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c33_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c33_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c33_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c33_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c33_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 34:  equal(listp(gopher(V0)),listp(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c34 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c34_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: listp(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("listp", x638) ->
        (let st, v0 = match pl_deref x638 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "listp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c34_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: listp(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("listp", x639) ->
        (match Jit.unify_sync v0 x639 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "listp" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c34_slow a0 a1 ctx cc alt | Ok ->
  p19_c34_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c34_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "listp" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c34_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c34_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c35 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c35_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mc_flatten(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("mc_flatten", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "mc_flatten" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c35_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(flatten(V1),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x640, x642) ->
        (let st = match pl_deref x640 with
          | `Compound1 ("flatten", x641) ->
              (match Jit.unify_sync v1 x641 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x642 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c35_slow a0 a1 ctx cc alt | Ok ->
  p19_c35_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c35_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c35_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c35_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c36 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c36_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: meaning(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("meaning", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "meaning" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "meaning" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c36_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c36_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c36_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "meaning" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c36_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c36_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c37 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c37_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boyer_member(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_member", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_member" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c37_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c37_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c37_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c37_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c37_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 38:  equal(not(V0),if(V0,f,t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c38 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c38_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: not(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("not", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c38_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,f,t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x643 = xs.(0) in let x644 = xs.(1) in let x646 = xs.(2) in
        match Jit.unify_sync v0 x643 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x644 k645 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x646 k647 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; k648; k649 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c38_slow a0 a1 ctx cc alt | Ok ->
  p19_c38_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c38_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k650; k651 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c38_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c38_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c39 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c39_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nth(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("nth", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "nth" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "nth" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c39_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c39_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c39_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "nth" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c39_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c39_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c40 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c40_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: numberp(greatest_factor(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("numberp", x652) ->
        (let st, v0, v1 = match pl_deref x652 with
          | `Compound2 ("greatest_factor", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "numberp" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c40_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x653) ->
        (let st = match pl_deref x653 with
          | `Compound2 ("and", x654, x663) ->
              (let st = match pl_deref x654 with
                | `Compound2 ("or", x655, x657) ->
                    (let st = match pl_deref x655 with
                      | `Compound1 ("zerop", x656) ->
                          (match Jit.unify_sync v1 x656 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x657 with
                      | `Compound2 ("equal", x658, x659) ->
                          (match Jit.unify_sync v1 x658 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x659 k660 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k661 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k662 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x663 with
                | `Compound1 ("not", x664) ->
                    (let st = match pl_deref x664 with
                      | `Compound1 ("numberp", x665) ->
                          (match Jit.unify_sync v0 x665 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k666 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k667 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c40_slow a0 a1 ctx cc alt | Ok ->
  p19_c40_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c40_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k668 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c40_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c40_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c41 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c41_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: or(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("or", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "or" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "or" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c41_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,t,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 4 ->
        (let x669 = xs.(0) in let x670 = xs.(1) in let x672 = xs.(2) in let x680 = xs.(3) in
        match Jit.unify_sync v0 x669 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x670 k671 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x672 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x673 = xs.(0) in let x674 = xs.(1) in let x676 = xs.(2) in
              match Jit.unify_sync v1 x673 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x674 k675 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x676 k677 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k678; k679 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x680 k681 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; k682; ((pl_callable "if" [| v1; k683; k684 |]) :> plTerm); k685 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c41_slow a0 a1 ctx cc alt | Ok ->
  p19_c41_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c41_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "or" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k686; ((pl_callable "if" [| v1; k687; k688 |]) :> plTerm); k689 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c41_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c41_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c42 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c42_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c42_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c42_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c42_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c42_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c42_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c43 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c43_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: power_eval(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("power_eval", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "power_eval" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c43_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c43_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c43_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c43_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c43_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c44 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c44_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: prime(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("prime", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "prime" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c44_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x690, x693) ->
        (let st = match pl_deref x690 with
          | `Compound1 ("not", x691) ->
              (let st = match pl_deref x691 with
                | `Compound1 ("zerop", x692) ->
                    (match Jit.unify_sync v0 x692 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x693 with
          | `Compound2 ("and", x694, x701) ->
              (let st = match pl_deref x694 with
                | `Compound1 ("not", x695) ->
                    (let st = match pl_deref x695 with
                      | `Compound2 ("equal", x696, x697) ->
                          (match Jit.unify_sync v0 x696 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_ground x697 k698 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k699 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k700 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x701 with
                | `Compound2 ("prime1", x702, x703) ->
                    (match Jit.unify_sync v0 x702 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x703 with
                      | `Compound1 ("decr", x704) ->
                          (match Jit.unify_sync v0 x704 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "decr" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "prime1" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k705 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k706 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c44_slow a0 a1 ctx cc alt | Ok ->
  p19_c44_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c44_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k707 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c44_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c44_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c45 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c45_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: prime_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("prime_list", x708) ->
        (let st, v1, v0 = match pl_deref x708 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "prime_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c45_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(prime_list(V1),prime_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x709, x711) ->
        (let st = match pl_deref x709 with
          | `Compound1 ("prime_list", x710) ->
              (match Jit.unify_sync v1 x710 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x711 with
          | `Compound1 ("prime_list", x712) ->
              (match Jit.unify_sync v0 x712 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c45_slow a0 a1 ctx cc alt | Ok ->
  p19_c45_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c45_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c45_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c45_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c46 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c46_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: quotient(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("quotient", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c46_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c46_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c46_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c46_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c46_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c47 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c47_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: remainder(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("remainder", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c47_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c47_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c47_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c47_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c47_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 48:  equal(reverse_(V0),reverse_loop(V0,[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c48 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c48_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c48_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: reverse_loop(V0,[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("reverse_loop", x713, x714) ->
        (match Jit.unify_sync v0 x713 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x714 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c48_slow a0 a1 ctx cc alt | Ok ->
  p19_c48_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c48_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c48_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c48_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c49 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c49_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse(append(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("reverse", x715) ->
        (let st, v0, v1 = match pl_deref x715 with
          | `Compound2 ("append", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c49_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(reverse(V1),reverse(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x716, x718) ->
        (let st = match pl_deref x716 with
          | `Compound1 ("reverse", x717) ->
              (match Jit.unify_sync v1 x717 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x718 with
          | `Compound1 ("reverse", x719) ->
              (match Jit.unify_sync v0 x719 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c49_slow a0 a1 ctx cc alt | Ok ->
  p19_c49_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c49_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c49_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c49_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c50 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c50_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse_loop(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("reverse_loop", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "reverse_loop" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c50_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c50_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c50_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c50_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c50_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c51 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c51_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: samefringe(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("samefringe", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "samefringe" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c51_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: equal(flatten(V1),flatten(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x720, x722) ->
        (let st = match pl_deref x720 with
          | `Compound1 ("flatten", x721) ->
              (match Jit.unify_sync v1 x721 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x722 with
          | `Compound1 ("flatten", x723) ->
              (match Jit.unify_sync v0 x723 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c51_slow a0 a1 ctx cc alt | Ok ->
  p19_c51_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c51_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c51_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c51_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c52 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c52_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sigma(zero,V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("sigma", x724, v0) ->
        (match Jit.match_atomic x724 k725 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sigma" [| k726; v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sigma" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c52_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quotient(times(V0,add1(V0)),2) *)
  let st = match pl_deref a1 with
    | `Compound2 ("quotient", x727, x731) ->
        (let st = match pl_deref x727 with
          | `Compound2 ("times", x728, x729) ->
              (match Jit.unify_sync v0 x728 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x729 with
                | `Compound1 ("add1", x730) ->
                    (match Jit.unify_sync v0 x730 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "add1" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x731 k732 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k733 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "quotient" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c52_slow a0 a1 ctx cc alt | Ok ->
  p19_c52_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c52_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sigma" [| k734; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k735 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c52_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c52_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c53 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c53_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sort2(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("sort2", x736) ->
        (let st, v1, v0 = match pl_deref x736 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "sort2" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c53_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: delete(V1,sort2(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("delete", x737, x738) ->
        (match Jit.unify_sync v1 x737 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x738 with
          | `Compound1 ("sort2", x739) ->
              (match Jit.unify_sync v0 x739 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "sort2" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "delete" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c53_slow a0 a1 ctx cc alt | Ok ->
  p19_c53_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c53_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c53_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c53_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c54 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c54_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: tautology_checker(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("tautology_checker", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "tautology_checker" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "tautology_checker" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c54_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: tautologyp(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("tautologyp", x740, x742) ->
        (let st = match pl_deref x740 with
          | `Compound1 ("normalize", x741) ->
              (match Jit.unify_sync v0 x741 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x742 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "tautologyp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c54_slow a0 a1 ctx cc alt | Ok ->
  p19_c54_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c54_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "tautology_checker" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c54_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c54_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c55 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c55_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c55_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c55_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c55_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c55_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c55_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c56 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c56_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("times_list", x743) ->
        (let st, v1, v0 = match pl_deref x743 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c56_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: times(times_list(V1),times_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x744, x746) ->
        (let st = match pl_deref x744 with
          | `Compound1 ("times_list", x745) ->
              (match Jit.unify_sync v1 x745 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x746 with
          | `Compound1 ("times_list", x747) ->
              (match Jit.unify_sync v0 x747 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c56_slow a0 a1 ctx cc alt | Ok ->
  p19_c56_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c56_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c56_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c56_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 57:  equal(value(normalize(V1),V0),value(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c57 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c57_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: value(normalize(V1),V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("value", x748, v0) ->
        (let st, v1 = match pl_deref x748 with
          | `Compound1 ("normalize", v1) ->
              (Ok, v1)
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "normalize" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "normalize" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "value" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c57_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: value(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("value", x749, x750) ->
        (match Jit.unify_sync v1 x749 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x750 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "value" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "value" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c57_slow a0 a1 ctx cc alt | Ok ->
  p19_c57_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c57_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "value" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c57_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c57_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c58 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c58_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: zerop(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("zerop", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "zerop" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c58_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: or(equal(V0,zero),not(numberp(V0))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x751, x756) ->
        (let st = match pl_deref x751 with
          | `Compound2 ("equal", x752, x753) ->
              (match Jit.unify_sync v0 x752 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x753 k754 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k755 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x756 with
          | `Compound1 ("not", x757) ->
              (let st = match pl_deref x757 with
                | `Compound1 ("numberp", x758) ->
                    (match Jit.unify_sync v0 x758 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k759 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c58_slow a0 a1 ctx cc alt | Ok ->
  p19_c58_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c58_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "zerop" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k760 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c58_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c58_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:rewrite_args/3

   %% clause 0:  rewrite_args(0,V0,V1):-!.
   %% clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> if Z.equal z k9 then p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt) else p0_c1 a0 a1 a2 ctx cc alt
  | _ -> p0_c1 a0 a1 a2 ctx cc alt

(* clause 0:  rewrite_args(0,V0,V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k2 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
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
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k4) with Jit.Not_int -> None) with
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
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  rewrite(V0,V0):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 ctx cc alt | Ok ->
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r142 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r144 [| v1; v5; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r144 [| v2; v5; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk143 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> plUnify v0 v2 (fun alt -> flush_wakeups kk143 alt) alt) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk143 alt) alt else plFail alt)) alt) alt else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:boyer_member/2

   %% clause 0:  boyer_member(V1,[V1|V0]):-!.
   %% clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  boyer_member(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h187 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h187 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 ctx cc alt | Ok ->
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 ctx cc alt | Ok ->
  p14_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:truep/2

   %% clause 0:  truep(t,V0):-!.
   %% clause 1:  truep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "t" -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt) | _ -> p23_c1 a0 a1 ctx cc alt)
  | _ -> p23_c1 a0 a1 ctx cc alt

(* clause 0:  truep(t,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: t *)
  match Jit.match_atomic a0 k820 with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k821 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  truep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:falsep/2

   %% clause 0:  falsep(f,V0):-!.
   %% clause 1:  falsep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "f" -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt) | _ -> p7_c1 a0 a1 ctx cc alt)
  | _ -> p7_c1 a0 a1 ctx cc alt

(* clause 0:  falsep(f,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: f *)
  match Jit.match_atomic a0 k117 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k118 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  falsep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:tautology/3

   %% clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 ctx cc alt

(* clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p15_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk189 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt188 = alt in let alt = plPushAlt (fun alt -> (let alt190 = alt in let alt = plPushAlt (fun alt -> (let alt191 = alt in plUnify v0 ((pl_callable "if" [| v4; v5; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun _ -> scc_prune alt191; let alt = alt191 in (let alt192 = alt in let alt = plPushAlt (fun alt -> (let alt193 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) ((Jit.cons v4 v1)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) ((Jit.cons v4 v2)) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk189 alt) alt else plFail alt)) alt) alt else plFail alt)) alt193 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt193; let alt = alt193 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk189 alt) alt else plFail alt)) alt) alt else plFail alt))) alt192 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v4) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt192; let alt = alt192 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk189 alt) alt else plFail alt)) alt) alt else plFail alt))) alt) alt)) alt190 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt190; let alt = alt190 in plFail alt) alt) alt else plFail alt))) alt188 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt188; let alt = alt188 in kk189 alt) alt) alt else plFail alt)))


(* ==========================================================================
   user:tautology/1

   %% clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 ctx cc alt

(* clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (Jit.nil) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (Jit.nil) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("implies", 2) -> p21_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0)) *)
  let st, v1, v4, v3, v2, v0 = match pl_deref a0 with
    | `Compound2 ("implies", x782, x792) ->
        (let st, v1, v4, v3, v2, v0 = match pl_deref x782 with
          | `Compound2 ("and", x783, x784) ->
              (let st, v1, v4 = match pl_deref x783 with
                | `Compound2 ("implies", v1, v4) ->
                    (Ok, v1, v4)
                | `V _ as v ->
                    let v1 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v1; v4 |]) :> plTerm); (Ok, v1, v4)
                | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2, v0 = match pl_deref x784 with
                | `Compound2 ("and", x785, x787) ->
                    (let st, v3 = match pl_deref x785 with
                      | `Compound2 ("implies", x786, v3) ->
                          (match Jit.unify_sync v4 x786 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v3))
                      | `V _ as v ->
                          let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v4; v3 |]) :> plTerm), v3)
                      | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v2, v0 = match pl_deref x787 with
                      | `Compound2 ("and", x788, x790) ->
                          (let st, v2 = match pl_deref x788 with
                            | `Compound2 ("implies", x789, v2) ->
                                (match Jit.unify_sync v3 x789 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v2))
                            | `V _ as v ->
                                let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v3; v2 |]) :> plTerm), v2)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          let st, v0 = match pl_deref x790 with
                            | `Compound2 ("implies", x791, v0) ->
                                (match Jit.unify_sync v2 x791 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v0))
                            | `V _ as v ->
                                let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v2; v0 |]) :> plTerm), v0)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v2, v0))
                      | `V _ as v ->
                          let v2 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm), v2, v0)
                      | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v3, v2, v0))
                | `V _ as v ->
                    let v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v3, v2, v0)
                | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v1, v4, v3, v2, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
          | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st = match pl_deref x792 with
          | `Compound2 ("implies", x793, x794) ->
              (match Jit.unify_sync v1 x793 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x794 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v4, v3, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 ctx cc alt | Ok ->
  p21_c0_body v1 v4 v3 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v4 v3 v2 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v4 v3 v2 v0 (ctx:pl_context) cc alt =
  plUnify v1 k781 (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 k780 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 k779 (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 k778 (fun alt -> flush_wakeups (fun alt ->
      plUnify v0 k777 cc alt) alt) alt) alt) alt) alt) alt) alt) alt

let () = Jit.register "2b1f7180c9b24c0c9fa59aed256f76da" (fun () ->
  let batch = "2b1f7180c9b24c0c9fa59aed256f76da" in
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
