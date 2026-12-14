component SaveButton {
  style saveButton {
    button { color: red; }
    .primary { color: blue; }
    #save { color: green; }
  }

  fun render : Html {
    <div::saveButton>
      <button id="save" class="primary">"Save"</button>
    </div>
  }
}
