#lang racket

; ekzerco 2.27
;
; krei funkcion por inversigi elementojn de arbo.
;
; 1. ツリーの最上位階層で逆順の処理をする
; 2. その際、要素がペアだったら反復処理でそのペアの中身を逆順にする

(define (deep-reverse items)
  (define (itr acc lst)
    (cond [(null? lst) acc]
          [(pair? (car lst))
           (itr (cons (deep-reverse (car lst)) acc) (cdr lst))]
          [else
           (itr (cons (car lst) acc) (cdr lst))]))
  (itr '() items))

(module+ test
  (require rackunit)

  (check-equal? (deep-reverse '((1 2) (3 4))) '((4 3) (2 1)))
  (check-equal? (deep-reverse '(1 (2 (3 4) 5) 6)) '(6 (5 (4 3) 2) 1))
  (check-equal? (deep-reverse '(1 2 3 4)) '(4 3 2 1))
  (check-equal? (deep-reverse '()) '())
  (check-equal? (deep-reverse '(() (1 2))) '((2 1) ()))
  (check-equal? (deep-reverse '((1))) '((1))))
