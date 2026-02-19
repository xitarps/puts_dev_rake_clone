task cook: %i[light_fire pour_water] do
  puts'cook'
end

task pour_water: %i[open_restaurant] do
  puts'pour_water'
end

task light_fire: :open_restaurant do
  puts'light_fire'
end

task :open_restaurant do
  puts'open_restaurant'
end

task :greeting, [:name, :age] do |current_task, kwargs|
  if kwargs[:name]
    puts "Olá #{kwargs[:name]}! #{kwargs[:age] ? kwargs[:age] : '' }"
  else
    puts 'Olá, forneça um nome, ex: rake greeting[SeuNome]'
  end
end
