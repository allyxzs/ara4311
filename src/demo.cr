# Command-line demo for ARA 4311 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4311"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4311.summary(lang)
puts Ara4311.privacy_note(lang)
puts
puts "== Ideas =="
Ara4311::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4311.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4311.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4311.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4311::Task.new("venue", true), Ara4311::Task.new("cake")]
guests = [Ara4311::Guest.new("Ana", 1, true), Ara4311::Guest.new("Bob", 1)]
moments = [Ara4311::Moment.new("19:00", "arrival"), Ara4311::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4311.tasks_done(tasks)}/#{tasks.size} (#{Ara4311.progress(Ara4311.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4311.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4311.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4311.budget_share(195.5, guests.size)}"
puts Ara4311.retrospective(moments, lang)
puts Ara4311.welcome("Allyson", lang)
