# Command-line demo for ARA 5770 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5770"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5770.summary(lang)
puts Ara5770.privacy_note(lang)
puts
puts "== Ideas =="
Ara5770::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5770.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5770.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5770.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5770::Task.new("venue", true), Ara5770::Task.new("cake")]
guests = [Ara5770::Guest.new("Ana", 1, true), Ara5770::Guest.new("Bob", 1)]
moments = [Ara5770::Moment.new("19:00", "arrival"), Ara5770::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5770.tasks_done(tasks)}/#{tasks.size} (#{Ara5770.progress(Ara5770.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5770.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5770.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5770.budget_share(195.5, guests.size)}"
puts Ara5770.retrospective(moments, lang)
puts Ara5770.welcome("Allyson", lang)
