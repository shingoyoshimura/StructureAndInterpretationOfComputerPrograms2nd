#lang racket

; ekzerco 2.28
;
; Redoni liston de ĉiuj folioj de arbo en ordo de maldekstro al dekstro.
;
; Trarigardi la arbon de dekstro al maldekstro kaj akumuli foliojn per cons.

(define (fringe tree)
  (define (itr node acc)
    (cond [(null? node) acc]
          [(not (pair? node)) (cons node acc)]
          [else (itr (car node) (itr (cdr node) acc))]))
  (itr tree '()))

(module+ test
  (require rackunit)

  (define x (list (list 1 2) (list 3 4)))

  (check-equal? (fringe x) '(1 2 3 4))
  (check-equal? (fringe (list x x)) '(1 2 3 4 1 2 3 4))
  (check-equal? (fringe '(1 (2 (3 4) 5) 6)) '(1 2 3 4 5 6))
  (check-equal? (fringe '(1 2 3 4)) '(1 2 3 4))
  (check-equal? (fringe '(1)) '(1))
  (check-equal? (fringe '()) '())
  (check-equal? (fringe '(() (1 2))) '(1 2))
  (check-equal? (fringe '(1 () 2)) '(1 2))
  (check-equal? (fringe 1) '(1)))

