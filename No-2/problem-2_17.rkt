#lang racket

; ekzerco 2.17
;
; redoni liston konsistantan nur lasta elemento de la listo
(define (last-pair lst)
    (if (null? (cdr lst))
        lst
        (last-pair (cdr lst))))

(module+ test
    (require rackunit)
    
    (check-equal? (last-pair (list 1 4 9 16 25)) (list 25)))