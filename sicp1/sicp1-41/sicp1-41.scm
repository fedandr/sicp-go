;; sicp 1.41

(define (inc x)
  (+ 1 x))

(define (double f)
  (lambda (x) (f (f x))))

(newline)
(display (((double (double double)) inc) 5))
; displays 21 = 5 + 16


; (double double)  == (lambda (x) (double (double x)))

; (double (double double))
; == (lambda (x) (double (double (double (double x)))))

; ((double (double double)) inc) == (double (double (double (double inc))))
; == (double (double (double (inc (inc)))))
; == (double (double (inc (inc (inc (inc))))))
; == (double (inc (inc (inc (inc (inc (inc (inc (inc)))))))))
; == (lambda (x) (+ 16 x))
