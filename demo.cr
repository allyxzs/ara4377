# Command-line demo for ARA 4377 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4377"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4377.summary(lang)
puts Ara4377.privacy_note(lang)
puts
puts "== Ideas =="
Ara4377::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4377.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4377.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4377.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4377::Task.new("venue", true), Ara4377::Task.new("cake")]
guests = [Ara4377::Guest.new("Ana", 1, true), Ara4377::Guest.new("Bob", 1)]
moments = [Ara4377::Moment.new("19:00", "arrival"), Ara4377::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4377.tasks_done(tasks)}/#{tasks.size} (#{Ara4377.progress(Ara4377.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4377.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4377.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4377.budget_share(195.5, guests.size)}"
puts Ara4377.retrospective(moments, lang)
puts Ara4377.welcome("Allyson", lang)
