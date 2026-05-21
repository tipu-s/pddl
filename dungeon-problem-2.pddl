(define (problem dungeon-problem-2)
   (:domain dungeon-escape)
   (:objects 
        room_I room_G - object
        u1 u2 u3 u4 u5 - object  ; Upper Row (Right to Left)
        l1 l2 l3 l4 l5 - object  ; Lower Row (Right to Left)
   )

   (:init 
        ;; Type declarations
        (room room_I) (room room_G)
        (room u1) (room u2) (room u3) (room u4) (room u5)
        (room l1) (room l2) (room l3) (room l4) (room l5)

        ;; ROOM ATTRIBUTES (Based on Problem 2 Map)
        
        ;; Starting and Ending Zones
        (is-empty room_I)
        (is-empty room_G)

        ;; Upper Row
        (has-sword u1)     ; S
        (has-monster u2)   ; M
        (has-monster u3)   ; M
        (has-trap u4)      ; T
        (has-trap u5)      ; T

        ;; Lower Row
        (has-trap l1)      ; T
        (has-trap l2)      ; T
        (has-sword l3)     ; S
        (has-monster l4)   ; M
        (has-trap l5)      ; T


        ;; 1. Connections from Initial Room (room_I)
        (connected room_I u1)      (connected u1 room_I)
        (connected room_I l1)      (connected l1 room_I)

        ;; 2. Column 1 to Column 2 (Horizontal & Diagonal Cross)
        (connected u1 u2)          (connected u2 u1)
        (connected l1 l2)          (connected l2 l1)
        (connected u1 l2)          (connected l2 u1)
        (connected l1 u2)          (connected u2 l1)

        ;; 3. Column 2 to Column 3 (Horizontal & Diagonal Cross)
        (connected u2 u3)          (connected u3 u2)
        (connected l2 l3)          (connected l3 l2)
        (connected u2 l3)          (connected l3 u2)
        (connected l2 u3)          (connected u3 l2)

        ;; 4. Column 3 to Column 4 (Horizontal & Diagonal Cross)
        (connected u3 u4)          (connected u4 u3)
        (connected l3 l4)          (connected l4 l3)
        (connected u3 l4)          (connected l4 u3)
        (connected l3 u4)          (connected u4 l3)

        ;; 5. Column 4 to Column 5 (Horizontal & Diagonal Cross)
        (connected u4 u5)          (connected u5 u4)
        (connected l4 l5)          (connected l5 l4)
        (connected u4 l5)          (connected l5 u4)
        (connected l4 u5)          (connected u5 l4)

        ;; 6. Connections to Goal Room (room_G)
        (connected u5 room_G)      (connected room_G u5)
        (connected l5 room_G)      (connected room_G l5)

        ;; HERO INITIAL STATE
        (hero-at room_I)
        (empty-handed)
   )

   (:goal 
        (and (hero-at room_G))
   )
)