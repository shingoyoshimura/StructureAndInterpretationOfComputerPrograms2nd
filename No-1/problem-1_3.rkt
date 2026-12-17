#lang racket

;; Ekzerco 1.3
(define (kvadrati x) (* x x))
(define (sumigi-kvadratojn x y) (+ (kvadrati x) (kvadrati y)))
(define (kalkuli-1_3 x y z)
    (cond [(and (> x z) (> y z)) (sumigi-kvadratojn x y)]
          [(and (> x y) (> z y)) (sumigi-kvadratojn x z)]
          [else (sumigi-kvadratojn y z)]))

(kalkuli-1_3 1 2 3)  ; => 13
(kalkuli-1_3 6 5 4)  ; => 61
(kalkuli-1_3 2 2 2)  ; => 8

(define (kalkuli-1_3-alternativa x y z)
    (cond [(= x (min x y z)) (sumigi-kvadratojn y z)]
          [(= y (min x y z)) (sumigi-kvadratojn x z)]
          [else (sumigi-kvadratojn x y)]))

(kalkuli-1_3-alternativa 1 2 3)  ; => 13
(kalkuli-1_3-alternativa 6 5 4)  ; => 61
(kalkuli-1_3-alternativa 2 2 2)  ; => 8
