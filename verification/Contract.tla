---- MODULE Contract ----
\* sync: d6f7a989231ec86a4490390c0a13b2ff333c62b6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@d6f7a98
\* anchor accepted: verification/model.k:6@d6f7a98
\* anchor post: verification/model.k:6@d6f7a98
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,8}
Observed == {4,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@d6f7a98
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
