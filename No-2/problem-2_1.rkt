#lang racket

(provide make-rat)

;; Ekzerco 2.1
;; 有理数を表現するペアを作るための関数を定義する
;; ただし、有理数が正なら分子・分母ともに正の整数、負なら分子が負の整数、分母が正の整数であるとする
(define (make-rat n d)
    (let [(g (gcd n d))
          (flg (if (or (and (< n 0) (< d 0)) (and (> n 0) (> d 0))) 
                    1
                    -1))]
        (cons (* flg (abs (/ n g))) (abs (/ d g)))))

(module+ test
  (require rackunit)

  (test-case "make-rat: 正の有理数"
    (check-equal? (make-rat 2 4) (cons 1 2))
    (check-equal? (make-rat 3 9) (cons 1 3))
    (check-equal? (make-rat 5 10) (cons 1 2)))

  (test-case "make-rat: 負の有理数"
    (check-equal? (make-rat -2 4) (cons -1 2))
    (check-equal? (make-rat -3 -9) (cons 1 3))
    (check-equal? (make-rat -5 -10) (cons 1 2)))

  (test-case "make-rat: 分母が負の場合"
    (check-equal? (make-rat 2 -4) (cons -1 2))
    (check-equal? (make-rat -3 -9) (cons 1 3))
    (check-equal? (make-rat -5 -10) (cons 1 2))))