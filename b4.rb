require "date"

class StatementError < StandardError
end

class Entry
attr_reader :date,:description,:amount,:balance,:line
def initialize(d,desc,a,b,l)
@date=d
@description=desc
@amount=a
@balance=b
@line=l
end
end

class StatementCleaner
attr_reader :account,:entries,:skipped_lines

def StatementCleaner.from_file(p)
lines=File.read(p).split("\n")
StatementCleaner.new(lines)
end

def initialize(lines)
acc_parts=lines[0].split(": ")
@account=acc_parts[1]

bal_parts=lines[1].split(": ")
@opening=to_paise(bal_parts[1])

@entries=[]
@skipped_lines=[]

joined=[]
i=2
while i<lines.length
l=lines[i]
if l[0]==" "
last=joined[joined.length-1]
last[0]=last[0]+" "+l.strip
else
joined.push([l,i+1])
end
i+=1
end

joined.each do |pair|
txt=pair[0]
ln=pair[1]
parts=txt.split(" | ")
if parts.length!=4
@skipped_lines.push(ln)
else
begin
d_parts=parts[0].split("/")
day=d_parts[0].to_i
mon=d_parts[1].to_i
yr=d_parts[2].to_i
d=Date.new(yr,mon,day)
desc=parts[1]
amt=to_paise(parts[2])
bal=to_paise(parts[3])
e=Entry.new(d,desc,amt,bal,ln)
@entries.push(e)
rescue Date::Error
@skipped_lines.push(ln)
end
end
end
end

def balance_errors
errs=[]
prev=@opening
@entries.each do |e|
exp=prev+e.amount
if e.balance!=exp
errs.push({line: e.line,expected: exp,found: e.balance})
end
prev=e.balance
end
errs
end

private

def to_paise(s)
clean=""
i=0
while i<s.length
ch=s[i]
if ch!="," && ch!="+" && ch!="-"
clean=clean+ch
end
i+=1
end
parts=clean.split(".")
r=parts[0].to_i
c=parts[1].to_i
tot=(r*100)+c
if s[0]=="-"
tot=-tot
end
tot
end
end




s = StatementCleaner.from_file("march.txt")

p s.account                 # => "123456789012"
p s.entries.size            # => 5
p s.entries[1].date.to_s    # => "2024-03-02"
p s.entries[1].description  # => "Rent transfer to 998877665544 April advance"
p s.entries[1].amount       # => -1500000
p s.skipped_lines           # => [8]
p s.balance_errors          # => [{:line=>7, :expected=>3274950, :found=>3200000}]

