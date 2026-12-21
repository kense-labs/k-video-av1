---- MODULE Contract ----
\* sync: 98b59c89690f8dc1c9caa625a9f9b8f8a0a703d7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@98b59c8
\* anchor accepted: verification/model.k:5@98b59c8
\* anchor post: verification/model.k:5@98b59c8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@98b59c8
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
