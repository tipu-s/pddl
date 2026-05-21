(define (problem gripper-4-balls)
   (:domain gripper-strips)
   (:objects rooma roomb - object
             ball1 ball2 ball3 ball4 - object
             left right - object)
   
   (:init 
          ;; Define our rooms
          (room rooma)
          (room roomb)
          
          ;; Define our objects (balls)
          (ball ball1)
          (ball ball2)
          (ball ball3)
          (ball ball4)
          
          ;; Define our robot's actuators (grippers)
          (gripper left)
          (gripper right)
          
          ;; Initial positions of the robot and balls
          (at-robby rooma)
          (at ball1 rooma)
          (at ball2 rooma)
          (at ball3 rooma)
          (at ball4 rooma)
          
          ;; Initial state of the grippers (both empty/free)
          (free left)
          (free right)
   )

   (:goal (and (at ball1 roomb)
               (at ball2 roomb)
               (at ball3 roomb)
               (at ball4 roomb)
          )
   )
)