# Command-line demo for ARA 5346 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5346"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5346.summary(lang)
puts Ara5346.privacy_note(lang)
puts
puts "== Ideas =="
Ara5346::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5346.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5346.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5346.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5346::Task.new("venue", true), Ara5346::Task.new("cake")]
guests = [Ara5346::Guest.new("Ana", 1, true), Ara5346::Guest.new("Bob", 1)]
moments = [Ara5346::Moment.new("19:00", "arrival"), Ara5346::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5346.tasks_done(tasks)}/#{tasks.size} (#{Ara5346.progress(Ara5346.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5346.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5346.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5346.budget_share(195.5, guests.size)}"
puts Ara5346.retrospective(moments, lang)
puts Ara5346.welcome("Allyson", lang)
