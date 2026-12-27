;; sicp 1.46

(define (iterative-improve good? improve)
  (define (try guess)
    (let ((next (improve guess)))
      (if (good? guess next)
          next
          (try next))))
  (lambda (guess) (try guess)))

(define (iter-sqrt x)
  (define dx 0.000001)
  (define (improve y) (/ (+ y (/ x y)) 2.0))
  (define (good? y z) (< (abs (- y z)) dx))
  ((iterative-improve good? improve) 1.0))

(define (fixed-point f first-guess)
  (define dx 0.000001)
  (define (improve y) (f y))
  (define (good? y z) (< (abs (- y z)) dx))
  ((iterative-improve good? improve) first-guess))
