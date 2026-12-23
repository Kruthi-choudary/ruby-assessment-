class FetchError < StandardError; end

def fetch(name)
  attempts = 0
  begin
    attempts += 1
    puts "#{name}: attempt #{attempts}"
    raise IOError, "timeout" if name == "slow" && attempts < 3
    raise KeyError, "unknown" if name == "ghost"
    data = "data for #{name}"
  rescue IOError
    retry
  rescue KeyError
    raise FetchError, "#{name} failed"
  else
    data.upcase
  ensure
    puts "closing #{name}"
    "ignored"
  end
end

begin
  puts fetch("slow")
  puts fetch("ghost")
  puts fetch("fast")
rescue FetchError => e
  puts "#{e.message} (cause: #{e.cause.class})"
end
slow: attempt 1
slow: attempt 2
slow: attempt 3
closing slow
DATA FOR SLOW
ghost: attempt 1
closing ghost
ghost failed (cause: KeyError)


i)it will run only once coz ensure runs at any cost in last for once
ii)
iii) fast is never runned as ghost raises an error and again the cursor never reached fast again
