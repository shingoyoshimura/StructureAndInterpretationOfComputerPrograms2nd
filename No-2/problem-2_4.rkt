#lang racket

; ekzerco 2.4

; krei cons
(define (cons x y)
  (lambda (m) (m x y)))

(define (car z)
  (z (lambda (p q) p)))

(let [(x 1) (y 2)]
  (define z (cons x y))
  (displayln (car z)))
; (car (cons x y))
; (car (lambda (m) (m 1 2)))
; ((lambda (m) (m 1 2)) (lambda (p q) p))
; ((lambda (p q) p) 1 2)
; (lambda (1 2) 1)) => 1

(define (cdr z)
  (z (lambda (p q) q)))

(module+ test
    (require rackunit)
    
    (check-equal? (car (cons 1 2)) 1)
    (check-equal? (cdr (cons 1 2)) 2))