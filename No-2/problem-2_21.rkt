#lang racket

; ekzerco 2.21
(define nil '())

; plenigenda ekzerco

; la unua esprimo de la ekzerco
; (define (square-list items)
;    (if (null? items)
;       nil
;       (cons <??> <??>)))
(define (square-list items)
  (if (null? items)
      nil
      (cons (sqr (car items)) (square-list (cdr items)))))

; la dua esprimo de la ekzerco
; (define (square-list items)
;   (map <??> <??>))
(define (square-list items)
  (map sqr items))