require 'faker'

puts "Clearing old data..."
Attendance.destroy_all
Employee.destroy_all
Department.destroy_all

puts "Creating departments..."
departments = [
  { name: "HR", location: "Floor 1" },
  { name: "IT", location: "Floor 3" },
  { name: "Finance", location: "Floor 2" },
  { name: "Marketing", location: "Floor 4" },
  { name: "Operations", location: "Building B" }
]

departments.each do |dept|
  Department.create!(dept)
end

puts "Creating job titles..."
job_titles = ["Developer", "Manager", "HR Specialist", "Accountant", "Designer", "Team Lead", "Support Engineer"]

puts "Creating 20 employees..."
20.times do
  Employee.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email,
    job_title: job_titles.sample,
    salary: rand(8000..30000),
    department: Department.all.sample
  )
end

puts "Creating attendance records..."
puts "Creating attendance records..."
range = Date.new(2025, 1, 1)..Date.new(2025, 1, 31)

Employee.find_each do |emp|
  
  dates = range.to_a.sample(3)

  dates.each do |date|
    check_in_hour   = rand(8..10)
    check_in_minute = rand(0..59)
    check_in  = Time.new(2025, 1, 1, check_in_hour, check_in_minute)
    check_out = check_in + rand(6..9).hours

    Attendance.create!(
      employee: emp,
      date: date,
      check_in: check_in,
      check_out: check_out
    )
  end
end

