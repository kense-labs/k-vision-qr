---- MODULE Contract ----
\* sync: 8c8f3873dbf888f68a6f1a155fd3fc801ec227b4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8c8f387
\* anchor accepted: verification/model.k:5@8c8f387
\* anchor post: verification/model.k:5@8c8f387
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8,10}
Observed == {4,6,8,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8c8f387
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
