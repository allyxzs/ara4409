# Command-line demo for ARA 4409 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4409"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4409.summary(lang)
puts Ara4409.privacy_note(lang)
puts
puts "== Ideas =="
Ara4409::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4409.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4409.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4409.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4409::Task.new("venue", true), Ara4409::Task.new("cake")]
guests = [Ara4409::Guest.new("Ana", 1, true), Ara4409::Guest.new("Bob", 1)]
moments = [Ara4409::Moment.new("19:00", "arrival"), Ara4409::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4409.tasks_done(tasks)}/#{tasks.size} (#{Ara4409.progress(Ara4409.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4409.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4409.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4409.budget_share(195.5, guests.size)}"
puts Ara4409.retrospective(moments, lang)
puts Ara4409.welcome("Allyson", lang)
