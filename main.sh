
#!/bin/bash

while true
do
    echo "================================"
    echo "       WELCOME TO REPOSAKHI"
    echo "  Student Project Assistant"
    echo "================================"

    echo "1. Add New Project"
    echo "2. View Projects"
    echo "3. Check Project Status"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter project name: " name
            read -p "Enter project description: " description

            echo "$name | $description | Not Started" >> projects.txt

            echo "Project saved successfully!"
            ;;
        2)
            echo "Your Saved Projects:"
            if [ -f projects.txt ]; then
                cat projects.txt
            else
                echo "No projects found."
            fi
            ;;
        3)
            echo "Project Status:"
            if [ -f projects.txt ]; then
                cat projects.txt
            else
                echo "No projects found."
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