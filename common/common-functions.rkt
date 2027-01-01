#lang racket

(provide dump)

(define dump
  (case-lambda
    [(x) (displayln x)]
    [(label x)
     (display label)
     (display ": ")
     (displayln x)]))