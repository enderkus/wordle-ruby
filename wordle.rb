#!/usr/bin/env ruby
# encoding: utf-8

require 'colorize'
require_relative 'word_list'

class WordleGame
  MAX_ATTEMPTS = 6
  WORD_LENGTH = 5

  def initialize
    @word_list = WordList.new
    @target_word = @word_list.random_word
    @attempts = 0
    @guesses = []
    @game_over = false
    @won = false
  end

  def play
    display_welcome
    display_instructions
    
    until @game_over
      display_board
      guess = get_user_input
      
      if valid_guess?(guess)
        @attempts += 1
        @guesses << guess
        result = check_guess(guess)
        
        if guess == @target_word
          @won = true
          @game_over = true
        elsif @attempts >= MAX_ATTEMPTS
          @game_over = true
        end
      end
    end
    
    display_final_result
    ask_play_again
  end

  private

  def display_welcome
    puts "\n" + "=" * 50
    puts "🎯 WORDLE GAME".center(50).colorize(:yellow).bold
    puts "=" * 50
    puts
  end

  def display_instructions
    puts "📋 GAME RULES:".colorize(:cyan).bold
    puts "• Guess a 5-letter English word"
    puts "• You have #{MAX_ATTEMPTS} attempts"
    puts "• 🟩 Green: Correct letter, correct position"
    puts "• 🟨 Yellow: Correct letter, wrong position"
    puts "• ⬜ Gray: Letter not in word"
    puts
  end

  def display_board
    puts "\n📊 GUESS BOARD:"
    puts "-" * 30
    
    @guesses.each_with_index do |guess, index|
      print "#{index + 1}. "
      display_guess_result(guess)
    end
    
    (@attempts...MAX_ATTEMPTS).each do |i|
      puts "#{i + 1}. " + "⬜ " * WORD_LENGTH
    end
    
    puts "-" * 30
    puts "Attempts remaining: #{MAX_ATTEMPTS - @attempts}".colorize(:blue)
    puts
  end

  def display_guess_result(guess)
    result = check_guess(guess)
    guess.chars.each_with_index do |char, index|
      case result[index]
      when :correct
        print "#{char.upcase} ".colorize(:green).bold
      when :present
        print "#{char.upcase} ".colorize(:yellow).bold
      when :absent
        print "#{char.upcase} ".colorize(:light_black)
      end
    end
    puts
  end

  def get_user_input
    print "Enter your guess: ".colorize(:cyan)
    input = gets.chomp.downcase.strip
    input
  end


  def valid_guess?(guess)
    if guess.length != WORD_LENGTH
      puts "❌ Error: You must enter a #{WORD_LENGTH}-letter word!".colorize(:red)
      return false
    end
    
    unless guess.match?(/^[a-z]+$/)
      puts "❌ Error: Only letters are allowed!".colorize(:red)
      return false
    end
    
    unless @word_list.valid_word?(guess)
      puts "❌ Error: Invalid word! Please enter a valid English word.".colorize(:red)
      return false
    end
    
    true
  end

  def check_guess(guess)
    result = Array.new(WORD_LENGTH, :absent)
    target_chars = @target_word.chars
    guess_chars = guess.chars
    
    guess_chars.each_with_index do |char, index|
      if char == target_chars[index]
        result[index] = :correct
        target_chars[index] = nil  
        guess_chars[index] = nil
      end
    end
    
    guess_chars.each_with_index do |char, index|
      next if char.nil?  
      
      if target_chars.include?(char)
        result[index] = :present
        target_chars[target_chars.index(char)] = nil  
      end
    end
    
    result
  end

  def display_final_result
    puts "\n" + "=" * 50
    
    if @won
      puts "🎉 CONGRATULATIONS! YOU WON! 🎉".center(50).colorize(:green).bold
      puts "Word: #{@target_word.upcase}".center(50).colorize(:green)
      puts "Found in #{@attempts} attempts!".center(50).colorize(:green)
    else
      puts "😔 GAME OVER! 😔".center(50).colorize(:red).bold
      puts "Correct word: #{@target_word.upcase}".center(50).colorize(:red)
      puts "Better luck next time!".center(50).colorize(:red)
    end
    
    puts "=" * 50
  end

  def ask_play_again
    puts
    print "Would you like to play again? (y/n): ".colorize(:cyan)
    answer = gets.chomp.downcase
    
    if answer == 'y' || answer == 'yes'
      puts "\n🔄 Starting new game...\n"
      WordleGame.new.play
    else
      puts "\n👋 Thanks for playing! See you next time!".colorize(:yellow)
    end
  end
end

if __FILE__ == $0
  begin
    game = WordleGame.new
    game.play
  rescue Interrupt
    puts "\n\n👋 Exiting game... Goodbye!".colorize(:yellow)
  end
end
