#lang racket

; ekzerco 2.23
;
; krei funkcion, kiu realigas "for-each"-buklon.

(define (for-each f items)
  (cond [(null? items) (void)]
        [else
         (f (car items))
         (for-each f (cdr items))]))

(for-each (lambda (x) (newline) (display x))
          (list 57 321 88))