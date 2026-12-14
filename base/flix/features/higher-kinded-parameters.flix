trait MyFunctor[f: Type -> Type] {
    pub def fmap(g: a -> b \ ef, box: f[a]): f[b] \ ef
}

instance MyFunctor[Option] {
    pub def fmap(g: a -> b \ ef, box: Option[a]): Option[b] \ ef =
        match box {
            case None    => None
            case Some(v) => Some(g(v))
        }
}

def main(): Unit \ IO =
    println(MyFunctor.fmap(x -> x + 1, Some(4)))
