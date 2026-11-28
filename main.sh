
#!/bin/bash

while true
do
    echo "=============================="
    echo "       WELCOME TO REPOSAKHI"
    echo "=============================="

    echo "1. Add New Project"
    echo "2. View Projects"
    echo "3. Update Project Status"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Project name: " name
            read -p "Description: " description
            echo "$name | $description | Not Started" >> projects.txt
            echo "Project saved successfully!"
            ;;
        2)
            if [ -f projects.txt ]; then
                cat projects.txt
            else
                echo "No projects found."
            fi
            ;;
        3)
            if [ ! -f projects.txt ]; then
                echo "No projects available."
            else
                echo "Select a project by its line number:"
                nl -ba projects.txt
                read -p "Enter line number: " number

                read -p "Enter status (Not Started/In Progress/Completed): " status

                sed -i "${number}s/Not Started/$status/" projects.txt
                echo "Status updated!"
            fi
            ;;
        4)
            echo "Thank you for using RepoSakhi!"
            break
            ;;
        *)
            echo "Invalid choice!"
            ;;
    esac
done