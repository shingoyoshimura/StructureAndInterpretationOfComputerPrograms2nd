#lang racket

(provide make-point point? x-point y-point
         make-segment segment-start segment-end
         print-point midpoint-segment)

; Krei punkton
(define (make-point x y)
  (cons x y))

; Kontroli ĉu objekto estas punkto
(define (point? p)
  (and (pair? p)
       (number? (car p))
       (number? (cdr p))))

; Eltiri la x-koordinaton de punkto
(define (x-point pt)
  (car pt))

; Eltiri la y-koordinaton de punkto
(define (y-point pt)
  (cdr pt))

; Krei linion
(define (make-segment p1 p2)
  (cons p1 p2))

; Eltiri la punkton de komenco de la linio
(define (segment-start seg)
  (car seg))

; Eltiri la punkton de fino de la linio
(define (segment-end seg)
  (cdr seg))

(module+ test
  (require rackunit)

  (define p1 (make-point 1 2))
  (define p2 (make-point 3 4))
  (define seg (make-segment p1 p2))

  (check-equal? (x-point p1) 1)
  (check-equal? (y-point p1) 2)
  (check-equal? (x-point p2) 3)
  (check-equal? (y-point p2) 4)

  (check-equal? (segment-start seg) p1)
  (check-equal? (segment-end seg) p2))

; Montori la punkton
(define (print-point p)
  (newline)
  (display "(")
  (display (x-point p))
  (display ", ")
  (display (y-point p))
  (display ")"))

; Kalkuli la mezpunkton de linio
(define (midpoint-segment seg)
  (define p1 (segment-start seg))
  (define p2 (segment-end seg))
  (make-point (/ (+ (x-point p1) (x-point p2)) 2)
              (/ (+ (y-point p1) (y-point p2)) 2)))

(module+ test
  (require rackunit)

  (define p3 (make-point 1 2))
  (define p4 (make-point 3 4))
  (define seg1 (make-segment p3 p4))
  (define mid (midpoint-segment seg1))

  (check-equal? (x-point mid) 2)
  (check-equal? (y-point mid) 3)
  
  (print-point p3) ; Montros la punkton p3
  (print-point p4) ; Montros la punkton p4
  (print-point mid)) ; Montros la mezpunkton