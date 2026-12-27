# Command-line demo for ARA 5358 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5358"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5358.summary(lang)
puts Ara5358.privacy_note(lang)
puts
puts "== Ideas =="
Ara5358::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5358.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5358.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5358.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5358::Task.new("venue", true), Ara5358::Task.new("cake")]
guests = [Ara5358::Guest.new("Ana", 1, true), Ara5358::Guest.new("Bob", 1)]
moments = [Ara5358::Moment.new("19:00", "arrival"), Ara5358::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5358.tasks_done(tasks)}/#{tasks.size} (#{Ara5358.progress(Ara5358.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5358.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5358.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5358.budget_share(195.5, guests.size)}"
puts Ara5358.retrospective(moments, lang)
puts Ara5358.welcome("Allyson", lang)
