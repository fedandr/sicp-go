(define (n i) 1.0)

(define (d i)
  (if (= (mod i 3) 2)
      (* 2 (/ (+ i 1) 3))
      1))

(define (e-approx k)
  (+ 2.0 (cont-frac-i (lambda (i) 1.0) d k)))

(newline)
(display e)
(newline)
(display (e-approx 10))
(newline)
(display (e-approx 15))
(newline)
