;; sicp 1.38
;; Euler approximation of e-2 by continued fractions

(define e (exp 1))

;; generates iterative process
(define (cont-frac-i n d k)
  (define (term i val)
    (/ (n i) (+ (d i) val)))
  (define (cf i val)
    (if (= i 0) val
	(cf (- i 1) (term i val))))
  (cf k 0))

;; generates recursive process
(define (cont-frac-r n d k)
  (define (cf i)
    (if (= i k)
	(/ (n i) (d i))
	(/ (n i) (+ (d i) (cf (+ i 1))))))
  (cf 1))
  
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
