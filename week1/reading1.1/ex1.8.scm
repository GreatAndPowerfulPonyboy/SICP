(define (cube x)
  (* x x x))
; Expect 27
(cube 3)
; Expect 0
(cube 0)
; Expect -27
(cube -3)

(define (square x)
  (* x x))
; Expect 4
(square 2)
; Expect 0
(square 0)
; Expect 4
(square -2)

(define (improve-cube guess x)
  (/ (+
      (/ x (square guess))
      (* 2 guess))
    3))

(define (good-enough? guess x)
  (< (abs (- (cube guess) x)) 0.001))

(define (cube-root-iter guess x)
  (if (good-enough? guess x)
    guess
    (cube-root-iter (improve-cube guess x) x)))
(define (cube-root x)
  (cube-root-iter 1.0 x))

; Expect 3
(cube-root 27)

; Expect 0, but same issues as the previous
(cube-root 0)
