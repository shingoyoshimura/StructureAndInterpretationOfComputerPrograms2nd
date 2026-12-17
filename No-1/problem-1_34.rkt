#lang racket

(define (f g)
    (g 2))

(f f)

;; Rezulto de rulo (elirkodo 1 / eraro):
;;   application: not a procedure;
;;    expected a procedure that can be applied to arguments
;;     given: 2
;;     context...:
;;      body of "/work/No-1/problem-1_34.rkt"
;;
;; Disvolvo de taksado kaj kaŭzo:
;;   (f f)
;;   => (f 2)   ; la parametro g ricevas f
;;   => (2 2)   ; la parametro g ricevas 2
;;   Ĉar 2 ne estas proceduro (procedure), oni ne povas apliki ĝin, kaj okazas eraro.