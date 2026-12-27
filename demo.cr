# Command-line demo for ARA 5460 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5460"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5460.summary(lang)
puts Ara5460.privacy_note(lang)
puts
puts "== Ideas =="
Ara5460::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5460.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5460.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5460.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5460::Task.new("venue", true), Ara5460::Task.new("cake")]
guests = [Ara5460::Guest.new("Ana", 1, true), Ara5460::Guest.new("Bob", 1)]
moments = [Ara5460::Moment.new("19:00", "arrival"), Ara5460::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5460.tasks_done(tasks)}/#{tasks.size} (#{Ara5460.progress(Ara5460.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5460.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5460.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5460.budget_share(195.5, guests.size)}"
puts Ara5460.retrospective(moments, lang)
puts Ara5460.welcome("Allyson", lang)
