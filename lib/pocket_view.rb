require "cgi"

class PocketView
  class SafeString < String; end

  def initialize(source)
    @source = source
  end

  def render(context = {})
    bind = binding
    
    context.each do |key, value|
      bind.local_variable_set(key, value)
    end

    @source.gsub(/<%=\s*(.*?)\s*%>/) do
      expr = Regexp.last_match(1)
      bind_data = bind.eval(expr)
      bind_data.is_a?(SafeString) ? bind_data.to_s : CGI.escapeHTML(bind_data.to_s)
    end
  end

  private

  def raw(string)
    SafeString.new(string.to_s)
  end
end