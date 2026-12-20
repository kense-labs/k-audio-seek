---- MODULE Contract ----
\* sync: 0e33554296d3bd98a4dcf80d7afb4429df0541a8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0e33554
\* anchor accepted: verification/model.k:5@0e33554
\* anchor post: verification/model.k:5@0e33554
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0e33554
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
