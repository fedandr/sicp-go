;; sicp 1.37
;; continued fractions

(define golden-ratio (/ (+ (sqrt 5) 1) 2))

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
  

(newline)
(display (/ 1 golden-ratio))
(newline)
(display (cont-frac-i (lambda (i) 1.0) (lambda (i) 1.0) 12))
(newline)
(display (cont-frac-r (lambda (i) 1.0) (lambda (i) 1.0) 12))
(newline)
