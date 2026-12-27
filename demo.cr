# Command-line demo for ARA 5230 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5230"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5230.summary(lang)
puts Ara5230.privacy_note(lang)
puts
puts "== Ideas =="
Ara5230::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5230.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5230.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5230.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5230::Task.new("venue", true), Ara5230::Task.new("cake")]
guests = [Ara5230::Guest.new("Ana", 1, true), Ara5230::Guest.new("Bob", 1)]
moments = [Ara5230::Moment.new("19:00", "arrival"), Ara5230::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5230.tasks_done(tasks)}/#{tasks.size} (#{Ara5230.progress(Ara5230.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5230.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5230.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5230.budget_share(195.5, guests.size)}"
puts Ara5230.retrospective(moments, lang)
puts Ara5230.welcome("Allyson", lang)
