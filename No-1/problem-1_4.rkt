#lang racket

;; Ekzerco 1.4
(define (a-plus-abs-b a b)
  ((if (> b 0) + -) a b))

(a-plus-abs-b 2 3) 
; a => 2, b => 3,
; ((if (> 3 0) + -) 2 3) => (> 3 0) estas vera, do ni uzas +
; (+ 2 3) => 5
