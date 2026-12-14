[Extension]
def words(text as string) as (string):
    return text.Split(char(' '))

tokens = "alpha beta gamma".words()
print("count=$(tokens.Length)")  # count=3
print(join(tokens, ", "))        # alpha, beta, gamma
