class Account
  attr_reader :label

  def initialize(owner, balance = 0)
    @label = "#{owner}:#{balance}"
  end
end

class Savings < Account
  def initialize(owner, balance = 100)
    balance += 50
    super
  end
end

class Current < Account
  def initialize(owner, balance = 100)
    super(owner)
  end
end

puts Savings.new("Asha").label == Asha:150  coz 100+50 annd gets printed coz super is called
puts Savings.new("Ravi", 10).label ==Ravi:60 coz 10+50 and gets printed coz super is called
puts Current.new("Meera", 10).label ==Meera:10 coz 10 gets printed coz super is called



B BIT


class Report
  @@format = "pdf"
  def self.file_type = @@format
end

class CsvReport < Report
  @@format = "csv"
end

class Theme
  class << self
    attr_accessor :colour
  end
  self.colour = "blue"
end

class DarkTheme < Theme
  self.colour = "black"
end

class PlainTheme < Theme; end

puts Report.file_type  == pdf
puts Theme.colour ==blue
puts DarkTheme.colour == black
puts PlainTheme.colour.inspect  =blue

C BIT

module Taxed
  def price = super * 2
end

module Discounted
  def price = super - 10
end

class Product
  def price = 100
end

class Book < Product
  include Taxed, Discounted
end

class Pen < Product
  include Taxed
  include Discounted
end

class Bag < Product
  prepend Taxed
  def price = 50
end

puts Book.new.price   ==180 it goes right to left
puts Pen.new.price  ==190 it goes up to down
puts Bag.new.price  ==50



