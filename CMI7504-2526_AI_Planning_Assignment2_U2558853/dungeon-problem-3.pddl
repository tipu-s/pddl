(define (problem dungeon-problem-3)
   (:domain dungeon-escape)
   (:objects 
        ;; Top Row from Right to Left
        u_1 u_2 u_3 u_4 u_5_goal - object
        ;; Top Mid Row from Right to Left
        u_m_1 u_m_2 u_m_3 u_m_4 u_m_5 - object
        ;; Bottom Mid Row from Right to Left
        l_m_1 l_m_2 l_m_3 l_m_4 l_m_5 - object
        ;; Lower Row from Right to Left
        l_1_start l_2 l_3 l_4 l_5 - object
   )

   (:init 
        ;; =======================================================
        ;; TYPE DECLARATIONS
        ;; =======================================================
        (room u_1) (room u_2) (room u_3) (room u_4) (room u_5_goal)
        (room u_m_1) (room u_m_2) (room u_m_3) (room u_m_4) (room u_m_5)
        (room l_m_1) (room l_m_2) (room l_m_3) (room l_m_4) (room l_m_5)
        (room l_1_start) (room l_2) (room l_3) (room l_4) (room l_5)

        ;; ROOM ATTRIBUTES (Based on Problem 3 Map)

        ;; Top Row (Right to Left)
        (has-sword u_1)         ; S
        (has-monster u_2)       ; M
        (has-monster u_3)       ; M
        (has-trap u_4)          ; T
        (is-empty u_5_goal)     ; Escape Exit (G)

        ;; Top Mid Row (Right to Left)
        (has-trap u_m_1)        ; T
        (has-trap u_m_2)        ; T
        (has-sword u_m_3)       ; S
        (has-monster u_m_4)     ; M
        (has-trap u_m_5)        ; T

        ;; Bottom Mid Row (Right to Left)
        (is-empty l_m_1)        ; Empty
        (has-monster l_m_2)     ; M
        (has-trap l_m_3)        ; T
        (has-monster l_m_4)     ; M
        (has-sword l_m_5)       ; S

        ;; Lower Row (Right to Left)
        (is-empty l_1_start)    ; Initial Start Location (I)
        (has-monster l_2)       ; M
        (has-sword l_3)         ; S
        (has-monster l_4)       ; M
        (has-trap l_5)          ; T

        
        ;; --- TOP ROW HORIZONTAL CONNECTIONS ---
        (connected u_1 u_2) (connected u_2 u_1)
        (connected u_2 u_3) (connected u_3 u_2)
        (connected u_3 u_4) (connected u_4 u_3)
        (connected u_4 u_5_goal) (connected u_5_goal u_4)

        ;; --- TOP MID ROW HORIZONTAL CONNECTIONS ---
        (connected u_m_1 u_m_2) (connected u_m_2 u_m_1)
        (connected u_m_2 u_m_3) (connected u_m_3 u_m_2)
        (connected u_m_3 u_m_4) (connected u_m_4 u_m_3)
        (connected u_m_4 u_m_5) (connected u_m_5 u_m_4)

        ;; --- BOTTOM MID ROW HORIZONTAL CONNECTIONS ---
        (connected l_m_1 l_m_2) (connected l_m_2 l_m_1)
        (connected l_m_2 l_m_3) (connected l_m_3 l_m_2)
        (connected l_m_3 l_m_4) (connected l_m_4 l_m_3)
        (connected l_m_4 l_m_5) (connected l_m_5 l_m_4)

        ;; --- LOWER ROW HORIZONTAL CONNECTIONS ---
        (connected l_1_start l_2) (connected l_2 l_1_start)
        (connected l_2 l_3) (connected l_3 l_2)
        (connected l_3 l_4) (connected l_4 l_3)
        (connected l_4 l_5) (connected l_5 l_4)

        ;; --- VERTICAL COLUMN 1 CONNECTIONS (Rightmost Column) ---
        (connected u_1 u_m_1) (connected u_m_1 u_1)
        (connected u_m_1 l_m_1) (connected l_m_1 u_m_1)
        (connected l_m_1 l_1_start) (connected l_1_start l_m_1)

        ;; --- VERTICAL COLUMN 2 CONNECTIONS ---
        (connected u_2 u_m_2) (connected u_m_2 u_2)
        (connected u_m_2 l_m_2) (connected l_m_2 u_m_2)
        (connected l_m_2 l_2) (connected l_2 l_m_2)

        ;; --- VERTICAL COLUMN 3 CONNECTIONS ---
        (connected u_3 u_m_3) (connected u_m_3 u_3)
        (connected u_m_3 l_m_3) (connected l_m_3 u_m_3)
        (connected l_m_3 l_3) (connected l_3 l_m_3)

        ;; --- VERTICAL COLUMN 4 CONNECTIONS ---
        (connected u_4 u_m_4) (connected u_m_4 u_4)
        (connected u_m_4 l_m_4) (connected l_m_4 u_m_4)
        (connected l_m_4 l_4) (connected l_4 l_m_4)

        ;; --- VERTICAL COLUMN 5 CONNECTIONS (Leftmost Column) ---
        (connected u_5_goal u_m_5) (connected u_m_5 u_5_goal)
        (connected u_m_5 l_m_5) (connected l_m_5 u_m_5)
        (connected l_m_5 l_5) (connected l_5 l_m_5)

        ;; HERO INITIAL STATE
        (hero-at l_1_start)
        (empty-handed)
   )

   (:goal 
        (and (hero-at u_5_goal))
   )
)