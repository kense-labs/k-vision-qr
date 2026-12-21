---- MODULE Contract ----
\* sync: 7041bb870f1b3d8783e3ca68aca1cf28de32f25c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7041bb8
\* anchor accepted: verification/model.k:5@7041bb8
\* anchor post: verification/model.k:5@7041bb8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8,10}
Observed == {4,6,8,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7041bb8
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
