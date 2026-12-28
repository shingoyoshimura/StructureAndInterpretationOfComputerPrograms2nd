#lang racket

; ekzerco 2.23
;
; krei funkcion, kiu realigas "for-each"-buklon.

(define (for-each f items)
  (unless (null? items)
    (f (car items))
    (for-each f (cdr items))))

(module+ test
  (require rackunit)

  ; Kontroli la ordon de flankefikoj kaj la redonvaloron
  (define acc '())
  (define result
    (for-each (lambda (x) (set! acc (cons x acc)))
              (list 57 321 88)))
  (check-equal? (reverse acc) '(57 321 88))
  (check-equal? result (void))

  ; Malplena listo
  (check-equal? (for-each (lambda (x) (error "should not run")) '()) (void)))
