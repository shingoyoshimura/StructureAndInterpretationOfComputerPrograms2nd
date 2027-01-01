#lang racket

; Ekzerco 2.33

; komuna funkcio.
(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))

; n-ro 1
(define (map p sequence)
  (accumulate (lambda (x y) (cons (p x) y)) '() sequence))

; n-ro 2
(define (append seq1 seq2)
  (accumulate cons seq2 seq1))

; n-ro 3
(define (length sequence)
  (accumulate (lambda (x y) (+ 1 y)) 0 sequence))


; unuotesto
(module+ test
  (require rackunit)
  (check-equal? (map (lambda (x) (* x x)) '(1 2 3 4)) '(1 4 9 16))
  (check-equal? (map (lambda (x) (+ x 1)) '(1 2 3)) '(2 3 4))
  (check-equal? (map (lambda (x) (* x x)) '()) '())

  (check-equal? (append '(1 2 3) '(4 5)) '(1 2 3 4 5))
  (check-equal? (append '() '(4 5)) '(4 5))
  (check-equal? (append '(1 2 3) '()) '(1 2 3))
  (check-equal? (append '() '()) '())

  (check-equal? (length '(1 2 3 4)) 4)
  (check-equal? (length '(1)) 1)
  (check-equal? (length '()) 0)
  (check-equal? (length '(1 (2 3) 4)) 3))
