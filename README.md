<p align="center"><b>МОНУ НТУУ КПІ ім. Ігоря Сікорського ФПМ СПіСКС</b></p>
<p align="center">
<b>Звіт з Розрахунково Графічної Роботи</b><br/>
дисципліни "Вступ до функціонального програмування"
</p>
<p align="right"><b>Студент</b>: Чередник Костянтин Анатолійович КВ-21</p>
<p align="right"><b>Рік</b>: 2025</p>  

## Завдання на розрахунково-графічну роботу
1. Реалізувати програму для обчислення функції згідно варіанту мовою Common Lisp.  
2. Виконати тестування реалізованої програми.  
3. Порівняти результати роботи програми мовою Common Lisp с розрахунками іншими засобами.  

## Варіант 19
<p align="center">
<img src="variant.png">
</p>

## Реалізація програми мовою Common Lisp
```Lisp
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

```
## Реалізація програми мовою C++
Створенна для перевірки значень, створює файл `results.txt` і використовується як вірні значення.
```cpp
#include <iostream>
#include <cmath>
#include <iomanip>
#include <fstream>   
using namespace std;

int main() {
    const int N = 20;
    double F[N + 1];

    F[1] = 1.0;
    F[11] = 1.0;

    for (int i = 2; i <= 10; i++) {
        F[i] = F[i - 1] * log(i);
    }

    for (int i = 12; i <= 20; i++) {
        F[i] = F[i - 1] * sqrt(i);
    }

    cout << fixed << setprecision(5);
    for (int i = 1; i <= 20; i++) {
        cout << "F[" << i << "] = " << F[i] << endl;
    }

    ofstream fout("results.txt");
    if (!fout) {
        cerr << "Error opening file for writing!" << endl;
        return 1;
    }

    fout << fixed << setprecision(10);
    for (int i = 1; i <= 20; i++) {
        fout << F[i] << "\n"; 
    }
    fout.close();

    cout << "Values F1..F20 saved to results.txt" << endl;

    return 0;
}

```

## Реалізація тестових утиліт і тестових наборів
```lisp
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
```

## Результати тестування програми.
### 1. Результат виконання основного завдання
```lisp
CL-USER> (main)

Computed F1..F20:
F 1 = 1.00000
F 2 = 0.69315
F 3 = 0.76150
F 4 = 1.05566
F 5 = 1.69902
F 6 = 3.04424
F 7 = 5.92382
F 8 = 12.31824
F 9 = 27.06595
F10 = 62.32165
F11 = 1.00000
F12 = 3.46410
F13 = 12.49000
F14 = 46.73329
F15 = 180.99724
F16 = 723.98895
F17 = 2985.08291
F18 = 12664.63422
F19 = 55203.86073
F20 = 246879.17045
NIL
```

### 2. Автоматичні тести
```lisp
CL-USER> (run-test)
F 1: PASS
F 2: PASS
F 3: PASS
F 4: PASS
F 5: PASS
F 6: PASS
F 7: PASS
F 8: PASS
F 9: PASS
F10: PASS
F11: PASS
F12: PASS
F13: PASS
F14: PASS
F15: PASS
F16: PASS
F17: PASS
F18: PASS
F19: PASS
F20: PASS 
NIL
```
