A BIT

temps = [31, 28, 35, 29, 40]
hot, mild = temps.partition { |t| t > 30 }
p hot ===[31,35,40]
p mild ===[28,29]
p temps.each_cons(2).map { |a, b| b - a }==[-3,7,-6,11]
p temps.reduce { |best, t| t > best ? t : best }==40


B BIT

names = %w[Asha Ravi Meera Arun]
p names.group_by { |n| n[0] }.map { |k, v| [k, v.size] } ==
p names.zip([90, 72, 85]).last
p names.sort_by { |n| [-n.size, n] }
p names.each_with_index.find { |n, i| i > 0 && n.start_with?("A") }



C BIT

checked = []
big = [5, 12, 8, 20, 30].lazy
                        .map { |n| checked << n; n * 2 }
                        .select { |n| n > 20 }
p checked []
p big.first(2) 24,40
p checked []

