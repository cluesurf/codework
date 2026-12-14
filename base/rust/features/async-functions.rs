async fn resolve_name(name: &str) -> String {
    name.to_string()
}

async fn fetch_greeting(name: &str) -> String {
    let resolved = resolve_name(name).await;
    format!("Hello, {resolved}!")
}
