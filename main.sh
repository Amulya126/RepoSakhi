while true 
do 
echo "=============="
echo "WELCOME TO REPOSAKHI"
echo "Student Project Assistant"
echo "============="
echo "1.Add new project"
echo "2.View Project"
echo "3.Check Project status"
echo "4.Exit"
read -p "Enter your choice:" choice
case $choice in
1) echo "Add New Project Selected";;
2) echo "View Project Selected";;
3) echo "Check Project Status Selected";;
4) echo "Thank you for using RepoSkhi!"
break;;
*) echo"Invalid choice!";;
esac
done 



