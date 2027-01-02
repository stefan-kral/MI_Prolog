:- use_module(library(clpz)).

value_coinsAndNotes(Value,Total_Count,Cs) :-
    length(Cs, 15),
    Cs ins 0..sup,
    scalar_product([1,2,5,10,20,50,
		    100,200,
		    500,1000,2000,5000,10000,20000,50000],
		   Cs,
		   #=,
		   Value),
    sum(Cs,#=,Total_Count),
    labeling([min(Total_Count)],Cs).

/*

let minimize_notes_and_coins ~(cents:int) =
  if cents < 0 then failwith "minimize_notes_and_coins";
  [50000;20000;10000;5000;2000;1000;500;  (* notes: 500€ -> 5€ *)
   200;100;50;20;10;5;2;1]                (* coins:   2€ -> 1c *)
  |> List.fold_left (fun (n,v) el -> (n+v/el,v mod el)) (0,cents)
  |> Pair.fst;;

OCaml 5.2+
  */
