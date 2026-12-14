theory Code
  imports Main
begin

fun is_sorted :: "nat list \<Rightarrow> bool" where
  "is_sorted [] = True"
| "is_sorted [_] = True"
| "is_sorted (x # y # rest) = (x \<le> y \<and> is_sorted (y # rest))"

fun insert_sorted :: "nat \<Rightarrow> nat list \<Rightarrow> nat list" where
  "insert_sorted x [] = [x]"
| "insert_sorted x (head # tail) =
    (if x \<le> head then x # head # tail else head # insert_sorted x tail)"

theorem insert_preserves_sorted:
  fixes x :: nat and xs :: "nat list"
  assumes "is_sorted xs"
  shows "is_sorted (insert_sorted x xs)"
using assms
proof (induction xs rule: is_sorted.induct)
  case 1
  show ?case by simp
next
  case (2 y)
  show ?case
  proof (cases "x \<le> y")
    case True
    thus ?thesis by simp
  next
    case False
    hence "y \<le> x" by simp
    thus ?thesis using False by simp
  qed
next
  case (3 a b rest)
  from "3.prems" have hab: "a \<le> b" and hrest: "is_sorted (b # rest)" by auto
  from "3.IH"[OF hrest] have ih: "is_sorted (insert_sorted x (b # rest))" .
  show ?case
  proof (cases "x \<le> a")
    case True
    thus ?thesis using hab hrest by simp
  next
    case False
    hence hax: "a \<le> x" by simp
    show ?thesis
    proof (cases "x \<le> b")
      case True
      thus ?thesis using False hax ih by simp
    next
      case False_xb: False
      thus ?thesis using False hab ih by simp
    qed
  qed
qed

theorem insert_membership:
  fixes x :: nat and xs :: "nat list"
  shows "set (insert_sorted x xs) = insert x (set xs)"
proof (induction xs)
  case Nil
  show ?case by simp
next
  case (Cons head tail)
  show ?case
  proof (cases "x \<le> head")
    case True
    thus ?thesis by simp
  next
    case False
    have "set (insert_sorted x (head # tail)) = insert head (set (insert_sorted x tail))"
      using False by simp
    also have "... = insert head (insert x (set tail))"
      using Cons.IH by simp
    also have "... = insert x (set (head # tail))"
      by auto
    finally show ?thesis .
  qed
qed

end
