(define (problem dungeon-problem-1)
   (:domain dungeon-escape)
   (:objects 
        room_I room_G - object
        u1 u2 u3 - object        ; Upper Row (Right to Left)
        l1 l2 l3 - object        ; Lower Row (Right to Left)
   )

   (:init 
        ;; Type declarations
        (room room_I) (room room_G)
        (room u1) (room u2) (room u3)
        (room l1) (room l2) (room l3)

        ;; ROOM ATTRIBUTES (Based on Problem 1 Map)
        
        ;; Starting and Ending Zones
        (is-empty room_I)
        (is-empty room_G)

        ;; Upper Row (u1 = Rightmost, u3 = Leftmost)
        (has-sword u1)     ; S
        (has-monster u2)   ; M
        (has-trap u3)      ; T

        ;; Lower Row (l1 = Rightmost, l3 = Leftmost)
        (has-monster l1)   ; M
        (is-empty l2)      ; Empty Box (The perfect pivot room!)
        (is-empty l3)      ; Empty Box

        ;; ==========================================
        ;; CORRIDOR CONNECTIONS (Undirected Graph)
        ;; ==========================================
        
        ;; 1. Connections from Initial Room (room_I)
        (connected room_I u1)      (connected u1 room_I)
        (connected room_I l1)      (connected l1 room_I)

        ;; side by side room connection
        (connected u1 u2)          (connected u2 u1)
        (connected u2 u3)          (connected u3 u2)
        (connected l1 l2)          (connected l2 l1)
        (connected l2 l3)          (connected l3 l2)

        ;; 3. upper to lower room connection
        (connected u1 l1)          (connected l1 u1)
        (connected u2 l2)          (connected l2 u2)
        (connected u3 l3)          (connected l3 u3)

        ;; 4. Connections to Goal Room (room_G)
        (connected u3 room_G)      (connected room_G u3)

        ;; HERO INITIAL STATE
        (hero-at room_I)
        (empty-handed)
   )

   (:goal 
        (and (hero-at room_G))
   )
)