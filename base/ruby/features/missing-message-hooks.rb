class DynamicProxy
  def method_missing(method_name, *arguments)
    "called:#{method_name}(#{arguments.join(', ')})"
  end

  def respond_to_missing?(_method_name, _include_private = false)
    true
  end
end

proxy = DynamicProxy.new
puts proxy.fetch_user(42)
puts proxy.ping
