---- MODULE Contract ----
\* sync: b03084fa1c684d187ee33c11b65f048fc0d40de1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b03084f
\* anchor accepted: verification/model.k:5@b03084f
\* anchor post: verification/model.k:5@b03084f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b03084f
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
