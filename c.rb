class GarageError < StandardError
end

class InvalidPlateError < GarageError
end

class AlreadyParkedError < GarageError
end

class TicketNotFoundError < GarageError
attr_reader :plate
def initialize(p)
@plate=p
super("ticket not found: #{p}")
end
end

class GarageFullError < GarageError
attr_reader :size
def initialize(s)
@size=s
super("garage full for size: #{s}")
end
end

class Vehicle
attr_reader :plate,:owner,:size
def initialize(p,o,s)
parts=p.split("-")
if parts.length!=4
raise InvalidPlateError,"invalid plate: #{p}"
end
if parts[0].length!=2 || parts[1].length!=2 || parts[3].length!=4
raise InvalidPlateError,"invalid plate: #{p}"
end
if parts[2].length<1 || parts[2].length>2
raise InvalidPlateError,"invalid plate: #{p}"
end
@plate=p
@owner=o
@size=s
freeze
end
end

class Spot
include Comparable
attr_reader :number,:size
attr_accessor :vehicle

def initialize(n,s)
@number=n
@size=s
@vehicle=nil
end

def free?
@vehicle==nil
end

def fits?(v)
size_rank(@size)>=size_rank(v.size)
end

def <=>(o)
c=size_rank(@size)<=>size_rank(o.size)
if c!=0
c
else
@number<=>o.number
end
end

private

def size_rank(s)
if s==:small
1
elsif s==:medium
2
else
3
end
end
end

class Ticket
attr_reader :plate,:spot_number,:entered_at
attr_accessor :exited_at

def initialize(pl,sn,ent,ext=nil)
@plate=pl
@spot_number=sn
@entered_at=ent
@exited_at=ext
end

def open?
@exited_at==nil
end

def billable_hours(now=Time.now)
t=@exited_at
if t==nil
t=now
end
secs=t-@entered_at
hrs=(secs/3600.0).ceil
if hrs<1
1
else
hrs
end
end
end

module Pricing
def Pricing.hourly(rate)
lambda do |t|
t.billable_hours*rate
end
end
end

class Garage
include Enumerable

def initialize(spots,args)
@spots=spots
@pricing=args[:pricing]
end

def each
@spots.sort.each do |sp|
yield sp
end
end

def free_small_spots
r=[]
@spots.each do |sp|
if sp.size==:small && sp.free?
r.push(sp)
end
end
r
end

def free_medium_spots
r=[]
@spots.each do |sp|
if sp.size==:medium && sp.free?
r.push(sp)
end
end
r
end

def free_large_spots
r=[]
@spots.each do |sp|
if sp.size==:large && sp.free?
r.push(sp)
end
end
r
end
end
