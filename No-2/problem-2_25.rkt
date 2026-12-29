#lang racket

; ekzerco 2.25

; Eltiri elementon "7" el listo uzante "car" kaj "cdr".
;
; n-ro 1
; (1 3 (5 7) 9) => 7
(define lst1 '(1 3 (5 7) 9))
(car (cdr (car (cdr (cdr lst1)))))

; n-ro 2
; ((7)) => 7
(define lst2 '((7)))
(car (car lst2))

; n-ro 3
; (1 (2 (3 (4 (5 (6 7)))))) => 7
(define lst3 '(1 (2 (3 (4 (5 (6 7)))))))
(car (cdr (car (cdr (car (cdr (car (cdr (car (cdr (car (cdr lst3))))))))))))
