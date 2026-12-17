#lang racket

;; Ekzerco 1.9
(define (inc x) (+ x 1))
(define (dec x) (- x 1))

; Rekursia procezo
(define (plus-recursive a b)
  (if (= a 0)
      b
      (inc (plus-recursive (dec a) b))))
(plus-recursive 4 5)
;; a => 4, b => 5
;; (inc (plus-recursive (dec 4) 5))
;; (inc (inc (plus-recursive (dec 3) 5)))
;; (inc (inc (inc (plus-recursive (dec 2) 5))))
;; (inc (inc (inc (inc (plus-recursive (dec 1) 5)))))
;; (inc (inc (inc (inc (plus-recursive 0 5)))))
;; (inc (inc (inc (inc 5))))
;; (inc (inc (inc 6)))
;; (inc (inc 7))
;; (inc 8)
;; 9

; Iteracia procezo
(define (plus-iterative a b)
  (if (= a 0)
      b
      (plus-iterative (dec a) (inc b))))
(plus-iterative 4 5)
;; a => 4, b => 5
;; (plus-iterative (dec 4) (inc 5))
;; (plus-iterative 3 6)
;; (plus-iterative (dec 3) (inc 6))
;; (plus-iterative 2 7)
;; (plus-iterative (dec 2) (inc 7))
;; (plus-iterative 1 8)
;; (plus-iterative (dec 1) (inc 8))
;; (plus-iterative 0 9)
;; 9
