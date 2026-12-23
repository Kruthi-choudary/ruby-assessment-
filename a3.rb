
A BIT

def book(room, nights = 1, *extras, guest:, breakfast: false, **notes)
  puts "#{guest}: room #{room}, #{nights} night(s), breakfast=#{breakfast}"
  puts "extras=#{extras.inspect} notes=#{notes.keys.inspect}"
end

book("101", guest: "Asha")
book("102", 3, "spa", "gym", guest: "Ravi", breakfast: true)
book(*["103", 2], **{ guest: "Meera", late: true })
begin
  book("104")
rescue ArgumentError => e
  puts e.message
end


  book("101", guest: "Asha") = Asha : 101, 1 night(s), breakfast= false
 extras=[] notes={}
book("102", 3, "spa", "gym", guest: "Ravi", breakfast: true) =Ravi: room 102, 3 night(s), breakfast=true
extras=["spa","gym"] notes={}
book(*["103", 2], **{ guest: "Meera", late: true }) argument error= no. of arguments sent r misleading
  book("104")= argument error= no. of arguments sent r misleading


B BIT
# Intended: notify by default, unless the caller passes notify: false
def close_account(name, options = {})
  notify = options[:notify] || true
  "#{name} closed, notify=#{notify}"
end

puts close_account("Asha")  ==Asha closed notify=true        coz nill||true=true
puts close_account("Ravi", notify: false) Ravi closed notify=true  coz false||true=true

