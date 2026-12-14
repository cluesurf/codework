/* Built-in JSX syntax in Reason compiled with reason-react / server-reason-react. */
module UserBadge = {
  [@react.component]
  let make = (~name: string, ~active: bool) => {
    let className = active ? "badge" : "badge inactive";
    <div className> <span> {React.string(name)} </span> </div>;
  };
};

let element = <UserBadge name="Ada" active=true />;
let markup = ReactDOM.renderToStaticMarkup(element);
