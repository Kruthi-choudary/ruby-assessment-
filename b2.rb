class PaymentError< StandardError
end

class DeclinedError< PaymentError
attr_reader :payment
def initialize(m,p=nil)
@payment=p
super(m)
end
end

class RefundError <PaymentError
end

class UnknownMethodError< PaymentError
end

class Money
include Comparable
attr_reader :paise

def initialize(p)
@paise=p
freeze
end

def +(o)
Money.new(@paise+o.paise)
end

def -(o)
Money.new(@paise-o.paise)
end

def <=>(o)
@paise<=>o.paise
end

def to_s
r=@paise/100
c=@paise%100
if c<10
"Rs #{r}.0#{c}"
else
"Rs #{r}.#{c}"
end
end
end

module Refundable
def refund!(a)
if @status!= :paid
raise RefundError,"not paid"
end
if @ref==nil
@ref=Money.new(0)
end
rem=@amount-@ref
if a>rem
raise RefundError,"only #{rem} can be refunded"
end
@ref=@ref+a
@amount-@ref
end
end

class Payment
def Payment.types
[ :card, :upi, :wallet]
end

def Payment.build(a,b)
if a== :card
CardPayment.new(b)
elsif a== :upi
UpiPayment.new(b)
elsif a== :wallet
WalletPayment.new(b)
else
raise UnknownMethodError,"unknown payment method:#{a}"
end
end

attr_reader :amount, :status

def initialize(a)
@amount=a[:amount]
@status=:pending
end

def process!
if @status != :pending
raise PaymentError,"already #{@status}"
end
begin
authorize
rescue DeclinedError
@status= :declined
raise
end
f=fee
@status=:paid
"#{type_name}: #{@amount}+fee #{f}"
end

private
def type_name
"payment"
end

def authorize
raise NotImplementedError
end

def fee
Money.new(0)
end
end

class CardPayment < Payment
include Refundable

def initialize(a)
super(a)
@number=a[:number]
end

private
def type_name
"card"
end

def authorize
if @number.end_with?("0000")
raise DeclinedError.new("card declined")
end
end

def fee
p=(@amount.paise*0.02).round
Money.new(p)
end
end

class UpiPayment < Payment
def initialize(a)
super(a)
@vpa=a[:vpa]
end

private
def type_name
"upi"
end

def authorize
if !@vpa.include?("@")
raise DeclinedError.new("invalid vpa")
end
end
end

class WalletPayment < Payment
include Refundable

def initialize(a)
super(a)
@balance=a[:balance]
end

private
def type_name
"wallet"
end

def authorize
t=@amount+fee
if @balance<t
raise DeclinedError.new("insufficient balance")
end
end

def fee
p=(@amount.paise*0.01).round
Money.new(p)
end
end


card = Payment.build(:card, amount: Money.new(250_000), number: "4111111111111111")
upi  = Payment.build(:upi,  amount: Money.new(99_950),  vpa: "asha@bank")

p Payment.types                         # => [:card, :upi, :wallet]
p card.status                           # => :pending
p card.process!                         # => "card: Rs 2500.00 + fee Rs 50.00"
p card.status                           # => :paid
p upi.process!                          # => "upi: Rs 999.50 + fee Rs 0.00"

p card.refund!(Money.new(100_000)).to_s # => "Rs 1500.00" (still refundable)
p upi.respond_to?(:refund!)             # => false
p [card, upi].min_by(&:amount) == upi   # => true
