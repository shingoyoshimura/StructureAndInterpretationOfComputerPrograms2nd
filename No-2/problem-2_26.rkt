#lang racket

; ekzerco 2.26

(define x (list 1 2 3))
(define y (list 4 5 6))

(module+ test
  (require rackunit)

  (check-equal? (append x y) '(1 2 3 4 5 6))
  (check-equal? (cons x y) '((1 2 3) . (4 5 6)))
  (check-equal? (list x y) '((1 2 3) (4 5 6))))
