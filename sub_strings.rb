# Takes a string and dictionary array, returns a hash with case-insensitive substring counts.

def substrings(string, dictionary_array)
  # Initialize an empty array to store matched dictionary words
words_included_array = Array.new

   
# Remove non-alphanumeric characters (except spaces), convert to lowercase, and split into words
string_input = string.gsub(/[[:punct:]]/, '').downcase.split(" ")
    # Skip empty substring words to avoid include? errors
    if string_input.empty?
  return {}
    end
 # Iterate through each dictionary word
dictionary_array.each do |word|
   # Remove non-alphanumeric characters and convert dictionary word to lowercase
  word = word.gsub(/[[:punct:]]/, '').downcase

 # Check each word in the input string for the dictionary word
  string_input.each do |str_word|
      # If the input word contains the dictionary word, add it to the array
    if str_word.include?(word)
      words_included_array.push(word)
 
    else
      next
    end
  end

end
# Create a hash with the counts of each dictionary word found in the input string
  hash_count = words_included_array.tally
hash_count
end


substrings("Howdy partner, sit down! How's it going?", ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"])
