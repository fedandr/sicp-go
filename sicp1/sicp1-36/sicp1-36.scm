;; sicp 1.36

;; x^x = 1000 --> x * log(x) = log(1000) --> x = log(1000)/log(x)
;; Convergence with average dumping is about 2.5 times faster than without.

(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (display guess)
    (newline)
    (let ((next (f guess)))
      (if (close-enough? guess next)
	  next
	  (try next))))
  (try first-guess))

(define (f x)
  (/ (log 1000) (log x)))

(newline)
(display "Without average dumping:")
(newline)
(display (fixed-point f 1.1)) 
(newline)
(newline)
(display "With average dumping:")
(newline)
(display (fixed-point (lambda (x) (/ (+ x (f x)) 2)) 1.1))
