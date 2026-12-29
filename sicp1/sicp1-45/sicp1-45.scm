;; sicp 1.45

(define (log2 x) (/ (log x) (log 2)))

(define (compose f g) (lambda (x) (f (g x))))

(define (repeated f n)
  (if (= n 1) f
      (compose f (repeated f (- n 1)))))

(define (average-damp f) (lambda (x) (/ (+ x (f x)) 2.0)))

(define (fixed-point f first-guess)
  (define dx 0.000001)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) dx))
  (define (try guess)
    (let ((next (f guess)))
      (if (close-enough? guess next)
	  next
	  (try next))))
  (try first-guess))

(define (nth-root x n)
  (fixed-point
   ((repeated average-damp (exact (floor (log2 n))))
    (lambda (y) (/ x (expt y (- n 1)))))
   1.0))

