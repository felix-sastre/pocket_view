require "pocket_view"

RSpec.describe PocketView do
  it "replace the simple variables inside <%= %>" do
    template = PocketView.new("Hi <%= name %>, welcome to <%= place %>!")
    output = template.render(name: "Carlos", place: "Ruby")

    expect(output).to eq("Hi Carlos, welcome to Ruby!")
  end

  it "executes dynamic Ruby code like methods or mathematics" do
    template = PocketView.new("Hi <%= name.upcase %>, you have <%= 18 + 2 %> years.")
    output = template.render(name: "carlos")

    expect(output).to eq("Hi CARLOS, you have 20 years.")
  end

  it "escapes HTML characters by default" do
    template = PocketView.new("Hi <%= user %>")
    output = template.render(user: "<script>alert('xss')</script>")

    expect(output).to eq("Hi &lt;script&gt;alert(&#39;xss&#39;)&lt;/script&gt;")
  end
  
  it "allows explicit HTML using the raw helper" do
    template = PocketView.new("Message: <%= raw(content) %>")
    output = template.render(content: "<b>Important</b>")

    expect(output).to eq("Message: <b>Important</b>")
  end
end