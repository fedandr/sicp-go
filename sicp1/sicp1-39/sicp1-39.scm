;; sicp 1.39
;; Lambert approximation of the tangent function

(define (tan-cf x k)
  (define (n i)
    (if (= i 1) x (* -1 x x)))
  (define (d i) (- (* 2 i) 1))
  (define (iter i v)
    (if (= i 0) v
	(iter (- i 1) (/ (n i) (+ (d i) v)))))
  (iter k 0.0))

(define pi (acos -1))

(do ((x (- (/ pi 8)) (+ x (/ pi 16))))
    ((> x (/ pi 8)) (newline))
  (newline)
  (display (tan x))
  (newline)
  (display (tan-cf x 5))
  (newline)
  (display (tan-cf x 10))
  (newline))
