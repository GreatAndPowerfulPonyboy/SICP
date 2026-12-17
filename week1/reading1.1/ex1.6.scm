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
(sqrt 16)

(define (new-if predicate
         then-clause
         else-clause)
  (cond (predicate then-clause)
    (else else-clause)))

(define (sqrt-iter guess x)
  (new-if (good-enough? guess x)
    guess
    (sqrt-iter (improve guess x) x)))
; If special form evaluates the predicate, then the correct consequent expression
; Cond will do the regular recursive evaluation
; This means that instead of checkign good-enoguh first and choosing to improve, this will always evaluate the sq-rtiter on improving the guess
(sqrt 9)
