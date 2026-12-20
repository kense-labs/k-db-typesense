---- MODULE Contract ----
\* sync: 41ba0c03953b3a92b1a22d122950a56af20616cc
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@41ba0c0
\* anchor accepted: verification/model.k:5@41ba0c0
\* anchor post: verification/model.k:5@41ba0c0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,6,7,8,10,11,12,14,15,16}
Observed == {2,3,4,6,7,8,10,11,12,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@41ba0c0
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
