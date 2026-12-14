// Compiled with `"jsx": {"version": 4}` enabled in `rescript.json`.
module UserBadge = {
  @react.component
  let make = (~name: string, ~active: bool) => {
    let className = active ? "badge" : "badge inactive"
    <div className>
      <span> {React.string(name)} </span>
    </div>
  }
}

let element = <UserBadge name="Ada" active={true} />
Console.log(element)
