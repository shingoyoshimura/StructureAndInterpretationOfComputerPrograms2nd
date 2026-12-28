#lang racket

; ekzerco 1.28
; Ricevi liston kiel argumenton kaj redoni liston kun la samaj elementoj en inversa ordo.
(define (reverse lst)
    (define (itr acc ilst)
        (if (null? ilst)
            acc
            (itr (cons (car ilst) acc) (cdr ilst))))
    (itr '() lst))

(module+ test
    (require rackunit)

    (check-equal? (reverse (list 1 4 9 16 25)) (list 25 16 9 4 1)))