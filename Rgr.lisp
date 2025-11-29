(defun F (i)
  "Recursive calculation of F1..F20 using long-float."
  (cond
    ((= i 1) 1.0d0)
    ((= i 11) 1.0d0)
    ((and (>= i 2) (<= i 10))
     (* (F (1- i)) (log (coerce i 'long-float))))
    ((and (>= i 12) (<= i 20))
     (* (F (1- i)) (sqrt (coerce i 'long-float))))
    (t (error "Invalid i: ~A" i))))

(defun compute-f-list-rec (i)
  "Recursively compute list F1..F20."
  (if (> i 20)
      nil
      (cons (F i) (compute-f-list-rec (1+ i)))))

(defun print-f-list-rec (lst &optional (i 1))
  "Recursively print list of F values."
  (when lst
    (format t "F~2D = ~,5F~%" i (car lst))
    (print-f-list-rec (cdr lst) (1+ i))))

(defun main ()
  "Compute and print F1..F20 recursively."
  (let ((computed (compute-f-list-rec 1)))
    (format t "~%Computed F1..F20:~%")
    (print-f-list-rec computed)))

(defun round5 (x)
  "Round x to 5 decimal digits."
  (* 1.0d0 (floor (+ (* x 1e5) 0.5) 1e5)))

(defun simple-test-rec (computed in &optional (i 1))
  "Recursively compare computed list with file stream 'in', 5-digit precision."
  (when computed
    (let ((line (read-line in nil)))
      (when line
        (let ((c (round5 (car computed)))
              (e (round5 (read-from-string line))))
          (format t "F~2D: ~A~%"
                  i
                  (if (= c e) "PASS" "FAIL"))
          (simple-test-rec (cdr computed) in (1+ i)))))))

(defun run-test ()
  "Compute F1..F20 and compare with results.txt recursively."
  (let ((computed (compute-f-list-rec 1)))
    (with-open-file (in "results.txt")
      (simple-test-rec computed in))))
