#lang racket

; Ekzerco 2.54

(define (equal? a b)
  (cond [(and (pair? a) (pair? b))
         (and (equal? (car a) (car b))
              (equal? (cdr a) (cdr b)))]
        [(and (not (pair? a)) (not (pair? b)))
         (eq? a b)]
        [else #f]))

(module+ test
  (require rackunit)

  ; Simboloj kaj malplenaj listoj
  (check-true (equal? 'a 'a))
  (check-false (equal? 'a 'b))
  (check-true (equal? '() '()))

  ; Ekzemploj el SICP 2.54
  (check-true (equal? '(this is a list) '(this is a list)))
  (check-false (equal? '(this is a list) '(this (is a) list)))

  ; Nestitaj listoj kaj malsamaj longoj
  (check-true (equal? '(1 (2 (3 4)) 5) '(1 (2 (3 4)) 5)))
  (check-false (equal? '(() 1) '(() 2)))
  (check-false (equal? '(1 2) '(1 2 3)))
  (check-false (equal? 'a '(a))))

