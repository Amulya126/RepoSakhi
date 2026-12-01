
#!/bin/bash

add_project() {
    read -p "Enter project name: " name
    read -p "Enter project description: " description

    echo "$name | $description | Not Started" >> projects.txt
    echo "Project saved successfully!"
}

view_projects() {
    if [ -f projects.txt ] && [ -s projects.txt ]; then
        echo "===== Your Projects ====="
        cat projects.txt
    else
        echo "No projects found."
    fi
}

update_status() {
    if [ ! -s projects.txt ]; then
        echo "No projects found."
        return
    fi

    echo "===== Your Projects ====="
    nl -ba projects.txt

    read -p "Enter project number: " number
    read -p "Enter status (Not Started/In Progress/Completed): " status

    case "$status" in
        "Not Started"|"In Progress"|"Completed")
            awk -v n="$number" -v s="$status" '
            BEGIN { FS=OFS=" | " }
            NR == n { $3=s }
            { print }
            ' projects.txt > temp.txt

            mv temp.txt projects.txt
            echo "Project status updated!"
            ;;
        *)
            echo "Invalid status. Please try again."
            ;;
    esac
}

generate_readme() {
    read -p "Enter project name: " name
    read -p "Enter project description: " description

    cat > PROJECT_README.md <<EOF
# $name

## Project Description
$description

## Created Using
RepoSakhi

## Status
Student Project
EOF

    echo "README generated successfully!"
}

generate_report() {
    if [ ! -s projects.txt ]; then
        echo "No projects found yet!"
        return
    fi

    total=$(wc -l < projects.txt)
    completed=$(awk -F ' | ' '$3=="Completed"{c++} END{print c+0}' projects.txt)
    progress=$(awk -F ' | ' '$3=="In Progress"{c++} END{print c+0}' projects.txt)
    not_started=$(awk -F ' | ' '$3=="Not Started"{c++} END{print c+0}' projects.txt)

    echo "===== RepoSakhi Project Report ====="
    echo "Total Projects: $total"
    echo "Completed: $completed"
    echo "In Progress: $progress"
    echo "Not Started: $not_started"
}

while true
do
    echo ""
    echo "=============================="
    echo "       WELCOME TO REPOSAKHI"
    echo "=============================="
    echo "1. Add New Project"
    echo "2. View Projects"
    echo "3. Update Project Status"
    echo "4. Generate README"
    echo "5. Generate Project Report"
    echo "6. Exit"
    echo "=============================="

    read -p "Enter your choice: " choice

    case $choice in
        1)
            add_project
            ;;
        2)
            view_projects
            ;;
        3)
            update_status
            ;;
        4)
            generate_readme
            ;;
        5)
            generate_report
            ;;
        6)
            echo "Thank you for using RepoSakhi!"
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac
done