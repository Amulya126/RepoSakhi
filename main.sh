
#!/bin/bash

while true
do
    echo "================================"
    echo "       WELCOME TO REPOSAKHI"
    echo "================================"

    echo "1. Add New Project"
    echo "2. View Projects"
    echo "3. Update Project Status"
    echo "4. Generate README"
    echo "5. Exit"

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
            if [ -f projects.txt ]; then
                nl -ba projects.txt
                read -p "Enter line number: " number
                read -p "Enter status: " status
                sed -i "${number}s/Not Started/$status/" projects.txt
                echo "Status updated!"
            else
                echo "No projects found."
            fi
            ;;
        4)
            read -p "Enter project name: " name
            read -p "Enter project description: " description

            cat > PROJECT_README.md <<EOF
# $name

## Project Description
$description

## Project Status
Under Development

## Technology Used
- Bash
- Git
- GitHub

## Developed By
RepoSakhi Student Project
EOF

            echo "README generated successfully!"
            ;;
        5)
            echo "Thank you for using RepoSakhi!"
            break
            ;;
        *)
            echo "Invalid choice!"
            ;;
    esac
done