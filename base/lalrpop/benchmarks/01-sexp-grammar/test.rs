pub mod ast {
    #[derive(Debug, PartialEq)]
    pub enum BinaryOperator {
        Add,
        Sub,
        Mul,
        Div,
    }

    #[derive(Debug, PartialEq)]
    pub enum Expression {
        Number(f64),
        Identifier(String),
        Neg(Box<Expression>),
        Binary(BinaryOperator, Box<Expression>, Box<Expression>),
        Let(String, Box<Expression>, Box<Expression>),
        Call(String, Vec<Expression>),
    }
}

mod code;

fn main() {
    let parser = code::ProgramParser::new();

    let valid_cases = [
        "42",
        "-3.14",
        "letter",
        "(neg 7.5)",
        "(+ 1 (* 2 3))",
        "(let x 10 (let y (+ x 5) (/ y 3)))",
        "(call clamp (+ x 2) 0 100)",
    ];
    let invalid_cases = [
        "()",
        "(+ 1 2",
        "(let 123 4 5)",
        "(neg 1 2)",
        "(call abs)",
        "1 2",
    ];

    for sample in valid_cases {
        if let Err(error) = parser.parse(sample) {
            eprintln!("expected valid parse for [{sample}]: {error}");
            std::process::exit(1);
        }
    }
    for sample in invalid_cases {
        if let Ok(ast) = parser.parse(sample) {
            eprintln!("expected invalid parse for [{sample}], got: {ast:?}");
            std::process::exit(1);
        }
    }

    println!(
        "status=pass parser=lalrpop valid={} invalid={}",
        valid_cases.len(),
        invalid_cases.len()
    );
}
