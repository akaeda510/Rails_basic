# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
10.times do
  User.create!(last_name: Faker::Name.last_name,
<<<<<<< HEAD
              first_name: Faker::Name.first_name,
              email: Faker::Internet.unique.email,
              password: "password",
              password_confirmation: "password")
=======
               first_name: Faker::Name.first_name,
               email: Faker::Internet.unique.email,
               password: "password",
               password_confirmation: "password")
>>>>>>> ea5b91f3ca6b86b7a78a2baf2ec81e063c1aa040
end

user_ids = User.ids

20.times do |index|
  user = User.find(user_ids.sample)
<<<<<<< HEAD
  user.boards.create!(title: "タイトル#{index}", body: "本文#{index}")
=======
  user.boards.create!(title: "タイトル#{index}", body: "文章#{index}")
>>>>>>> ea5b91f3ca6b86b7a78a2baf2ec81e063c1aa040
end
