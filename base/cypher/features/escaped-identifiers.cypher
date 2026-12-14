WITH "widget" AS `type`,
     "hardware" AS `match`
CREATE (item:Item { `type`: `type`, `match`: `match` })
RETURN item.`type` AS kind;
