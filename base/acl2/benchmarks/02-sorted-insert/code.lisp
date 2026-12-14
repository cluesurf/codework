(in-package "ACL2")

(defun nat-list-p (xs)
  (if (atom xs)
      (null xs)
      (and (natp (car xs))
           (nat-list-p (cdr xs)))))

(defun sorted-p (xs)
  (cond ((atom xs) t)
        ((atom (cdr xs)) t)
        (t (and (<= (car xs) (cadr xs))
                (sorted-p (cdr xs))))))

(defun insert-sorted (x xs)
  (cond ((atom xs) (list x))
        ((<= x (car xs)) (cons x xs))
        (t (cons (car xs) (insert-sorted x (cdr xs))))))

(defun member-p (x xs)
  (cond ((atom xs) nil)
        ((equal x (car xs)) t)
        (t (member-p x (cdr xs)))))

(defthm insert-preserves-sorted
  (implies (and (natp x)
                (nat-list-p xs)
                (sorted-p xs))
           (sorted-p (insert-sorted x xs))))

(defthm insert-membership
  (equal (member-p y (insert-sorted x xs))
         (or (equal y x)
             (member-p y xs))))
