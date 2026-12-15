#lang racket

;; Ekzerco 1.1
10  ; => 10

(+ 5 3 4)  ; => 12

(- 9 1)  ; => 8

(/ 6 2)  ; => 3

(+ (* 2 4) (- 4 6))  ; => 6

(define a 3)

(define b (+ a 1))

(+ a b (* a b))  ; => 19

(= a b)  ; => #f

(if (and (> b a) (< b (* a b)))
    b
    a)  ; => 4

(cond 
  [(= a 4) 6]
  [(= b 4) (+ 6 7 a)]
  [else 25])  ; => 16

(+ 2 (if (> b a) b a))  ; => 6

(* (cond 
     [(> a b) a]
     [(< a b) b]
     [else -1])
   (+ a 1))  ; => 16

;; Ekzerco 1.2
(/ (+ 5 4 (- 2 (- 3 (+ 6 (/ 4 2))))) 
    (* 3 (- 6 2) (- 2 7)))  ; => -4/15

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

;; Ekzerco 1.4
(define (a-plus-abs-b a b)
  ((if (> b 0) + -) a b))

(a-plus-abs-b 2 3) 
; a => 2, b => 3,
; ((if (> 3 0) + -) 2 3) => (> 3 0) estas vera, do ni uzas +
; (+ 2 3) => 5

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

;; Ekzerco 1.11
; n < 3 => n
; n >= 3 => f(n-1) + 2*f(n-2) + 3*f(n-3)
;
; rekursia procezo
(define (kalkuli-rekursie-1_11 n)
  (cond [(< n 3) n]
        [else (+ (kalkuli-rekursie-1_11 (- n 1))
                 (* 2 (kalkuli-rekursie-1_11 (- n 2)))
                 (* 3 (kalkuli-rekursie-1_11 (- n 3))))]))
(kalkuli-rekursie-1_11 5)

; iteracia procezo
(define (kalkuli-iteracie-1_11 n)
  (define (f-iter a b c count)
    (cond ((< n 3) n)
          ((<= count 0) a)
          (else (f-iter (+ a (* 2 b) (* 3 c))
                        a
                        b
                        (- count 1)))))
  (f-iter 2 1 0 (- n 2)))
(kalkuli-iteracie-1_11 5)

;; Ekzerco 1.12
(define (kalkuli-1_12 n)
  (when (<= n 0)
    (error "n devas esti pli granda ol 0"))
  (define (paskalo linio kolumno)
    (cond [(= kolumno 1) 1]
          [(= kolumno linio) 1]
          [else (+ (paskalo (- linio 1) (- kolumno 1))
                   (paskalo (- linio 1) kolumno))]))
  (map paskalo (make-list n n) (range 1 (+ n 1))))
(map kalkuli-1_12 (range 1 6))  ; => '((1) (1 1) (1 2 1) (1 3 3 1) (1 4 6 4 1))
(kalkuli-1_12 0)