Notification.delete_all
Comment.delete_all
User.delete_all

PASSWORD = "password123"

users = %w[alex mary emily mark].map do |username|
  User.create!(
      username:              username,
      email:                 "#{username}@example.com",
      password:              PASSWORD,
      password_confirmation: PASSWORD
  )
end

alex, mary, emily, mark = users

Comment.create!(user: alex,   body: "Hey everyone!")
Comment.create!(user: mary,   body: "@alex mention you")
Comment.create!(user: alex,   body: "@mary nice view :)")
Comment.create!(user: mark,   body: "@emily what's up")
Comment.create!(user: emily,  body: "Comment without mention")
Comment.create!(user: mary,   body: "@mark amazing job")

puts "Users: #{User.count}, Comments: #{Comment.count}, Notifications: #{Notification.count}"
User.all.each { |u| puts "  #{u.email} / #{PASSWORD}" }
