#lang racket

; ekzerco 2.20
;
; Preni unu aŭ pli da entjeroj kiel argumentojn kaj redoni liston de la argumentoj kun la sama pareco kiel la unua elemento.

(define (same-parity x . y)
  (define check? (if (even? x) even? odd?))
  (define (itr acc lst)
    (cond [(null? lst) (reverse acc)]
          [(check? (car lst)) (itr (cons (car lst) acc) (cdr lst))]
          [else (itr acc (cdr lst))]))
  (itr (list x) y))

(module+ test
  (require rackunit)

  (check-equal? (same-parity 1 2 3 4 5 6 7) '(1 3 5 7))
  (check-equal? (same-parity 2 3 4 5 6 7) '(2 4 6))
  (check-equal? (same-parity 1) '(1))
  (check-equal? (same-parity 1 2 4 6) '(1))
  (check-equal? (same-parity 0 -2 -1 2 3) '(0 -2 2))
  (check-equal? (same-parity -1 -2 -3 4) '(-1 -3)))
