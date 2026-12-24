# Command-line demo for ARA 4066 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4066"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4066.summary(lang)
puts Ara4066.privacy_note(lang)
puts
puts "== Ideas =="
Ara4066::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4066.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4066.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4066.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4066::Task.new("venue", true), Ara4066::Task.new("cake")]
guests = [Ara4066::Guest.new("Ana", 1, true), Ara4066::Guest.new("Bob", 1)]
moments = [Ara4066::Moment.new("19:00", "arrival"), Ara4066::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4066.tasks_done(tasks)}/#{tasks.size} (#{Ara4066.progress(Ara4066.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4066.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4066.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4066.budget_share(195.5, guests.size)}"
puts Ara4066.retrospective(moments, lang)
puts Ara4066.welcome("Allyson", lang)
