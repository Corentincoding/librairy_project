# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

User.destroy_all
Book.destroy_all

User.create!(
  email: 'coco@test.fr',
  password: '$Ckoll22.$',
  role: "admin"
)

puts "User Created ✅"

Book.create!(
  title: 'Le seigneur des anneaux',
  author: 'J.R.R. Tolkien',
  description: "roman de J. R. R. Tolkien paru en trois volumes en 1954 et en 1955. Prenant place dans le monde fictionnel de la Terre du Milieu, il suit la quête du hobbit Frodon Sacquet (Frodo Bessac), qui doit détruire l'Anneau unique afin que celui-ci ne tombe pas entre les mains de Sauron, le Seigneur des ténèbres, qui l'a créé. Plusieurs personnages lui viennent en aide, parmi lesquels son jardinier Sam, les hobbits Meriadoc et Peregrin (Merry et Pippin), le mage Gandalf ou encore l'humain Aragorn, héritier d'une longue lignée de rois",
  price: 50.00,
  stock: 10,
  category: "Fantasy"
)

Book.create!(
  title: "L'Étranger",
  author: "Albert Camus",
  description: "Un roman majeur de la littérature française du XXe siècle.",
  price: 12.50,
  stock: 15,
  category: "Roman",
  available: true
)

Book.create!(
  title: "Le Petit Prince",
  author: "Antoine de Saint-Exupéry",
  description: "Un conte poétique et philosophique illustré par l’auteur.",
  price: 8.90,
  stock: 30,
  category: "Jeunesse",
  available: true
)

Book.create!(
  title: "Clean Code",
  author: "Robert C. Martin",
  description: "Un guide pratique pour écrire un code propre et maintenable.",
  price: 39.90,
  stock: 8,
  category: "Informatique",
  available: true
)

puts "Books created ✅"
