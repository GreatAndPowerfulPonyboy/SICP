; Define a proceusre that takes three numbers as arguments and returns the sum of the squares of the two larger numbers

(define (square x)
  (* x x))
(square 8)

(square -5)

(square 0)

(define (sum-of-squares x y)
  (+ (square x) (square y)))

(sum-of-squares 3 4)

(sum-of-squares -1 5)

(define (min-of-3 x y z)
  (cond ((and (<= x y) (<= x z)) x)
    ((and (<= y x) (<= y z)) y)
    ((and (<= z x) (<= z y)) z)))

(min-of-3 11 -9 2)

(define (squared-sum-of-largest x y z)
  (cond ((=
           (min-of-3 x y z)
           x)
         (sum-of-squares y z))
    ((=
        (min-of-3 x y z)
        y)
      (sum-of-squares x z))
    ((= (min-of-3 x y z) z)
      (sum-of-squares x y))))

(squared-sum-of-largest 0 1 2)

(squared-sum-of-largest 1 2 3)

(squared-sum-of-largest -5 9 0)
