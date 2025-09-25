# Takes a string and dictionary array, returns a hash with case-insensitive substring counts.

def substrings(string, dictionary_array)
  # Initialize an empty array to store matched dictionary words
words_included_array = Array.new
  
# Convert input string to lowercase and split into words for case-insensitive matching
string_input = string = string.downcase.split(" ")

 # Iterate through each dictionary word
dictionary_array.each do |word|
  word = word.downcase

 # Check each word in the input string for the dictionary word
  string_input.each do |str_word|
      # If the input word contains the dictionary word, add it to the array
    if str_word.include?(word)
      words_included_array.push(word)
    end
  end

end
# Create a hash with the counts of each dictionary word found in the input string
  hash_count = words_included_array.tally
hash_count
end


substrings("Howdy partner, sit down! How's it going?", ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"])
