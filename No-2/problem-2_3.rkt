#lang racket

(require racket/contract rackunit)
(require "problem-2_2.rkt")

; krei kvadraton per du punktoj (supra maldekstra kaj malsupra dekstra)
(define/contract (make-rectangle p1 p2)
  (->i ([p1 point?]
        [p2 (p1) (and/c point?
                        (lambda (p2)
                          (and (>= (x-point p2) (x-point p1))
                               (<= (y-point p2) (y-point p1)))))])
        [result (cons/c point? point?)])
  (cons p1 p2))
; eltiri la punkton de supra maldekstra angulo de kvadrato
(define (rectangle-top-left rect)
  (car rect))

; eltiri la punkton de malsupra dekstra angulo de kvadrato
(define (rectangle-bottom-right rect)
  (cdr rect))

; eltiri la punkton de supra dekstra angulo de kvadrato
(define (rectangle-top-right rect)
  (make-point (x-point (rectangle-bottom-right rect))
              (y-point (rectangle-top-left rect))))

; eltiri la punkton de malsupra maldekstra angulo de kvadrato
(define (rectangle-bottom-left rect)
  (make-point (x-point (rectangle-top-left rect))
              (y-point (rectangle-bottom-right rect))))

; kalkuli la perimetron de kvadrato
(define (calc-perimeter rect)
  (* 2 (+ (- (x-point (rectangle-top-right rect))
        (x-point (rectangle-top-left rect)))
     (- (y-point (rectangle-top-left rect))
        (y-point (rectangle-bottom-left rect))))))

; kalkuli la areon de kvadrato
(define (calc-area rect)
  (* (- (x-point (rectangle-top-right rect))
        (x-point (rectangle-top-left rect)))
     (- (y-point (rectangle-top-left rect))
        (y-point (rectangle-bottom-left rect)))))

(module+ test
  (require rackunit)

  (define p1 (make-point 1 4))
  (define p2 (make-point 5 1))
  (define rect (make-rectangle p1 p2))

  (check-equal? (rectangle-top-left rect) p1)
  (check-equal? (rectangle-bottom-right rect) p2)
  (check-equal? (rectangle-top-right rect) (make-point 5 4))
  (check-equal? (rectangle-bottom-left rect) (make-point 1 1))

  (check-equal? (calc-perimeter rect) 14)
  (check-equal? (calc-area rect) 12)
  
  (check-exn exn:fail:contract?
    (lambda () 
        (make-rectangle p2 p1))
    "Invalid rectangle: bottom-right point must be below and to the right of top-left point."))