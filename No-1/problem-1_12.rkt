#lang racket

;; Ekzerco 1.12
;; Kalkulas la n-an linion de la triangulo de Paskalo kiel liston (ekde 1)
(define (kalkuli-1_12 n)
  ; Eraro se n estas 0 aŭ malpli (lininumero devas esti pozitiva)
  (when (<= n 0)
    (error "n devas esti pli granda ol 0"))
  ; Rekursia helpfunkcio, kiu kalkulas la valoron ĉe (linio, kolumno)
  (define (paskalo linio kolumno)
    (cond [(= kolumno 1) 1]      ; Maldekstra rando estas ĉiam 1
          [(= kolumno linio) 1]  ; Dekstra rando estas ĉiam 1
          [else (+ (paskalo (- linio 1) (- kolumno 1))  ; Sumo de la supra maldekstra
                   (paskalo (- linio 1) kolumno))]))     ; kaj rekte supra elementoj
  ; Kombinas n-fojan liston de n (linioj) kun 1..n (kolumnoj) per map
  ; por kalkuli ĉiujn elementojn de la n-a linio
  (map paskalo (make-list n n) (range 1 (+ n 1))))

;; Unuopaj testoj por Ekzerco 1.12
(module+ test
  (require rackunit)

  (test-case "Normalaj kazoj: linioj 1..6 kaj 10"
    (check-equal? (kalkuli-1_12 1) '(1))
    (check-equal? (kalkuli-1_12 2) '(1 1))
    (check-equal? (kalkuli-1_12 3) '(1 2 1))
    (check-equal? (kalkuli-1_12 4) '(1 3 3 1))
    (check-equal? (kalkuli-1_12 5) '(1 4 6 4 1))
    (check-equal? (kalkuli-1_12 6) '(1 5 10 10 5 1))
    (check-equal? (kalkuli-1_12 10) '(1 9 36 84 126 126 84 36 9 1)))

  (test-case "Ecoj de la triangulo de Paskalo por n = 1..10"
    (for ([n (in-range 1 11)])
      (define linio (kalkuli-1_12 n))
      (check-equal? (length linio) n)
      (check-equal? (first linio) 1)
      (check-equal? (last linio) 1)
      (check-equal? linio (reverse linio))
      (check-equal? (apply + linio) (expt 2 (- n 1)))))

  (test-case "Eraraj kazoj: n <= 0"
    (check-exn
     #rx"n devas esti pli granda ol 0"
     (lambda () (kalkuli-1_12 0)))
    (check-exn
     #rx"n devas esti pli granda ol 0"
     (lambda () (kalkuli-1_12 -1)))
    (check-exn
     #rx"n devas esti pli granda ol 0"
     (lambda () (kalkuli-1_12 -10)))))
