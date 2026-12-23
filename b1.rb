order = [
  { id: 1, customer: "Asha", city: "Pune", status: :delivered,
    date: "2024-03-02", minutes: 25,
    items: [{ name: "Dosa", price: 120, qty: 1 }, { name: "Idli", price: 60, qty: 4 }] },
  { id: 2, customer: "Ravi", city: "Delhi", status: :delivered,
    date: "2024-03-01", minutes: 48,
    items: [{ name: "Biryani", price: 250, qty: 1 }, { name: "Chai", price: 30, qty: 2 }] },
  { id: 3, customer: "Asha", city: "Pune", status: :cancelled,
    date: "2024-03-02", minutes: nil,
    items: [{ name: "Biryani", price: 250, qty: 2 }] },
  { id: 4, customer: "Meera", city: "Pune", status: :delivered,
    date: "2024-03-01", minutes: 32,
    items: [{ name: "Dosa", price: 120, qty: 2 }, { name: "Chai", price: 30, qty: 3 }] },
  { id: 5, customer: "Ravi", city: "Delhi", status: :delivered,
    date: "2024-03-03", minutes: 41,
    items: [{ name: "Idli", price: 60, qty: 2 }, { name: "Chai", price: 30, qty: 1 }] },
  { id: 6, customer: "Asha", city: "Pune", status: :delivered,
    date: "2024-03-03", minutes: 38,
    items: [{ name: "Biryani", price: 250, qty: 1 }, { name: "Chai", price: 30, qty: 1 }] },
]



class OrderAnalyzer
def initialize(order)
@order=order
end

def repeat_customers
c={}
@order.each do |od|
if od[:status]== :delivered
n=od[:customer]
if c[n]==nil
c[n]=1
else
c[n]+=1
end
end
end
rep=[]
c.each do |a, b|
if b>=2
rep.push(a)
end
end
rep.sort
end

def speed_bands
f=[]
n=[]
s=[]
@order.each do |od|
if od[:status]== :delivered
m=od[:minutes]
id=od[:id]
if m<30
f.push(id)
elsif m<=40
n.push(id)
else
s.push(id)
end
end
end
k={fast: f.sort,normal: n.sort,slow: s.sort}
k
end

def items_by_city
a={}
@order.each do |od| if od[:status]== :delivered
city=od[:city]
if a[city]==nil
a[city]=[]
end
arr=a[city]
items=od[:items]
items.each do |i|
name=i[:name]
if !arr.include?(name)
arr.push(name)
end
end
end
end
r={}
k=a.keys.sort
k.each do |kk|
r[kk]=a[kk].sort
end
r
end

def running_spend(n)
a=[]
@order.each do |od|
if od[:status]== :delivered && od[:customer]==n
a.push(od)
end
end
a=a.sort_by{|od| od[:date]}
b=0
r=[]
a.each do |od|
c=0
items=od[:items]
items.each do |i|
p=i[:price]
q=i[:qty]
c=c+(p*q)
end
b=b+c
d=od[:date]
r.push([d,b])
end
r
end
end

an = OrderAnalyzer.new(order)
puts an.repeat_customers
puts an.speed_bands
puts an.items_by_city
puts an.running_spend("Asha")
puts an.running_spend("Nobody")



