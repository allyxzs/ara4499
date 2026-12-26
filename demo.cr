# Command-line demo for ARA 4499 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4499"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4499.summary(lang)
puts Ara4499.privacy_note(lang)
puts
puts "== Ideas =="
Ara4499::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4499.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4499.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4499.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4499::Task.new("venue", true), Ara4499::Task.new("cake")]
guests = [Ara4499::Guest.new("Ana", 1, true), Ara4499::Guest.new("Bob", 1)]
moments = [Ara4499::Moment.new("19:00", "arrival"), Ara4499::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4499.tasks_done(tasks)}/#{tasks.size} (#{Ara4499.progress(Ara4499.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4499.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4499.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4499.budget_share(195.5, guests.size)}"
puts Ara4499.retrospective(moments, lang)
puts Ara4499.welcome("Allyson", lang)
