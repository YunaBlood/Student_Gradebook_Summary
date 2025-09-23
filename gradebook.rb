# Absolutely! Here's a coding challenge that will test your understanding of basic data types, variables, input/output, conditionals, loops, arrays, and hashes — all in one task.

#Pseudocode
#1. make a method gradebook_summary
def gradebook_summary()
    #2. Ask the teacher how many student store this value
    number_student = nil

      loop do
        puts "Enter number of student: "
        input = gets.chomp
        if input.match?(/\A\d+\z/) && input.to_i > 0
          number_student = input.to_i
          break
        else
        puts "Invalid input. PLease enter a positive whole number."
        end
      end
    student_hash = {}
    student_name = ""
    student_grade = []


    #3.If number_student == 0. Puts no student given.
    #3. Ask the teacher the name and grade of the number of student written and store it
    #Use the number given by number_student as a condition for the loop
    #Ask the user Store the name of student inside an hash
    #Ask the user and Store the grade of the student inside an array
    while number_student > 0
        loop do
          if student_name.strip.empty?
            puts "Name cannot be empty"
          elsif student_name.match?(/\d/)
            puts "Name cannot contain  numbers."
          elsif student_hash.key?(student_name)
            puts "Student name already exists. Please enter a unique name"
          else
            break
          end
          puts "Enter name of student #{student_hash.size + 1}:"
          student_name = gets.chomp.strip
          puts "Invalid or duplicate name. Please enter a valid, unique student name:"
        end

        puts "Enter grade for #{student_name} (comma-separated)"
        student_grade = gets.chomp.split(',').map(&:strip).map(&:to_i)
        until student_grade.all? {|grade| grade.between?(0,100)}
            puts "You entered #{student_grade} please enter a number between 0 and 100"
            student_grade = gets.chomp.split(',').map(&:to_i)
        end
        student_hash[student_name] = student_grade

        number_student -=1
    end
    # p grade_student
    # print grade_student
    # print name_student
    #if student given advance the program.

    #6.Based on the average give a letter with a if statement
    #if grade < 100 && grade > 90 assign a to the variable for the letter grade
    #7.print the report with all the information student,grade-list, average,letter grade
    puts "--- Gradebook Summary ---"
    student_hash.sort_by {|_, grades| -(grades.sum.to_f / grades.size)}.each do |name, grades|
        average = grades.sum.to_f / grades.size
        letter_grade = ""
        if average.between?(90,100)
            letter_grade = "A"
        elsif average.between?(80,89)
            letter_grade = "B"
        elsif average.between?(70,79)
            letter_grade = "C"
        elsif average.between?(60,69)
            letter_grade = "D"
        else
            letter_grade = "F"
        end
        puts "\n"
        puts "Name: #{name}"
        puts "Grades: #{grades}"
        puts "Average: #{average.round(2)}"
        puts "Letter Grade: #{letter_grade}"
        puts "\n"
    end
end

gradebook_summary()


# ✅ Requirements:
#     • Use arrays to store grades.
#     • Use a hash (dictionary) to map student names to their grades.
#     • Use conditional logic for grade determination.
#     • Use loops to process multiple students.
#     • Make use of input/output operations.
#     • Use proper data types (e.g., float for averages, strings for names).

#Expected output
#🧪 Example Input/Output:
# Enter number of students: 2

# Enter name of student 1: Alice
# Enter grades for Alice (comma-separated): 85,90,78

# Enter name of student 2: Bob
# Enter grades for Bob (comma-separated): 92,88,95

# --- Gradebook Summary ---
# Name: Alice
# Grades: [85, 90, 78]
# Average: 84.33
# Letter Grade: B

# Name: Bob
# Grades: [92, 88, 95]
# Average: 91.67
# Letter Grade: A
