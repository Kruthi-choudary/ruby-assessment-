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
