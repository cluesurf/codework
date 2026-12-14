# Bracket arguments with = delimiters preserve quotes and hashes verbatim
set(quoted [=[she said "it's #ok#"]=])
string(LENGTH "${quoted}" charCount)
message(STATUS "${quoted} (${charCount})") # 20 chars
