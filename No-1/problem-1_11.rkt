#lang racket

;; Ekzerco 1.11
; n < 3 => n
; n >= 3 => f(n-1) + 2*f(n-2) + 3*f(n-3)
;
; rekursia procezo
(define (kalkuli-rekursie-1_11 n)
  (cond [(< n 3) n]
        [else (+ (kalkuli-rekursie-1_11 (- n 1))
                 (* 2 (kalkuli-rekursie-1_11 (- n 2)))
                 (* 3 (kalkuli-rekursie-1_11 (- n 3))))]))
(kalkuli-rekursie-1_11 5)

; iteracia procezo
(define (kalkuli-iteracie-1_11 n)
  (define (f-iter a b c count)
    (cond ((< n 3) n)
          ((<= count 0) a)
          (else (f-iter (+ a (* 2 b) (* 3 c))
                        a
                        b
                        (- count 1)))))
  (f-iter 2 1 0 (- n 2)))
(kalkuli-iteracie-1_11 5)
