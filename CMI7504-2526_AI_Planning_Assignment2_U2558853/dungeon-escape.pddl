(define (domain dungeon-escape)
   (:requirements :strips)
   (:predicates 
        (room ?r)
        (hero-at ?r)
        (connected ?r1 ?r2)
        (has-monster ?r)
        (has-trap ?r)
        (has-sword ?r)
        (is-empty ?r)
        (is-destroyed ?r)
        (holding-sword)
        (empty-handed)
   )

   ;;1-A MOVE SAFE ACTION
   ;; For moving into rooms that DO NOT contain monsters.
   (:action move-safe
       :parameters (?from ?to)
       :precondition (and (room ?from) 
                          (room ?to) 
                          (hero-at ?from)
                          (connected ?from ?to)
                          (not (is-destroyed ?to))
                          (not (has-trap ?from))     ; Cannot leave an active trap
                          (not (has-monster ?to))    ; Target room must be clear of monsters
                     )
       :effect (and (hero-at ?to)
                    (is-destroyed ?from)       
                    (not (hero-at ?from))
               )
   )

   ;;1-B MOVE INTO MONSTER ACTION
   ;; Specifically for entering rooms that DO contain monsters. Requires a sword.
   (:action move-into-monster
       :parameters (?from ?to)
       :precondition (and (room ?from) 
                          (room ?to) 
                          (hero-at ?from)
                          (connected ?from ?to)
                          (not (is-destroyed ?to))
                          (not (has-trap ?from))     ; Cannot leave an active trap
                          (has-monster ?to)          ; Target room DOES have a monster
                          (holding-sword)            ; CRITICAL: Hero must have a weapon!
                     )
       :effect (and (hero-at ?to)
                    (is-destroyed ?from)       
                    (not (hero-at ?from))
               )
   )

   ;; 2. PICKUP-SWORD ACTION
   (:action pickup-sword
       :parameters (?r)
       :precondition (and (room ?r)
                          (hero-at ?r)
                          (has-sword ?r)
                          (empty-handed)
                     )
       :effect (and (holding-sword)
                    (not (empty-handed))       
                    (not (has-sword ?r))
                    (is-empty ?r)             
               )
   )

   ;; 3. DISARM-TRAP ACTION
   (:action disarm-trap
       :parameters (?r)
       :precondition (and (room ?r)
                          (hero-at ?r)
                          (has-trap ?r)
                          (empty-handed)        
                     )
       :effect (and (not (has-trap ?r))
                    (is-empty ?r)
               )
   )

   ;; 4. DESTROY-SWORD ACTION
   (:action destroy-sword
       :parameters (?r)
       :precondition (and (room ?r)
                          (hero-at ?r)
                          (holding-sword)
                          (not (has-monster ?r))  
                          (not (has-trap ?r))     
                     )
       :effect (and (empty-handed)              
                    (not (holding-sword))
               )
   )
)