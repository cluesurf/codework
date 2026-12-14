component UserBadge {
  property name : String = "Ada"
  property active : Bool = true

  fun render : Html {
    <div class="badge" data-active={Bool.toString(active)}>
      <span>name</span>
    </div>
  }
}
