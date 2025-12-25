require 'yaml'

class Game
  MAX_TURNS = 6

  def initialize(word)
    @word = word
    @guessed_letters = []
    @wrong_letters = []
    @turns_left = MAX_TURNS
  end

  def play
    until game_over?
      display_status
      player_turn
    end
    end_game_message
  end

  def save_game
    File.open("saves/save1.yml", "w") { |file| file.write(YAML.dump(self)) }
    puts "Game saved."
  end

  def self.load_game
    YAML.load_file("saves/save1.yml")
  end

  private

  def player_turn
    puts "Enter a letter or type 'save':"
    input = gets.chomp.downcase

    if input == "save"
      save_game
      exit
    end

    return if invalid_guess?(input)

    if @word.include?(input)
      @guessed_letters << input
    else
      @wrong_letters << input
      @turns_left -= 1
    end
  end

  def invalid_guess?(input)
    input.length != 1 || !input.match?(/[a-z]/) ||
      @guessed_letters.include?(input) || @wrong_letters.include?(input)
  end

  def display_status
    puts "\nWord: #{display_word}"
    puts "Wrong guesses: #{@wrong_letters.join(', ')}"
    puts "Turns left: #{@turns_left}"
  end

  def display_word
    @word.chars.map { |c| @guessed_letters.include?(c) ? c : "_" }.join(" ")
  end

  def game_over?
    @turns_left.zero? || won?
  end

  def won?
    (@word.chars - @guessed_letters).empty?
  end

  def end_game_message
    if won?
      puts "You won! The word was #{@word}."
    else
      puts "You lost! The word was #{@word}."
    end
  end
end
