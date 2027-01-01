#lang racket

(require "../common/common-functions.rkt")

; ekzerco 2.31

; Kvadratigi ĉiujn foliojn de arbo per rekta rikuro (sen map).
(define (square-tree-1 tree)
  (cond [(null? tree) '()]
        [(not (pair? tree)) (sqr tree)]
        [else (cons (square-tree-1 (car tree))
                    (square-tree-1 (cdr tree)))]))

; Kvadratigi ĉiujn foliojn de arbo uzante map kaj rikuron.
(define (square-tree-2 tree)
  (map (lambda (sub-tree)
         (if (pair? sub-tree)
             (square-tree-2 sub-tree)
             (sqr sub-tree)))
       tree))
(define (tree-map fn tree)
  (map (lambda (sub-tree)
         (if (pair? sub-tree)
             (tree-map fn sub-tree)
             (fn sub-tree)))
       tree))
(define (square-tree-3 tree)
  (tree-map sqr tree))

(module+ test
  (require rackunit)

  (check-equal?
    (square-tree-1 '(1 (2 (3 4) 5) (6 7)))
    '(1 (4 (9 16) 25) (36 49)))
  (check-equal?
    (square-tree-2 '(1 (2 (3 4) 5) (6 7)))
    '(1 (4 (9 16) 25) (36 49)))
  (check-equal?
    (square-tree-3 '(1 (2 (3 4) 5) (6 7)))
    '(1 (4 (9 16) 25) (36 49)))

  ; Malplena listo
  (check-equal? (square-tree-1 '()) '())
  (check-equal? (square-tree-2 '()) '())
  (check-equal? (square-tree-3 '()) '())

  ; Negativaj nombroj kaj nulo
  (check-equal? (square-tree-1 '(-3 (0 2) -1)) '(9 (0 4) 1))
  (check-equal? (square-tree-2 '(-3 (0 2) -1)) '(9 (0 4) 1))
  (check-equal? (square-tree-3 '(-3 (0 2) -1)) '(9 (0 4) 1))

  ; Malplena subarbo kaj unuopa nombro (nur por square-tree-1)
  (check-equal? (square-tree-1 '(1 () (2 3))) '(1 () (4 9)))
  (check-equal? (square-tree-1 3) 9))
