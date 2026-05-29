class MentionParser
  MENTION_PATTERN = /@(\w+)/

  def self.call(text)
    text.scan(MENTION_PATTERN).flatten.map(&:downcase).uniq
  end
end
