require_relative 'game'

def load_dictionary
  words = File.readlines("dictionary.txt", chomp: true)
  words.select { |w| w.length.between?(5, 12) }.sample.downcase
end

puts "1. New Game"
puts "2. Load Game"
choice = gets.chomp

game =
  if choice == "2" && File.exist?("saves/save1.yml")
    Game.load_game
  else
    Game.new(load_dictionary)
  end

game.play
