#lang racket

; ekzerco 2.29

(define (make-mobile left right)
  (list left right))
(define (make-branch length structure)
  (list length structure))

; a
(define (left-branch mobile)
  (car mobile))
(define (right-branch mobile)
  (car (cdr mobile)))
(define (branch-length branch)
  (car branch))
(define (branch-structure branch)
  (car (cdr branch)))

; b
(define (branch-weight branch)
  (let ([structure (branch-structure branch)])
    (if (pair? structure)
        (total-weight structure)
        structure)))
(define (total-weight mobile)
  (+ (branch-weight (left-branch mobile))
     (branch-weight (right-branch mobile))))

; c
(define (branch-torque branch)
  (* (branch-length branch)
     (branch-weight branch)))
(define (branch-balanced? branch)
  (let ([structure (branch-structure branch)])
    (if (pair? structure)
        (balanced? structure)
        #t)))
(define (balanced? mobile)
  (let ([left (left-branch mobile)]
        [right (right-branch mobile)])
    (and (= (branch-torque left) (branch-torque right))
         (branch-balanced? left)
         (branch-balanced? right))))

(module+ test
  (require rackunit)

  ; Testoj por b (pezo) kaj c (ekvilibro)
  (define m-simple-bal (make-mobile (make-branch 2 3) (make-branch 3 2)))
  (define m-simple-unbal (make-mobile (make-branch 1 1) (make-branch 1 3)))
  (define sub-bal (make-mobile (make-branch 1 2) (make-branch 1 2)))
  (define m-nested-bal (make-mobile (make-branch 2 sub-bal) (make-branch 4 2)))
  (define m-nested-unbal-sub (make-mobile (make-branch 2 m-simple-unbal) (make-branch 4 2)))
  (define m-nested-unbal-top (make-mobile (make-branch 3 sub-bal) (make-branch 4 2)))
  (define m-deep-bal (make-mobile (make-branch 3 m-nested-bal) (make-branch 2 9)))

  ; b: total-weight
  (check-equal? (total-weight m-simple-bal) 5)
  (check-equal? (total-weight m-simple-unbal) 4)
  (check-equal? (total-weight m-nested-bal) 6)
  (check-equal? (total-weight m-deep-bal) 15)

  ; c: balanced?
  (check-true (balanced? m-simple-bal))
  (check-false (balanced? m-simple-unbal))
  (check-true (balanced? m-nested-bal))
  ; Supra tordmomanto egalas, sed submobilo ne estas ekvilibra
  (check-false (balanced? m-nested-unbal-sub))
  ; Submobilo estas ekvilibra, sed supra tordmomanto ne egalas
  (check-false (balanced? m-nested-unbal-top))
  (check-true (balanced? m-deep-bal)))

