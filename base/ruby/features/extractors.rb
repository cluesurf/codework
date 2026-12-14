class EmailSplit
  def self.unapply(text)
    parts = text.split("@", -1)
    parts.length == 2 && !parts[0].empty? && !parts[1].empty? ? new(*parts) : nil
  end

  def initialize(user, domain)
    @user = user
    @domain = domain
  end

  def deconstruct
    [@user, @domain]
  end
end

def describe(text)
  case EmailSplit.unapply(text)
  in EmailSplit[user, domain]
    "#{user} at #{domain}"
  else
    "not an email"
  end
end

puts describe("ada@clue.surf")
puts describe("invalid")
