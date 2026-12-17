(define (good-enough? guess x)
  (< (abs (- (square guess) x)) 0.001))
(define (improve guess x)
  (average guess (/ x guess)))
(define (average x y)
  (/ (+ x y) 2))
(define (sqrt-iter guess x)
  (if (good-enough? guess x)
    guess
    (sqrt-iter (improve guess x) x)))
(define (sqrt x)
  (sqrt-iter 1.0 x))

; This should eval to 1e-4
; but evaluates to 0.03125
(sqrt 1e-8)

; This should eval to 0
; But evals to 0.03125 as well
(sqrt 0)

; If the number is smaller than the tolerance, result is cooked

; Should eval to 1e4
(sqrt 1e8)
; Should eval to 1e26, never finishes
; Satisfying the good-enoguh check becomes impossible because differences between very large numbers are imprecise
(sqrt 1e52)

; Compare between guess and improve guess

(define (good-enough? guess x)
  (or (zero? (improve guess x))
    (< (/ (abs (- guess (improve guess x))) guess) 0.001)))

(sqrt 0)
