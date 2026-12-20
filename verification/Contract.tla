---- MODULE Contract ----
\* sync: bfb520b98aa505e2abeab2beb2666d98f0e99ea4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@bfb520b
\* anchor accepted: verification/model.k:5@bfb520b
\* anchor post: verification/model.k:5@bfb520b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6}
Observed == {6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@bfb520b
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
