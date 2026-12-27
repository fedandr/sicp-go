;; sicp 1.44

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (if (= n 1)
      f
      (compose f (repeated f (- n 1)))))

(define (smooth f)
  (let ((dx 0.00001))
    (lambda (x) (/ (+ (f (- x dx)) (f x) (f (+ x dx))) 3.0))))

(define (n-smooth f n)
  ((repeated smooth n) f))

(display ((n-smooth (lambda (x) (* x x)) 1) 3))
(newline)
