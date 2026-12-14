cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  id: int
outputs:
  nick: ["null", string]
  nick_length: int
expression: |
  ${
    var nick = inputs.id === 1 ? "ada" : null;
    return { nick: nick, nick_length: nick === null ? 0 : nick.length };
  }
