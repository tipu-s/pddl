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

   ;; 1. MOVE ACTION
   ;; The hero can move to an adjacent room if it hasn't been destroyed yet.
   ;; CRITICAL CONSTRAINT: The hero CANNOT move out of a room if it contains a trap that hasn't been disarmed.
   ;; CRITICAL EFFECT: The room the hero just left is permanently destroyed.
   (:action move
       :parameters (?from ?to)
       :precondition (and (room ?from) 
                          (room ?to) 
                          (hero-at ?from)
                          (connected ?from ?to)
                          (not (is-destroyed ?to))
                          (not (has-trap ?from))  ; Safe movement check (must disarm trap first)
                     )
       :effect (and (hero-at ?to)
                    (is-destroyed ?from)       ; The room left is now destroyed
                    (not (hero-at ?from))
               )
   )

   ;; 2. PICKUP-SWORD ACTION
   ;; Modeled directly after the 'pick' action from Gripper.
   ;; The hero can pick up a sword if present in the current room and they are empty-handed.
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
                    (is-empty ?r)             ; The room is now empty
               )
   )

   ;; 3. DISARM-TRAP ACTION
   ;; If there is a trap in the current room and the hero is empty-handed, they can disarm it.
   ;; Disarming changes the room status to empty, making it safe to move out of later.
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
   ;; The hero voluntarily destroys the sword they are holding to become empty-handed again.
   ;; CRITICAL CONSTRAINT: Cannot be safely done in a room with a monster or an active trap.
   (:action destroy-sword
       :parameters (?r)
       :precondition (and (room ?r)
                          (hero-at ?r)
                          (holding-sword)
                          (not (has-monster ?r))  ; Safe check: monster will kill hero if sword is destroyed
                          (not (has-trap ?r))     ; Safe check: trap will trigger if this action is performed
                     )
       :effect (and (empty-handed)
                    (not (holding-sword))
               )
   )
)