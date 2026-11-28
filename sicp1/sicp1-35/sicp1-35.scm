;; sicp 1.35

;; Golden ratio is one of the solutions to x^2 = x + 1,
;; hence, dividing by x, it satisfies x = 1 + 1/x,
;; thus golden ration is a fixed poing of x -> 1 + 1/x.

(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (let ((next (f guess)))
      (if (close-enough? guess next)
	  next
	  (try next))))
  (try first-guess))

(define golden-ratio (/ (+ (sqrt 5) 1) 2))

(display golden-ratio)
(newline)
(display (fixed-point (lambda (x) (+ (/ 1 x) 1)) 1.0))
