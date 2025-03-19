# frozen_string_literal: true

require_relative 'player'
require_relative 'computer'
require_relative 'utility/feedback'

PLAYABLE_COLORS = %w[red blue green purple orange pink].freeze

# picks 4 unique random colors
def pick_random_color
  colors = []
  4.times do
    loop do
      color = randomize_colors
      unless colors.include?(color)
        colors << color
        break
      end
    end
  end
  colors
end

# Picks random colors from PLAYABLE_COLORS
def randomize_colors
  PLAYABLE_COLORS.sample
end

# This class is responsible for the game logic
class Game
  attr_writer :winning_combination

  def initialize
    @winning_combination = pick_random_color
  end

  include FeedbackMethod

  def start(player)
    attempts = 0
    puts "Available COLORS are #{PLAYABLE_COLORS.join(', ').upcase}"
    while attempts < 12
      player.make_guess
      if player.guess == @winning_combination
        puts "Congratulations! You've won!"
        return
      end
      attempts += 1
      puts "Attempt #{attempts}: Feedback - #{feedback(player.guess, @winning_combination)}"
    end
    puts "Sorry, you've lost. The winning combination was #{@winning_combination}"
  end
end

game = Game.new
puts 'Would you like to play as a mastermind (M) or as a code_breaker(C)?'
player_choice = gets.chomp.upcase
if player_choice == 'C'
  player = Player.new
elsif player_choice == 'M'
  player = Computer.new
  puts 'Please choose the winning combination (4 colors separated by spaces):'
  puts "Available COLORS are #{PLAYABLE_COLORS.join(', ').upcase}"
  winning_combination = gets.chomp.downcase.split(' ')
  game.winning_combination = winning_combination
  player.winning_combination = winning_combination

else
  'Error'
end
game.start player if player != 'Error'
