require "spec"

def add(a : Int32, b : Int32) : Int32
  a + b
end

describe "add" do
  it "adds integers" do
    add(2, 3).should eq(5)
  end
end
