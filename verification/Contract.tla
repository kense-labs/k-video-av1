---- MODULE Contract ----
\* sync: c48da2f2b905e44ae831c741214666438b087a67
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c48da2f
\* anchor accepted: verification/model.k:5@c48da2f
\* anchor post: verification/model.k:5@c48da2f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c48da2f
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
