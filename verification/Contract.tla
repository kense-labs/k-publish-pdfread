---- MODULE Contract ----
\* sync: 2a5e2863a819295b837be3dbe768c12561f8b7c6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@2a5e286
\* anchor accepted: verification/model.k:5@2a5e286
\* anchor post: verification/model.k:5@2a5e286
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,10,11,14,16}
Observed == {1,2,3,4,10,11,14,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@2a5e286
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
