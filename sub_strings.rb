

# Takes a string and dictionary array, returns a hash with case-insensitive substring counts.

def substrings(string, dictionary_array)
  # Initialize an empty array to store matched dictionary words
words_included_array = Array.new

   
# Remove non-alphanumeric characters (except spaces), convert to lowercase, and split into words
string_input = string.gsub(/[[:punct:]]/, '').downcase.split(" ")
     
# Return empty hash if there are no words to check
    if string_input.empty?
  hash_count = {}
    end
 # Iterate through each dictionary word
dictionary_array.each do |word|
   # Remove non-alphanumeric characters and convert dictionary word to lowercase
  word = word.gsub(/[[:punct:]]/, '').downcase

    # Skip empty dictionary words
  if word.empty?
    next
  end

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

  p hash_count
 
end


substrings("Howdy partner, sit down! How's it going?", ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"])
