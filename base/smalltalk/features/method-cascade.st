Object subclass: QueryBuilder [
    | tableName rowLimit |

    setTable: name [
        tableName := name.
    ]

    setLimit: count [
        rowLimit := count.
    ]

    build [
        ^'SELECT * FROM ', tableName, ' LIMIT ', rowLimit printString
    ]
]

Eval [
    | query |
    query := QueryBuilder new
        setTable: 'users';
        setLimit: 10;
        build.
    Transcript show: query; cr.
]
