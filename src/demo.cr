# Command-line demo for ARA 5639 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5639"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5639.summary(lang)
puts Ara5639.privacy_note(lang)
puts
puts "== Ideas =="
Ara5639::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5639.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5639.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5639.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5639::Task.new("venue", true), Ara5639::Task.new("cake")]
guests = [Ara5639::Guest.new("Ana", 1, true), Ara5639::Guest.new("Bob", 1)]
moments = [Ara5639::Moment.new("19:00", "arrival"), Ara5639::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5639.tasks_done(tasks)}/#{tasks.size} (#{Ara5639.progress(Ara5639.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5639.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5639.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5639.budget_share(195.5, guests.size)}"
puts Ara5639.retrospective(moments, lang)
puts Ara5639.welcome("Allyson", lang)
