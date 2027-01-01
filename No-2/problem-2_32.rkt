#lang racket

; ekzerco 2.32

; Redonas ĉiujn subarojn (la potencaron) de la aro s.
;
; Kial ĝi funkcias:
; - Kiam s estas malplena aro, la sola subaro estas '() mem, do ĝi redonas (list '()).
; - Kiam s ne estas malplena, ĉiuj subaroj disiĝas en du grupojn:
;   1. Subaroj sen la unua elemento (car s) = rest ((subsets (cdr s)))
;   2. Subaroj kun la unua elemento (car s) = ĉiu elemento de rest kun (car s) aldonita per cons
; - Kunigi tiujn du grupojn per append donas ĉiujn subarojn de s sen manko kaj sen ripeto.
(define (subsets s)
  (if (null? s)
      (list '())
      (let ([rest (subsets (cdr s))])
        (append rest
                (map
                  (lambda (subset)
                    (cons (car s) subset))
                  rest)))))

(module+ test
  (require rackunit)

  ; Malplena aro
  (check-equal? (subsets '()) '(()))
  ; Unuopa elemento
  (check-equal? (subsets '(1)) '(() (1)))
  ; Pluraj elementoj
  (check-equal? (subsets '(1 2)) '(() (2) (1) (1 2)))
  (check-equal? (subsets '(1 2 3))
                '(() (3) (2) (2 3) (1) (1 3) (1 2) (1 2 3))))
