# Command-line demo for ARA 5576 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5576"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5576.summary(lang)
puts Ara5576.privacy_note(lang)
puts
puts "== Ideas =="
Ara5576::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5576.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5576.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5576.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5576::Task.new("venue", true), Ara5576::Task.new("cake")]
guests = [Ara5576::Guest.new("Ana", 1, true), Ara5576::Guest.new("Bob", 1)]
moments = [Ara5576::Moment.new("19:00", "arrival"), Ara5576::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5576.tasks_done(tasks)}/#{tasks.size} (#{Ara5576.progress(Ara5576.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5576.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5576.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5576.budget_share(195.5, guests.size)}"
puts Ara5576.retrospective(moments, lang)
puts Ara5576.welcome("Allyson", lang)
