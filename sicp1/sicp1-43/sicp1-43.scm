;; sicp 1.43

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (if (= n 1)
      f
      (compose f (repeated f (- n 1)))))
      
(define (inc x)
  (+ 1 x))
(display ((repeated inc 10) 5))
(newline)

(define (square x)
  (* x x))
(display ((repeated square 2) 5))
(newline)
